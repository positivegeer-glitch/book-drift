package com.fuzzes.bookshare.security;

import com.fuzzes.bookshare.model.entity.User;

public class UserContext {
    private static final ThreadLocal<User> TL = new ThreadLocal<>();

    public static void set(User user) {
        TL.set(user);
    }

    public static User get() {
        return TL.get();
    }

    public static Long getUserId() {
        User u = TL.get();
        return u == null ? null : u.getId();
    }

    public static void clear() {
        TL.remove();
    }
}
