package com.gamebot.sdk;

/* JADX INFO: renamed from: com.gamebot.sdk.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class ApplicationC0538 extends android.app.Application {
    static {
        java.lang.System.loadLibrary("engine");
    }

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        p136.C2602.m9337(getApplicationContext());
        com.gamebot.sdk.CrashHandler.getInstance().init(this);
    }
}
