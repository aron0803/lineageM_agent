.class Lcom/lineagem/pronew/service/FloatingViewService$49;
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
        Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 7197
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 7199
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 7200
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "GQQHBBQTPQYpLRdNLAgDAnxRX1Q="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKPSgkOB0CLRsvAgtAIFNdV38tIDJSQQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v3, v3, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7202
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-direct {v0, p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$49;I)V

    .line 7203
    new-instance p1, Ljava/lang/Thread;

    const-string v1, "bBk/GgQVMA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 7204
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
