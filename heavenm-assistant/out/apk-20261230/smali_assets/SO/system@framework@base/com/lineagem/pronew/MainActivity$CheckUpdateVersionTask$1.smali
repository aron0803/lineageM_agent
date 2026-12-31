.class Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$1;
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


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;)V
    .locals 0

    .line 800
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$1;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 803
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$1;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    invoke-virtual {p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->BeginUpdateVersionTask()V

    .line 804
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$1;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iget-object p1, p1, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/lineagem/pronew/MainActivity;->access$102(Lcom/lineagem/pronew/MainActivity;Z)Z

    return-void
.end method
