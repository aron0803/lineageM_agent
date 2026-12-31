.class Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$16;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ReadPlayerTaskThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$16;I)V
    .locals 0

    .line 3688
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3689
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$16$ReadPlayerTaskThread(Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;)V
    .locals 2

    .line 3722
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->CalledElementID:I

    const v1, 0x7f0804ab

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 3725
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f0803e3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    :goto_0
    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 3731
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v1, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 3733
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_2

    .line 3734
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    iget-object p1, p1, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_1
    if-nez p1, :cond_2

    .line 3738
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v0, "pczdjunGsvTPrePojvzx"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_1
    return-void
.end method

.method public run()V
    .locals 3

    .line 3694
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->GamePID:I

    .line 3697
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 3698
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->GamePID:I

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 3700
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    .line 3712
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadPlayerInfo()Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    move-result-object v0

    goto :goto_0

    .line 3709
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$16;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$16;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadPlayerInfo()Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    move-result-object v0

    .line 3717
    :goto_0
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->GamePID:I

    if-eqz v1, :cond_0

    .line 3719
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 3720
    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$16$ReadPlayerTaskThread$DfSc3VFIyEG_Em7JJZp3R2ct-DI;

    invoke-direct {v2, p0, v0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$16$ReadPlayerTaskThread$DfSc3VFIyEG_Em7JJZp3R2ct-DI;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f080224 -> :sswitch_0
        0x7f080235 -> :sswitch_0
        0x7f08026d -> :sswitch_0
        0x7f0802e1 -> :sswitch_0
        0x7f0803e1 -> :sswitch_0
    .end sparse-switch
.end method
