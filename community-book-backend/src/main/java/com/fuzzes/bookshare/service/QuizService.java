
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.QuizMapper;
import com.fuzzes.bookshare.model.dto.QuizSubmitReq;
import com.fuzzes.bookshare.model.entity.QuizQuestion;
import com.fuzzes.bookshare.model.entity.QuizRecord;
import com.fuzzes.bookshare.model.entity.User;
import com.fuzzes.bookshare.model.vo.QuizStartVO;
import com.fuzzes.bookshare.model.vo.QuizSubmitVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.Collections; // 🔴 需要导入 Collections 用于打乱顺序

import java.util.*;

@Service
@RequiredArgsConstructor
public class QuizService {

    private final QuizMapper quizMapper;
    private final UserService userService;

    public QuizStartVO start() {
        User me = userService.current();

        // 🔴 修改开始：分别抽取 5 道单选 + 5 道判断
        List<QuizQuestion> singles = quizMapper.randomByType("SINGLE", 5);
        List<QuizQuestion> tfs = quizMapper.randomByType("TRUEFALSE", 5);

        // 校验题目数量是否足够
        if (singles.size() < 5 || tfs.size() < 5) {
            // 如果题库不够，就提示管理员去录题（虽然你刚加了30道，肯定够的）
            throw BizException.of(ErrorCode.CONFLICT, "题库题目不足（需至少5道单选和5道判断），请联系管理员录入");
        }

        // 合并两个列表
        List<QuizQuestion> list = new ArrayList<>();
        list.addAll(singles);
        list.addAll(tfs);

        // 🔀 打乱顺序，避免前5道全是单选，后5道全是判断
        Collections.shuffle(list);
        // 🔴 修改结束

        String sessionId = UUID.randomUUID().toString();
        QuizStartVO vo = new QuizStartVO();
        vo.setSessionId(sessionId);

        // 下面的代码不用动，直接把 list 转换成 VO 返回即可
        List<QuizStartVO.QuestionItem> items = new ArrayList<>();
        for (QuizQuestion q : list) {
            QuizStartVO.QuestionItem it = new QuizStartVO.QuestionItem();
            it.setId(q.getId());
            it.setType(q.getType());
            it.setQuestion(q.getQuestion());
            it.setOptionA(q.getOptionA());
            it.setOptionB(q.getOptionB());
            it.setOptionC(q.getOptionC());
            it.setOptionD(q.getOptionD());
            items.add(it);
        }
        vo.setQuestions(items);
        return vo;
    }

    @Transactional
    public QuizSubmitVO submit(QuizSubmitReq req) {
        User me = userService.current();

        // 🔴 1. 新增：防刷校验
        // 检查数据库里 quiz_record 表是否已经存在这个 sessionId 的记录
        // 如果存在，说明已经交过卷了，直接抛出异常
        int count = quizMapper.countBySessionId(req.getSessionId());
        if (count > 0) {
            throw BizException.of(ErrorCode.CONFLICT, "本次答题已提交，请勿重复操作");
        }

        int total = req.getAnswers().size();
        int correct = 0;

        for (QuizSubmitReq.AnswerItem a : req.getAnswers()) {
            QuizQuestion q = quizMapper.findById(a.getQuestionId());
            if (q == null) continue;

            String right = normalize(q.getAnswer());
            String given = normalize(a.getAnswer());
            boolean ok = right.equals(given);
            if (ok) correct++;

            QuizRecord r = new QuizRecord();
            r.setUserId(me.getId());
            r.setSessionId(req.getSessionId());
            r.setQuestionId(q.getId());
            r.setAnswerGiven(given);
            r.setIsCorrect(ok ? 1 : 0);
            quizMapper.insertRecord(r);
        }

        int addScore = correct * Consts.QUIZ_BONUS_PER_RIGHT;
        int newScore = userService.addCredit(me.getId(), addScore);

        return new QuizSubmitVO(total, correct, addScore, newScore);
    }

    private String normalize(String s) {
        if (s == null) return "";
        return s.trim().toUpperCase(Locale.ROOT);
    }
}
