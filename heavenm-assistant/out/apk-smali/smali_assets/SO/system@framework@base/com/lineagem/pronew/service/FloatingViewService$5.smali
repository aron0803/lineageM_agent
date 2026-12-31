.class Lcom/lineagem/pronew/service/FloatingViewService$5;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->createSettingView(Landroid/view/LayoutInflater;)V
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

    .line 826
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$5;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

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

    .line 832
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$5;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const p2, 0x7f08036e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 834
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$5;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "ASwnJAgHICsKKRcMKQYWSVVVRmIpITILFREwIREhGEtCRxoIYURAWCIqf0Fc"

    invoke-static {p4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 836
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$5;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->GetArrayListByDungeonName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 840
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$5;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p3, p2, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const p4, 0x7f080567

    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Spinner;

    invoke-virtual {p2, p3, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->SetArrayToSpinner(Landroid/widget/Spinner;[Ljava/lang/String;)V

    :cond_0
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
