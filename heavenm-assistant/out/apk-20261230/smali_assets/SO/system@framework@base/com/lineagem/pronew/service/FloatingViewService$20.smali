.class Lcom/lineagem/pronew/service/FloatingViewService$20;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/service/FloatingViewService$20$OpenHolyStuffAdventureSettingTaskThread;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 4543
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$20;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 4546
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$20;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJxEROiUEIxwAKg0YAlxER0MpHjIcFR06Dw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "F2YKBw83OAEGLw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4551
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$20$OpenHolyStuffAdventureSettingTaskThread;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-direct {v0, p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$20$OpenHolyStuffAdventureSettingTaskThread;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$20;I)V

    .line 4552
    new-instance p1, Ljava/lang/Thread;

    const-string v1, "bBk/GgQVMA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 4553
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
