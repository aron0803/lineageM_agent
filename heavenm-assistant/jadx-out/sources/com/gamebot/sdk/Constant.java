package com.gamebot.sdk;

/* JADX INFO: loaded from: classes.dex */
public class Constant {
    public static final java.util.regex.Pattern CURRENT_FOCUS_PATTERN = java.util.regex.Pattern.compile("\\s([\\w.]+)/(?:[\\w.$]+)\\}");
    public static int OVERLAY_TYPE = 2002;

    static {
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            OVERLAY_TYPE = 2038;
        }
    }
}
