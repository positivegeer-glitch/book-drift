package com.fuzzes.bookshare.model.vo;

import lombok.Data;

import java.util.List;
import java.util.Map;

@Data
public class DashboardVO {
    private long userTotal;
    private long bookTotal;
    private long orderTotal;

    // 成色分布：[{name:"NEW",value:10},...]
    private List<Map<String, Object>> conditionPie;

    // 近7日活跃：xAxis:[2025-01-01,...], series:[1,2,3...]
    private List<String> activeDays;
    private List<Long> activeCounts;
}
