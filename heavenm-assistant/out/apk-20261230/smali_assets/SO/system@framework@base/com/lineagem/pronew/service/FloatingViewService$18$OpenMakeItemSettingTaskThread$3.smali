.class Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$3;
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

    .line 4219
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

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

    .line 4223
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const p2, 0x7f0804a8

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 4224
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const p3, 0x7f0804ab

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    .line 4225
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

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
