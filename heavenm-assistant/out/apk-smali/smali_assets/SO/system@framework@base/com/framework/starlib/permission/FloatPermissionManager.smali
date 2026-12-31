.class public Lcom/framework/starlib/permission/FloatPermissionManager;
.super Ljava/lang/Object;
.source "FloatPermissionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatPermissionManager"

.field private static volatile instance:Lcom/framework/starlib/permission/FloatPermissionManager;


# instance fields
.field private dialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private ROM360PermissionApply(Landroid/content/Context;)V
    .locals 1

    .line 125
    new-instance v0, Lcom/framework/starlib/permission/FloatPermissionManager$1;

    invoke-direct {v0, p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager$1;-><init>(Lcom/framework/starlib/permission/FloatPermissionManager;Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/framework/starlib/permission/FloatPermissionManager;->showConfirmDialog(Landroid/content/Context;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    return-void
.end method

.method private applyPermission(Landroid/content/Context;)V
    .locals 2

    .line 110
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_3

    .line 111
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsMiuiRom()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->miuiROMPermissionApply(Landroid/content/Context;)V

    goto :goto_0

    .line 113
    :cond_0
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsMeizuRom()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 114
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->meizuROMPermissionApply(Landroid/content/Context;)V

    goto :goto_0

    .line 115
    :cond_1
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsHuaweiRom()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 116
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->huaweiROMPermissionApply(Landroid/content/Context;)V

    goto :goto_0

    .line 117
    :cond_2
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIs360Rom()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 118
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->ROM360PermissionApply(Landroid/content/Context;)V

    .line 121
    :cond_3
    :goto_0
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->commonROMPermissionApply(Landroid/content/Context;)V

    return-void
.end method

.method private checkPermission(Landroid/content/Context;)Z
    .locals 2

    .line 60
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_3

    .line 61
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsMiuiRom()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->miuiPermissionCheck(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 63
    :cond_0
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsMeizuRom()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 64
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->meizuPermissionCheck(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 65
    :cond_1
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsHuaweiRom()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 66
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->huaweiPermissionCheck(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 67
    :cond_2
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIs360Rom()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 68
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->qikuPermissionCheck(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 71
    :cond_3
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->commonROMPermissionCheck(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method private commonROMPermissionApply(Landroid/content/Context;)V
    .locals 2

    .line 181
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsMeizuRom()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 182
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->meizuROMPermissionApply(Landroid/content/Context;)V

    goto :goto_0

    .line 184
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    .line 185
    new-instance v0, Lcom/framework/starlib/permission/FloatPermissionManager$5;

    invoke-direct {v0, p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager$5;-><init>(Lcom/framework/starlib/permission/FloatPermissionManager;Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/framework/starlib/permission/FloatPermissionManager;->showConfirmDialog(Landroid/content/Context;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private commonROMPermissionCheck(Landroid/content/Context;)Z
    .locals 7

    .line 92
    invoke-static {}, Lcom/framework/starlib/permission/rom/RomUtils;->checkIsMeizuRom()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->meizuPermissionCheck(Landroid/content/Context;)Z

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x1

    .line 95
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 96
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v2, v3, :cond_1

    .line 98
    :try_start_0
    const-class v2, Landroid/provider/Settings;

    const-string v3, "canDrawOverlays"

    new-array v4, v0, [Ljava/lang/Class;

    .line 99
    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v6

    .line 100
    invoke-virtual {v2, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 102
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "FloatPermissionManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public static getInstance()Lcom/framework/starlib/permission/FloatPermissionManager;
    .locals 2

    .line 39
    sget-object v0, Lcom/framework/starlib/permission/FloatPermissionManager;->instance:Lcom/framework/starlib/permission/FloatPermissionManager;

    if-nez v0, :cond_1

    .line 40
    const-class v0, Lcom/framework/starlib/permission/FloatPermissionManager;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lcom/framework/starlib/permission/FloatPermissionManager;->instance:Lcom/framework/starlib/permission/FloatPermissionManager;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Lcom/framework/starlib/permission/FloatPermissionManager;

    invoke-direct {v1}, Lcom/framework/starlib/permission/FloatPermissionManager;-><init>()V

    sput-object v1, Lcom/framework/starlib/permission/FloatPermissionManager;->instance:Lcom/framework/starlib/permission/FloatPermissionManager;

    .line 44
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 46
    :cond_1
    :goto_0
    sget-object v0, Lcom/framework/starlib/permission/FloatPermissionManager;->instance:Lcom/framework/starlib/permission/FloatPermissionManager;

    return-object v0
.end method

.method private huaweiPermissionCheck(Landroid/content/Context;)Z
    .locals 0

    .line 75
    invoke-static {p1}, Lcom/framework/starlib/permission/rom/HuaweiUtils;->checkFloatWindowPermission(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method private huaweiROMPermissionApply(Landroid/content/Context;)V
    .locals 1

    .line 138
    new-instance v0, Lcom/framework/starlib/permission/FloatPermissionManager$2;

    invoke-direct {v0, p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager$2;-><init>(Lcom/framework/starlib/permission/FloatPermissionManager;Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/framework/starlib/permission/FloatPermissionManager;->showConfirmDialog(Landroid/content/Context;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    return-void
.end method

.method private meizuPermissionCheck(Landroid/content/Context;)Z
    .locals 0

    .line 83
    invoke-static {p1}, Lcom/framework/starlib/permission/rom/MeizuUtils;->checkFloatWindowPermission(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method private meizuROMPermissionApply(Landroid/content/Context;)V
    .locals 1

    .line 151
    new-instance v0, Lcom/framework/starlib/permission/FloatPermissionManager$3;

    invoke-direct {v0, p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager$3;-><init>(Lcom/framework/starlib/permission/FloatPermissionManager;Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/framework/starlib/permission/FloatPermissionManager;->showConfirmDialog(Landroid/content/Context;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    return-void
.end method

.method private miuiPermissionCheck(Landroid/content/Context;)Z
    .locals 0

    .line 79
    invoke-static {p1}, Lcom/framework/starlib/permission/rom/MiuiUtils;->checkFloatWindowPermission(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method private miuiROMPermissionApply(Landroid/content/Context;)V
    .locals 1

    .line 164
    new-instance v0, Lcom/framework/starlib/permission/FloatPermissionManager$4;

    invoke-direct {v0, p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager$4;-><init>(Lcom/framework/starlib/permission/FloatPermissionManager;Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/framework/starlib/permission/FloatPermissionManager;->showConfirmDialog(Landroid/content/Context;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    return-void
.end method

.method private qikuPermissionCheck(Landroid/content/Context;)Z
    .locals 0

    .line 87
    invoke-static {p1}, Lcom/framework/starlib/permission/rom/QikuUtils;->checkFloatWindowPermission(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method private showConfirmDialog(Landroid/content/Context;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V
    .locals 1

    const-string v0, "\u60a8\u7684\u624b\u673a\u6ca1\u6709\u6388\u4e88\u60ac\u6d6e\u7a97\u6743\u9650\uff0c\u8bf7\u5f00\u542f\u540e\u518d\u8bd5"

    .line 211
    invoke-direct {p0, p1, v0, p2}, Lcom/framework/starlib/permission/FloatPermissionManager;->showConfirmDialog(Landroid/content/Context;Ljava/lang/String;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    return-void
.end method

.method private showConfirmDialog(Landroid/content/Context;Ljava/lang/String;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/framework/starlib/permission/FloatPermissionManager;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/framework/starlib/permission/FloatPermissionManager;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 219
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 220
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/framework/starlib/permission/FloatPermissionManager$7;

    invoke-direct {p2, p0, p3}, Lcom/framework/starlib/permission/FloatPermissionManager$7;-><init>(Lcom/framework/starlib/permission/FloatPermissionManager;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    const-string v0, "\u73b0\u5728\u53bb\u5f00\u542f"

    .line 221
    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/framework/starlib/permission/FloatPermissionManager$6;

    invoke-direct {p2, p0, p3}, Lcom/framework/starlib/permission/FloatPermissionManager$6;-><init>(Lcom/framework/starlib/permission/FloatPermissionManager;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V

    const-string p3, "\u6682\u4e0d\u5f00\u542f"

    .line 228
    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 236
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/framework/starlib/permission/FloatPermissionManager;->dialog:Landroid/app/Dialog;

    .line 237
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method public applyFloatWindow(Landroid/content/Context;)Z
    .locals 1

    .line 50
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->checkPermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 53
    :cond_0
    invoke-direct {p0, p1}, Lcom/framework/starlib/permission/FloatPermissionManager;->applyPermission(Landroid/content/Context;)V

    const/4 p1, 0x0

    return p1
.end method
