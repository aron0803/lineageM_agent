.class public Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ScreenReceiverUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/ScreenReceiverUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SreenBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/framework/starlib/ScreenReceiverUtil;


# direct methods
.method public constructor <init>(Lcom/framework/starlib/ScreenReceiverUtil;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;->this$0:Lcom/framework/starlib/ScreenReceiverUtil;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 45
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 46
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SreenLockReceiver-->\u76d1\u542c\u5230\u7cfb\u7edf\u5e7f\u64ad\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "KeepAppAlive"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iget-object p2, p0, Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;->this$0:Lcom/framework/starlib/ScreenReceiverUtil;

    invoke-static {p2}, Lcom/framework/starlib/ScreenReceiverUtil;->access$000(Lcom/framework/starlib/ScreenReceiverUtil;)Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string p2, "android.intent.action.SCREEN_ON"

    .line 50
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 51
    iget-object p1, p0, Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;->this$0:Lcom/framework/starlib/ScreenReceiverUtil;

    invoke-static {p1}, Lcom/framework/starlib/ScreenReceiverUtil;->access$000(Lcom/framework/starlib/ScreenReceiverUtil;)Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;->onSreenOn()V

    goto :goto_0

    :cond_1
    const-string p2, "android.intent.action.SCREEN_OFF"

    .line 52
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 53
    iget-object p1, p0, Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;->this$0:Lcom/framework/starlib/ScreenReceiverUtil;

    invoke-static {p1}, Lcom/framework/starlib/ScreenReceiverUtil;->access$000(Lcom/framework/starlib/ScreenReceiverUtil;)Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;->onSreenOff()V

    goto :goto_0

    :cond_2
    const-string p2, "android.intent.action.USER_PRESENT"

    .line 54
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 55
    iget-object p1, p0, Lcom/framework/starlib/ScreenReceiverUtil$SreenBroadcastReceiver;->this$0:Lcom/framework/starlib/ScreenReceiverUtil;

    invoke-static {p1}, Lcom/framework/starlib/ScreenReceiverUtil;->access$000(Lcom/framework/starlib/ScreenReceiverUtil;)Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/framework/starlib/ScreenReceiverUtil$SreenStateListener;->onUserPresent()V

    :cond_3
    :goto_0
    return-void
.end method
