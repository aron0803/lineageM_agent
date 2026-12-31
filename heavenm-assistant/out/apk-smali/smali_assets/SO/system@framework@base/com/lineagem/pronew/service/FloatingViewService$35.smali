.class Lcom/lineagem/pronew/service/FloatingViewService$35;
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


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 6221
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 6225
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_0

    move-object v0, v1

    goto/16 :goto_0

    .line 6248
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other2:Landroid/view/View;

    const v1, 0x7f080546

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6249
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    goto/16 :goto_0

    .line 6244
    :sswitch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803da

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6245
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    goto/16 :goto_0

    .line 6252
    :sswitch_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v1, 0x7f08038e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6253
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    goto :goto_0

    .line 6240
    :sswitch_3
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080316

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6241
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    goto :goto_0

    .line 6236
    :sswitch_4
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080315

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6237
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    goto :goto_0

    .line 6232
    :sswitch_5
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080314

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6233
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    goto :goto_0

    .line 6228
    :sswitch_6
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080313

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6229
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    goto :goto_0

    .line 6260
    :sswitch_7
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080242

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6261
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    goto :goto_0

    .line 6256
    :sswitch_8
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080156

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .line 6257
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    :goto_0
    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    .line 6269
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v1, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 6270
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 6272
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6273
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 6275
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 6276
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6277
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 6281
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 6283
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 6287
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/CharSequence;

    const/4 v4, -0x1

    new-instance v5, Lcom/lineagem/pronew/service/FloatingViewService$35$1;

    invoke-direct {v5, p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService$35$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$35;Ljava/util/List;)V

    invoke-virtual {v0, v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6294
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v3, 0x7f08030f

    const-string v4, "pczvjvLzser8oM7ejvnj"

    if-eq p1, v3, :cond_1

    .line 6299
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_2

    .line 6296
    :cond_1
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :goto_2
    const-string p1, "q+/tjc/u"

    .line 6304
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$35$2;

    invoke-direct {v3, p0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService$35$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$35;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v0, p1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6324
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 6325
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2

    .line 6326
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7f6

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_3

    .line 6328
    :cond_2
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 6330
    :goto_3
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_4

    :cond_3
    if-nez v0, :cond_4

    .line 6334
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v0, "pczdjunGsvTPrePojvzx"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_4
    :goto_4
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f080157 -> :sswitch_8
        0x7f080241 -> :sswitch_7
        0x7f08030f -> :sswitch_6
        0x7f080310 -> :sswitch_5
        0x7f080311 -> :sswitch_4
        0x7f080312 -> :sswitch_3
        0x7f08038f -> :sswitch_2
        0x7f0803d9 -> :sswitch_1
        0x7f080547 -> :sswitch_0
    .end sparse-switch
.end method
