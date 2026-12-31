.class Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$22;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GetObjectListTaskThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$22;I)V
    .locals 0

    .line 5260
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5261
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$22$GetObjectListTaskThread(Ljava/util/List;)V
    .locals 9

    .line 5296
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x0

    goto/16 :goto_0

    .line 5314
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0805a8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 5308
    :sswitch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803e3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5323
    :sswitch_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080375

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5311
    :sswitch_3
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08033e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5305
    :sswitch_4
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5327
    :sswitch_5
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0802ba

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5317
    :sswitch_6
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08026e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5302
    :sswitch_7
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08023b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 5320
    :sswitch_8
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080222

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    :goto_0
    const/4 v1, 0x1

    if-eqz v0, :cond_b

    if-eqz p1, :cond_b

    .line 5333
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 5334
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_c

    .line 5336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5337
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 5339
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_9

    .line 5341
    iget v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->CalledElementID:I

    const v6, 0x7f080270

    const/4 v7, 0x6

    if-eq v5, v6, :cond_0

    const v6, 0x7f080224

    if-eq v5, v6, :cond_0

    const v6, 0x7f0805aa

    if-eq v5, v6, :cond_0

    const v6, 0x7f080377

    if-eq v5, v6, :cond_0

    const v6, 0x7f0802bc

    if-ne v5, v6, :cond_1

    .line 5343
    :cond_0
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget v5, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    if-eq v5, v7, :cond_1

    const/4 v5, 0x0

    goto :goto_2

    :cond_1
    const/4 v5, 0x1

    .line 5349
    :goto_2
    iget v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->CalledElementID:I

    const v8, 0x7f0802e4

    if-eq v6, v8, :cond_2

    const v8, 0x7f0803e5

    if-eq v6, v8, :cond_2

    const v8, 0x7f080235

    if-ne v6, v8, :cond_4

    .line 5351
    :cond_2
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    if-eq v6, v7, :cond_3

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    const/4 v8, 0x3

    if-ne v6, v8, :cond_4

    :cond_3
    const/4 v5, 0x0

    .line 5356
    :cond_4
    iget v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->CalledElementID:I

    const v8, 0x7f08033f

    if-ne v6, v8, :cond_7

    .line 5358
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    if-eq v6, v7, :cond_6

    :cond_5
    :goto_3
    const/4 v5, 0x0

    goto :goto_4

    .line 5361
    :cond_6
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget-object v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    if-eqz v6, :cond_5

    .line 5362
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget-object v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    const-string v7, "qePfgMzD"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_3

    :cond_7
    :goto_4
    if-ne v5, v1, :cond_8

    .line 5373
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    iget-object v5, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5374
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 5377
    :cond_9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 5379
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5383
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Z

    new-instance v4, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$1;

    invoke-direct {v4, p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;Ljava/util/List;)V

    invoke-virtual {p1, v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5390
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->CalledElementID:I

    const-string v3, "pczvjvLzs+bModvV"

    sparse-switch v1, :sswitch_data_1

    .line 5408
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_5

    :sswitch_9
    const-string v1, "pczvjvLzscbtrNjUg+nr"

    .line 5405
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_5

    .line 5396
    :sswitch_a
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_5

    :sswitch_b
    const-string v1, "pczvjvLzsujPo/zK"

    .line 5401
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :goto_5
    const-string v1, "q+/tjc/u"

    .line 5413
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$2;

    invoke-direct {v3, p0, v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {p1, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5446
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 5447
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_a

    .line 5448
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7f6

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_6

    .line 5450
    :cond_a
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 5452
    :goto_6
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_7

    :cond_b
    if-nez p1, :cond_c

    .line 5456
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v0, "pczdjunGsvTPrePojvzx"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_c
    :goto_7
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f080224 -> :sswitch_8
        0x7f080235 -> :sswitch_7
        0x7f080270 -> :sswitch_6
        0x7f0802bc -> :sswitch_5
        0x7f0802e4 -> :sswitch_4
        0x7f08033f -> :sswitch_3
        0x7f080377 -> :sswitch_2
        0x7f0803e5 -> :sswitch_1
        0x7f0805aa -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x7f080224 -> :sswitch_b
        0x7f080235 -> :sswitch_a
        0x7f080270 -> :sswitch_b
        0x7f0802e4 -> :sswitch_a
        0x7f08033f -> :sswitch_9
        0x7f0803e5 -> :sswitch_a
    .end sparse-switch
.end method

.method public run()V
    .locals 3

    .line 5266
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->GamePID:I

    .line 5270
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 5271
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->GamePID:I

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 5273
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    .line 5286
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadObject()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 5283
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$22;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadObject()Ljava/util/List;

    move-result-object v0

    .line 5291
    :goto_0
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->GamePID:I

    if-eqz v1, :cond_0

    .line 5293
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 5294
    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$22$GetObjectListTaskThread$Qg21GbHSJVVjLFBfC2FucAVCTdU;

    invoke-direct {v2, p0, v0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$22$GetObjectListTaskThread$Qg21GbHSJVVjLFBfC2FucAVCTdU;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f080224 -> :sswitch_0
        0x7f080235 -> :sswitch_0
        0x7f080270 -> :sswitch_0
        0x7f0802bc -> :sswitch_0
        0x7f0802e4 -> :sswitch_0
        0x7f080377 -> :sswitch_0
        0x7f0803e5 -> :sswitch_0
    .end sparse-switch
.end method
