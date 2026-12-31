package com.lineagem.botv3.auth;

/* JADX INFO: loaded from: classes.dex */
public class AuthService {
    static {
        java.lang.System.loadLibrary(p067.C1497.m6528("tKXfxFJD\n", "3MCztDcxADlZMJVyeAqJaIH9A90/1HbwrkT+OKTWNU0=\n"));
    }

    public static native int getErrorCode();

    public static native int getExpireTime();

    public static native java.lang.String getOnlineData();

    public static native boolean isAuth();

    public static native int sendAuthSync(java.lang.String str, java.lang.String str2, java.lang.String str3);

    public static native void stopHeartbeat();
}
