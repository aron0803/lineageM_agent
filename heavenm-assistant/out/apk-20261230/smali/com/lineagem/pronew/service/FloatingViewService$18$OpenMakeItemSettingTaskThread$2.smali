.class Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->lambda$run$0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;)V
    .locals 0

    .line 4166
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 4174
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 4176
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string p3, "ASw8DSgAMQUhJQEC"

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 4177
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 4178
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService;->MakeItemData:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_4

    .line 4179
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "ASw8DSgAMQUhJQECRRoHHVcYGxFxbQ=="

    invoke-static {p4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p4, p4, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p4, p4, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p5, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p5, p5, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p5, p5, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p5, p5, Lcom/lineagem/pronew/service/FloatingViewService;->MakeItemData:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-virtual {p4, p5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 4180
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService;->MakeItemData:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;

    .line 4183
    iget-object p4, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p4, p4, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p4, p4, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p4, p4, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const p5, 0x7f0804ac

    invoke-virtual {p4, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Lcom/framework/starlib/control/SpinnerEx;

    .line 4184
    invoke-virtual {p4}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p5, :cond_3

    .line 4185
    invoke-virtual {p4}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    iget-object p5, p3, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->MainType:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_3

    .line 4191
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    const/4 p5, 0x1

    :cond_1
    :goto_1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 4192
    iget-object v3, p3, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->ItemName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p5, 0x0

    goto :goto_1

    :cond_2
    move v1, p5

    :cond_3
    if-ne v1, v0, :cond_0

    .line 4202
    iget-object p3, p3, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->ItemName:Ljava/lang/String;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4207
    :cond_4
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p3, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p3, p3, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p3, p3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p3, p3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const p4, 0x7f0804a8

    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Spinner;

    invoke-virtual {p2, p3, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->SetListToSpinner(Landroid/widget/Spinner;Ljava/util/List;)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
