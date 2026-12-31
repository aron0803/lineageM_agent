.class Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$23;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GetGuildListTaskThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$23;I)V
    .locals 0

    .line 5488
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5489
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$23$GetGuildListTaskThread(Ljava/util/List;)V
    .locals 10

    .line 5517
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->CalledElementID:I

    const v1, 0x7f080237

    const v2, 0x7f0803ab

    if-eq v0, v1, :cond_1

    if-eq v0, v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 5520
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803a9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5523
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080239

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    :goto_0
    const/4 v1, 0x1

    if-eqz v0, :cond_8

    if-eqz p1, :cond_8

    .line 5528
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 5529
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_9

    .line 5531
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5532
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 5534
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 5537
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_3

    .line 5538
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget-object v8, v8, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->gildname:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/4 v7, 0x0

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    if-ne v7, v1, :cond_4

    .line 5545
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget-object v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->gildname:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5546
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 5549
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 5551
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5555
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Z

    new-instance v5, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread$1;

    invoke-direct {v5, p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;Ljava/util/List;)V

    invoke-virtual {p1, v1, v4, v5}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5562
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->CalledElementID:I

    const-string v4, "pczvjvLzsv3Qo+78"

    if-eq v1, v2, :cond_6

    .line 5568
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_3

    .line 5565
    :cond_6
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :goto_3
    const-string v1, "q+/tjc/u"

    .line 5573
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread$2;

    invoke-direct {v2, p0, v0, v3}, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5595
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 5596
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_7

    .line 5597
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7f6

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_4

    .line 5599
    :cond_7
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 5601
    :goto_4
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_5

    :cond_8
    if-nez p1, :cond_9

    .line 5605
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v0, "pczdjunGsvTPrePojvzx"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_9
    :goto_5
    return-void
.end method

.method public run()V
    .locals 3

    .line 5494
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->GamePID:I

    .line 5498
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 5499
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->GamePID:I

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 5501
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->CalledElementID:I

    const v1, 0x7f080237

    if-eq v0, v1, :cond_0

    const v1, 0x7f0803ab

    if-eq v0, v1, :cond_0

    .line 5508
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadObject()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 5505
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$23;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$23;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadObject()Ljava/util/List;

    move-result-object v0

    .line 5512
    :goto_0
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;->GamePID:I

    if-eqz v1, :cond_1

    .line 5514
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 5515
    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$23$GetGuildListTaskThread$5jtyY8VMchKELgfzPwXoRggoH2c;

    invoke-direct {v2, p0, v0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$23$GetGuildListTaskThread$5jtyY8VMchKELgfzPwXoRggoH2c;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$23$GetGuildListTaskThread;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
