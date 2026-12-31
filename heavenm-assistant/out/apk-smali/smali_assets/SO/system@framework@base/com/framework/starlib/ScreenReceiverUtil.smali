.class public Lcom/framework/starlib/ScreenReceiverUtil;
.super Ljava/lang/Object;
.source "ScreenReceiverUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;,
        Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mScreenReceiver:Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;

.field private mStateReceiverListener:Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/framework/starlib/ScreenReceiverUtil;)Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mStateReceiverListener:Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;

    return-object p0
.end method


# virtual methods
.method public setScreenReceiverListener(Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;)V
    .locals 2

    .line 28
    iput-object p1, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mStateReceiverListener:Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;

    .line 30
    new-instance p1, Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;

    invoke-direct {p1, p0}, Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;-><init>(Lcom/framework/starlib/ScreenReceiverUtil;)V

    iput-object p1, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mScreenReceiver:Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;

    .line 31
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.intent.action.SCREEN_ON"

    .line 32
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.SCREEN_OFF"

    .line 33
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.USER_PRESENT"

    .line 34
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 35
    iget-object v0, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mScreenReceiver:Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public stopScreenReceiverListener()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/framework/starlib/ScreenReceiverUtil;->mScreenReceiver:Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
