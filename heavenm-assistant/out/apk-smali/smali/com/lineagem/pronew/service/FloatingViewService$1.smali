.class Lcom/lineagem/pronew/service/FloatingViewService$1;
.super Landroid/os/Handler;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;Landroid/os/Looper;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 280
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x7f08056e

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 305
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->setRedDotVisibility(Z)V

    goto :goto_0

    .line 302
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->setRedDotVisibility(Z)V

    goto :goto_0

    .line 299
    :cond_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->showErrorDialog(ILjava/lang/String;)V

    goto :goto_0

    .line 293
    :cond_3
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/CheckBoxEx;

    .line 294
    invoke-virtual {v0}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v0

    if-ne v0, v2, :cond_5

    .line 295
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->OnScriptStop()V

    goto :goto_0

    .line 283
    :cond_4
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "Pzk2GhUnNxoMNAFS"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "F2YKGxUVJhw2JwcKGx1cXRI="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/CheckBoxEx;

    .line 285
    invoke-virtual {v0}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v0

    if-ne v0, v2, :cond_5

    .line 286
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "Pzk2GhUnNxoMNAE="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "F2YKGxUVJhw2JwcKGx1URw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$1;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->OnScriptRun()V

    .line 308
    :cond_5
    :goto_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void
.end method
