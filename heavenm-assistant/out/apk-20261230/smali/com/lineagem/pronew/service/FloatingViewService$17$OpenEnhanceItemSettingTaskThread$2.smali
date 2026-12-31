.class Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$2;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$mWM:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;Landroid/view/WindowManager;)V
    .locals 0

    .line 3975
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$2;->val$mWM:Landroid/view/WindowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 3979
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$2;->val$mWM:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$2;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    return-void
.end method
