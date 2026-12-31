.class Lcom/lineagem/pronew/service/FloatingViewService$22;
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
        Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 5242
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 5244
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 5245
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$22;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    .line 5247
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-direct {v0, p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$22;I)V

    .line 5248
    new-instance p1, Ljava/lang/Thread;

    const-string v1, "bBk/GgQVMA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 5249
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
