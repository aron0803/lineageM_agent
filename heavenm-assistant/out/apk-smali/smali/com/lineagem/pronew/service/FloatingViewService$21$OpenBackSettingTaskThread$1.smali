.class Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->lambda$run$0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;

.field final synthetic val$spinner:Landroid/widget/Spinner;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;Landroid/widget/Spinner;)V
    .locals 0

    .line 5207
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;->val$spinner:Landroid/widget/Spinner;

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

    .line 5211
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const p2, 0x7f08053f

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 5212
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const p2, 0x7f0802f4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 5213
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;->val$spinner:Landroid/widget/Spinner;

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
