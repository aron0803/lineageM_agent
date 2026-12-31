.class Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$24;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DeletePathBackUpThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$24;I)V
    .locals 0

    .line 5640
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5641
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 5649
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080242

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 5650
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5651
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HCwjAC8VOQ1Y"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 5652
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "qtX4jfHSseDPrezHg97BgoyhHw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "cw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->WaitYesNoMsgBox(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 5653
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bpYgcJFRx5"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "e3pg"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 5654
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bp"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HCwjAEw="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->IsFileExist(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v3, "qsXHjevrseDPrezHg97Bgoyh"

    if-eqz v1, :cond_0

    .line 5655
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PiB3RQdUexsBJxQRD0aLw5vVkrMBqt7RhMPxRzUlAQtG"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 5656
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto :goto_0

    .line 5657
    :cond_0
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->IsFileExist(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5658
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PiB3RQdUexsBJxQRD0aLw5vVkrMBqt7RhMPxRw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 5659
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto :goto_0

    .line 5661
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "qsTpjNn5seDVrMLMjtf/"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 5664
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$24$DeletePathBackUpThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$24;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$24;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->AddPathSettingList(Landroid/widget/Spinner;)V

    return-void
.end method
