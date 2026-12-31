.class Lcom/lineagem/pronew/service/FloatingViewService$42;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->ReadSettingAfterFixedms(Landroid/view/View;I)V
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

    .line 6565
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$42;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 6568
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$42;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowPopUpView:Landroid/view/View;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$42;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->TmpSettingJson:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadPopUpSetting(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method
