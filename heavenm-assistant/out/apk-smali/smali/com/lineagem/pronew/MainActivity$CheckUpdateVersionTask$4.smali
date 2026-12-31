.class Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CloseAlertAfterFixedSecond(Landroid/app/AlertDialog;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0

    .line 876
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iput-object p2, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 879
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;->val$handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;->val$runnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
