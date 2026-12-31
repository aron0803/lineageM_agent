.class Lcom/lineagem/pronew/service/FloatingViewService$50;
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

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 7381
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 7383
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 7384
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v1, v1, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewgetProcessID(Ljava/lang/String;)I

    move-result v0

    .line 7385
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-boolean v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->IsCloudBackUping:Z

    if-nez v1, :cond_2

    .line 7386
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$50;)V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Integer;

    const/4 v3, 0x0

    .line 7387
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 7388
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-boolean v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IsCloudBackUping:Z

    .line 7390
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f050047

    const v1, 0x7f080273

    if-eq p1, v1, :cond_1

    const v1, 0x7f0804ac

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 7396
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 7397
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundColor(I)V

    goto :goto_0

    .line 7392
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 7393
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundColor(I)V

    goto :goto_0

    .line 7402
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v0, 0x7f0d0074

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
