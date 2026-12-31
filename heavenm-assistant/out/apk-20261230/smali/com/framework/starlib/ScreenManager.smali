.class public Lcom/framework/starlib/ScreenManager;
.super Ljava/lang/Object;
.source "ScreenManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenManager"

.field private static mSreenManager:Lcom/framework/starlib/ScreenManager;


# instance fields
.field private mActivityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/framework/starlib/ScreenManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static getScreenManagerInstance(Landroid/content/Context;)Lcom/framework/starlib/ScreenManager;
    .locals 1

    .line 27
    sget-object v0, Lcom/framework/starlib/ScreenManager;->mSreenManager:Lcom/framework/starlib/ScreenManager;

    if-nez v0, :cond_0

    .line 28
    new-instance v0, Lcom/framework/starlib/ScreenManager;

    invoke-direct {v0, p0}, Lcom/framework/starlib/ScreenManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/framework/starlib/ScreenManager;->mSreenManager:Lcom/framework/starlib/ScreenManager;

    .line 30
    :cond_0
    sget-object p0, Lcom/framework/starlib/ScreenManager;->mSreenManager:Lcom/framework/starlib/ScreenManager;

    return-object p0
.end method


# virtual methods
.method public finishActivity()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/framework/starlib/ScreenManager;->mActivityRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method public setSingleActivity(Landroid/app/Activity;)V
    .locals 1

    .line 35
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/framework/starlib/ScreenManager;->mActivityRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public startActivity()V
    .locals 3

    .line 44
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/framework/starlib/ScreenManager;->mContext:Landroid/content/Context;

    const-class v2, Lcom/framework/starlib/SinglePixelActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 45
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 46
    iget-object v1, p0, Lcom/framework/starlib/ScreenManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
