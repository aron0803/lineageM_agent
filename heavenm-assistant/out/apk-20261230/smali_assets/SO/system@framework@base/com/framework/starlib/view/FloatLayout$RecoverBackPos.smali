.class Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;
.super Landroid/os/AsyncTask;
.source "FloatLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/FloatLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecoverBackPos"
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
.field LocX:I

.field LocY:I

.field final synthetic this$0:Lcom/framework/starlib/view/FloatLayout;


# direct methods
.method private constructor <init>(Lcom/framework/starlib/view/FloatLayout;)V
    .locals 0

    .line 864
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 865
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->LocX:I

    .line 866
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->LocY:I

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 864
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->doInBackground([Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Integer;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 869
    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->LocX:I

    const/4 v0, 0x1

    .line 870
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->LocY:I

    .line 871
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "RecoverBackPos doInBackground"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->LocX:I

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x64

    .line 873
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 877
    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RecoverBackPos doInBackground2"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v2, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->LocY:I

    invoke-virtual {v1, v2}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "Executed"

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 864
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 2

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 884
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$800(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v0, 0x1

    .line 885
    aget p1, p1, v0

    .line 890
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v1, v0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY:F

    float-to-int v1, v1

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Lcom/framework/starlib/view/FloatLayout;->access$902(Lcom/framework/starlib/view/FloatLayout;I)I

    .line 892
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {p1}, Lcom/framework/starlib/view/FloatLayout;->access$1000(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$1000(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 893
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {p1}, Lcom/framework/starlib/view/FloatLayout;->access$1000(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v0, v0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY:F

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v1}, Lcom/framework/starlib/view/FloatLayout;->access$900(Lcom/framework/starlib/view/FloatLayout;)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 895
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {p1}, Lcom/framework/starlib/view/FloatLayout;->access$1100(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$800(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v1}, Lcom/framework/starlib/view/FloatLayout;->access$1000(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
