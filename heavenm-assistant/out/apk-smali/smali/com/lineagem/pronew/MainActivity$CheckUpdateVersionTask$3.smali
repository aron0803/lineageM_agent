.class Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$alert:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;Landroid/app/AlertDialog;)V
    .locals 0

    .line 865
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iput-object p2, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->val$alert:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 868
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iget-object v0, v0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const-string v1, "F2YKIRI3OAcWIRE0"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKIRI3OAcWIRE0DgUNCF9HYlArKGpI"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iget-object v3, v3, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-static {v3}, Lcom/lineagem/pronew/MainActivity;->access$200(Lcom/lineagem/pronew/MainActivity;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 869
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iget-object v0, v0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-static {v0}, Lcom/lineagem/pronew/MainActivity;->access$200(Lcom/lineagem/pronew/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->this$1:Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    iget-object v0, v0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-static {v0}, Lcom/lineagem/pronew/MainActivity;->access$100(Lcom/lineagem/pronew/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 870
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->val$alert:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 871
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;->val$alert:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method
