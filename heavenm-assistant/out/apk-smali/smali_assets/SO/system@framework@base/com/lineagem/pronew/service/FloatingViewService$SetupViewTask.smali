.class Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;
.super Landroid/os/AsyncTask;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SetupViewTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 888
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method static synthetic lambda$doInBackground$1()V
    .locals 0

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 888
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->doInBackground([Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Integer;)Ljava/lang/String;
    .locals 4

    const-wide/16 v0, 0x1f4

    const/4 p1, 0x1

    .line 895
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 896
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 897
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$SetupViewTask$NGgGgckDKWqWIQzumn_8DKd0KIE;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$SetupViewTask$NGgGgckDKWqWIQzumn_8DKd0KIE;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 907
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 908
    sget-object v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$SetupViewTask$LNXSQwdnLN-lP5kgoZJ8gH6bwHM;->INSTANCE:Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$SetupViewTask$LNXSQwdnLN-lP5kgoZJ8gH6bwHM;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v0, 0x32

    .line 913
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 914
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 915
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$SetupViewTask$h9GQxnEBHnxHJBeGkzru8u98mA8;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$SetupViewTask$h9GQxnEBHnxHJBeGkzru8u98mA8;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v0, 0x7d0

    .line 918
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 922
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "qcXKjcb/seTzoM3OjcTMXQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "dg=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->showErrorDialog(ILjava/lang/String;)V

    goto :goto_0

    .line 920
    :catch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "qcXKjcb/seTzoM3OjcTM"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->showErrorDialog(ILjava/lang/String;)V

    :goto_0
    const-string p1, ""

    return-object p1
.end method

.method public synthetic lambda$doInBackground$0$FloatingViewService$SetupViewTask()V
    .locals 2

    .line 898
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    const/4 v1, 0x0

    .line 899
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    return-void
.end method

.method public synthetic lambda$doInBackground$2$FloatingViewService$SetupViewTask()V
    .locals 2

    .line 916
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "qvfBjePtscbpov3z"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewshowInitMessage(Ljava/lang/String;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 888
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 0

    .line 932
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->HideshowInitMessage()V

    return-void
.end method
