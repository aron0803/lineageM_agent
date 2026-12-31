.class public Lcom/lineagem/botv3/verification/Verify;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-string v0, "KU6/ZwYo\n"

    .line 2
    .line 3
    const-string v1, "QSvTF2Na+gG3aSwwFxs+lne6HZNoIr32hOL95OowZNw=\n"

    .line 4
    .line 5
    invoke-static {v0, v1}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

.method private static native getBackup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native postBackup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static え(Ljava/lang/String;Ljava/lang/String;)Lcom/lineagem/botv3/verification/BackupResult;
    .registers 4

    .line 1
    const-string v0, "Q+JdxlLofc0rDzdRhdI=\n"

    .line 2
    .line 3
    const-string v1, "cdJv8GPaTv0bNwdkteGjkzRoLfQon8P7+jRKGzTWcic=\n"

    .line 4
    .line 5
    invoke-static {v0, v1}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {p0, p1, v0}, Lcom/lineagem/botv3/verification/Verify;->postBackup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    if-eqz p0, :cond_25

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    if-eqz p1, :cond_15

    .line 20
    .line 21
    goto :goto_25

    .line 22
    :cond_15
    const-class p1, Lcom/lineagem/botv3/verification/BackupResult;

    .line 23
    .line 24
    invoke-static {p0, p1}, L㠦/ࠀ;->え(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Lcom/lineagem/botv3/verification/BackupResult;

    .line 29
    .line 30
    if-eqz p0, :cond_20

    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_20
    invoke-static {}, Lcom/lineagem/botv3/verification/BackupResult;->emptyResponse()Lcom/lineagem/botv3/verification/BackupResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0

    .line 38
    :cond_25
    :goto_25
    invoke-static {}, Lcom/lineagem/botv3/verification/BackupResult;->emptyResponse()Lcom/lineagem/botv3/verification/BackupResult;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public static 㟽(Ljava/lang/String;)Lcom/lineagem/botv3/verification/BackupResult;
    .registers 3

    .line 1
    const-string v0, "8jAMuBKGqmnL++s+oqk=\n"

    .line 2
    .line 3
    const-string v1, "wAA+jiO0mVn7w9sLkpoTfgynzVC1/9SUiUY1Nw4NOcc=\n"

    .line 4
    .line 5
    invoke-static {v0, v1}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {p0, v0}, Lcom/lineagem/botv3/verification/Verify;->getBackup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    if-eqz p0, :cond_25

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_15

    .line 20
    .line 21
    goto :goto_25

    .line 22
    :cond_15
    const-class v0, Lcom/lineagem/botv3/verification/BackupResult;

    .line 23
    .line 24
    invoke-static {p0, v0}, L㠦/ࠀ;->え(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Lcom/lineagem/botv3/verification/BackupResult;

    .line 29
    .line 30
    if-eqz p0, :cond_20

    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_20
    invoke-static {}, Lcom/lineagem/botv3/verification/BackupResult;->emptyResponse()Lcom/lineagem/botv3/verification/BackupResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0

    .line 38
    :cond_25
    :goto_25
    invoke-static {}, Lcom/lineagem/botv3/verification/BackupResult;->emptyResponse()Lcom/lineagem/botv3/verification/BackupResult;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
    .line 43
    .line 44
.end method
