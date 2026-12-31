.class Lcom/framework/starlib/view/FloatLayout$MinimizeTask;
.super Landroid/os/AsyncTask;
.source "FloatLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/FloatLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MinimizeTask"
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
.field ID:I

.field Screenx:I

.field final synthetic this$0:Lcom/framework/starlib/view/FloatLayout;


# direct methods
.method private constructor <init>(Lcom/framework/starlib/view/FloatLayout;)V
    .locals 0

    .line 900
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 901
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->ID:I

    .line 902
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->Screenx:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/framework/starlib/view/FloatLayout;Lcom/framework/starlib/view/FloatLayout$1;)V
    .locals 0

    .line 900
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 900
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->doInBackground([Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Integer;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 905
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->ID:I

    const/4 v1, 0x1

    .line 906
    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->Screenx:I

    .line 907
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[+]MinimizeTask doInBackground"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v1}, Lcom/framework/starlib/view/FloatLayout;->access$900(Lcom/framework/starlib/view/FloatLayout;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/16 p1, 0x32

    if-ge v0, p1, :cond_1

    const-wide/16 v2, 0x64

    .line 911
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 912
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {p1}, Lcom/framework/starlib/view/FloatLayout;->access$300(Lcom/framework/starlib/view/FloatLayout;)I

    move-result p1

    iget v2, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->ID:I

    if-eq p1, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 916
    :cond_1
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[+]MainIconStateId Out"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v2}, Lcom/framework/starlib/view/FloatLayout;->access$300(Lcom/framework/starlib/view/FloatLayout;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ID="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v2, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->ID:I

    invoke-virtual {v0, v2}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string p1, "Executed"

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 900
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 3

    .line 926
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[+]MainIconStateId Out"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$300(Lcom/framework/starlib/view/FloatLayout;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ID="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->ID:I

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {p1}, Lcom/framework/starlib/view/FloatLayout;->access$300(Lcom/framework/starlib/view/FloatLayout;)I

    move-result p1

    iget v1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->ID:I

    if-ne p1, v1, :cond_0

    .line 928
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[+]FoldupIcon Screenx="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v2, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->Screenx:I

    invoke-virtual {v1, v2}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v0, p0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->Screenx:I

    invoke-static {p1, v0}, Lcom/framework/starlib/view/FloatLayout;->access$500(Lcom/framework/starlib/view/FloatLayout;I)V

    :cond_0
    return-void
.end method
