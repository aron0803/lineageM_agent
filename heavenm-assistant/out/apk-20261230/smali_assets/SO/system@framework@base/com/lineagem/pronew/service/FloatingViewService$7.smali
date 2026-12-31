.class Lcom/lineagem/pronew/service/FloatingViewService$7;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->AddButton_OnClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 1209
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1215
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-boolean p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordPathState:Z

    const v0, 0x7f080557

    if-nez p1, :cond_0

    .line 1216
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordPathState:Z

    .line 1217
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const-string v0, "qczLjszWveThrNbe"

    .line 1218
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1220
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v0, 0x7f08053a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 1223
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;

    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$7;Ljava/lang/String;)V

    .line 1224
    new-instance p1, Ljava/lang/Thread;

    const-string v1, "bBk/GgQVMA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1225
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 1229
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const-string v0, "pdvcjcb/veThrNbe"

    .line 1230
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1233
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordPathState:Z

    :goto_0
    return-void
.end method
