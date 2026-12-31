.class Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->lambda$run$0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;

.field final synthetic val$spinner:Landroid/widget/Spinner;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;Landroid/widget/Spinner;)V
    .locals 0

    .line 3956
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;->val$spinner:Landroid/widget/Spinner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 3960
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    const p2, 0x7f080349

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 3961
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    const p2, 0x7f08034b

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 3962
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;->val$spinner:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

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
