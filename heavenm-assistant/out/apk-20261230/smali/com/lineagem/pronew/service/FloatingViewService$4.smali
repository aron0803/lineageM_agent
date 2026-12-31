.class Lcom/lineagem/pronew/service/FloatingViewService$4;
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

    .line 780
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 786
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const p2, 0x7f08037b

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 788
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result p2

    const/4 p3, 0x4

    if-eqz p2, :cond_4

    const/4 p4, 0x1

    if-eq p2, p4, :cond_3

    const/4 p4, 0x2

    if-eq p2, p4, :cond_2

    const/4 p4, 0x3

    if-eq p2, p4, :cond_1

    if-eq p2, p3, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 802
    :cond_0
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f020015

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 799
    :cond_1
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f020012

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 796
    :cond_2
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f02005a

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 793
    :cond_3
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f020059

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 790
    :cond_4
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f02000a

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    :goto_0
    if-eqz p2, :cond_5

    .line 809
    iget-object p4, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p5, p4, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v0, 0x7f080372

    invoke-virtual {p5, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/Spinner;

    invoke-virtual {p4, p5, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->SetArrayToSpinner(Landroid/widget/Spinner;[Ljava/lang/String;)V

    .line 812
    :cond_5
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "pdTHjvj2sfTVo+7A"

    invoke-static {p4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const p4, 0x7f08056d

    if-nez p2, :cond_7

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "qdLZjcHVsfTVo+7A"

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    .line 815
    :cond_6
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    invoke-virtual {p1, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 813
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$4;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    invoke-virtual {p1, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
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
