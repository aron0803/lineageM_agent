.class Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;
.super Ljava/lang/Object;
.source "GBData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/GBData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ScreenCapLoopThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field TmpBagList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/framework/starlib/view/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field TmpBagList2:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/framework/starlib/view/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/framework/starlib/view/GBData;


# direct methods
.method constructor <init>(Lcom/framework/starlib/view/GBData;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 171
    iput-object p1, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->TmpBagList:Ljava/util/List;

    .line 172
    iput-object p1, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->TmpBagList2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "/data/local/screen.bmp"

    const-string v1, "[+]screencap"

    .line 175
    invoke-static {}, Lcom/framework/starlib/util/ProcessUtils;->getAppProcess()Ljava/lang/String;

    .line 176
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "screencap -p /data/local/screen.bmp"

    .line 177
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    iget-object v2, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    iget v2, v2, Lcom/framework/starlib/view/GBData;->ScreenCapLoopInedex:I

    .line 183
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    const-string v5, "su"

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    .line 188
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object v4

    invoke-virtual {v4}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v4

    invoke-virtual {v4}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    .line 189
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    const-string v5, "777"

    invoke-virtual {v4, v0, v5}, Lcom/framework/starlib/view/GBData;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-static {v1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    :cond_0
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    iget v4, v4, Lcom/framework/starlib/view/GBData;->ScreenCapLoopInedex:I

    if-ne v2, v4, :cond_2

    .line 196
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object v4

    invoke-virtual {v4}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v4

    invoke-virtual {v4}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    .line 197
    invoke-static {v1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    const/4 v5, 0x1

    iput-boolean v5, v4, Lcom/framework/starlib/view/GBData;->LockReadBitMap:Z

    .line 199
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    invoke-static {v4}, Lcom/framework/starlib/view/GBData;->access$000(Lcom/framework/starlib/view/GBData;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 200
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    invoke-static {v4}, Lcom/framework/starlib/view/GBData;->access$000(Lcom/framework/starlib/view/GBData;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 201
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/framework/starlib/view/GBData;->access$002(Lcom/framework/starlib/view/GBData;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 204
    :cond_1
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/framework/starlib/view/GBData;->access$002(Lcom/framework/starlib/view/GBData;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 205
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    const/4 v5, 0x0

    iput-boolean v5, v4, Lcom/framework/starlib/view/GBData;->LockReadBitMap:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v4, 0x1f4

    .line 209
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 214
    :catch_0
    :try_start_2
    iget-object v4, p0, Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;->this$0:Lcom/framework/starlib/view/GBData;

    iget v4, v4, Lcom/framework/starlib/view/GBData;->ScreenCapLoopInedex:I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    if-eq v2, v4, :cond_0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 222
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method
