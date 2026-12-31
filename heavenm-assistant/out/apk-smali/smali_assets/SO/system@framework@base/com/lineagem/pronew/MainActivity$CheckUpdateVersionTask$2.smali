.class Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->onPostExecute(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

.field final synthetic val$activity:Lcom/lineagem/pronew/MainActivity;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;Lcom/lineagem/pronew/MainActivity;)V
    .locals 0

    .line 810
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iput-object p2, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;->val$activity:Lcom/lineagem/pronew/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 813
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;->val$activity:Lcom/lineagem/pronew/MainActivity;

    iget-object p2, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iget-object p2, p2, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const v0, 0x7f0d003e

    invoke-virtual {p2, v0}, Lcom/lineagem/pronew/MainActivity;->getResStr(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 814
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 815
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iget-object p1, p1, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-static {p1, v0}, Lcom/lineagem/pronew/MainActivity;->access$102(Lcom/lineagem/pronew/MainActivity;Z)Z

    return-void
.end method
