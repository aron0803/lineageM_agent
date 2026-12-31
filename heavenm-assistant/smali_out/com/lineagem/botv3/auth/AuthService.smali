.class public Lcom/lineagem/botv3/auth/AuthService;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-string v0, "tKXfxFJD\n"

    .line 2
    .line 3
    const-string v1, "3MCztDcxADlZMJVyeAqJaIH9A90/1HbwrkT+OKTWNU0=\n"

    .line 4
    .line 5
    invoke-static {v0, v1}, LỔ/㫗;->Ⲩ(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    return-void
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public static native getErrorCode()I
.end method

.method public static native getExpireTime()I
.end method

.method public static native getOnlineData()Ljava/lang/String;
.end method

.method public static native isAuth()Z
.end method

.method public static native sendAuthSync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.end method

.method public static native stopHeartbeat()V
.end method
