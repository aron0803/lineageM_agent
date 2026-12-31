.class Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$7;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RecordPathThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field Pos:Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

.field RecordPathName:Ljava/lang/String;

.field RecordedPath:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;",
            ">;"
        }
    .end annotation
.end field

.field TmpBagList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field TmpBagList2:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$7;Ljava/lang/String;)V
    .locals 1

    .line 1247
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1242
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->TmpBagList:Ljava/util/List;

    .line 1243
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->TmpBagList2:Ljava/util/List;

    .line 1244
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordedPath:Ljava/util/List;

    const-string v0, ""

    .line 1245
    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordPathName:Ljava/lang/String;

    .line 1248
    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordPathName:Ljava/lang/String;

    .line 1249
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method


# virtual methods
.method AddRecordPath(Lcom/lineagem/pronew/script/DThreadClass$MapCoor;)V
    .locals 3

    .line 1329
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v2, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    iget p1, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    invoke-direct {v0, v1, v2, p1}, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;II)V

    .line 1330
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordedPath:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method SaveRecordPath()V
    .locals 6

    .line 1335
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordedPath:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, ""

    if-lez v0, :cond_2

    .line 1336
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordedPath:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;

    .line 1337
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1338
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "dw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1340
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v5, v3, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "YA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v1, v2

    .line 1344
    :cond_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HCwjADIAJlU="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 1345
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    .line 1351
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v2, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bp"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HCwjAEw="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordPathName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1354
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1355
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$7$RecordPathThread$nDPVOixRlrWm1pajOE-dh22-6u4;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$7$RecordPathThread$nDPVOixRlrWm1pajOE-dh22-6u4;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1360
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pPr4jd/lsd/XoMr+jsT2j7WDEhxs"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->RecordPathName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$SaveRecordPath$0$FloatingViewService$7$RecordPathThread()V
    .locals 2

    .line 1356
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->AddPathSettingList(Landroid/widget/Spinner;)V

    return-void
.end method

.method public run()V
    .locals 14

    .line 1253
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 1255
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 1256
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->GamePID:I

    .line 1260
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;II)V

    .line 1261
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {v1, v3, v2, v2}, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;II)V

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 1266
    :goto_0
    :try_start_0
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-boolean v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->RecordPathState:Z

    const/4 v7, 0x1

    if-ne v6, v7, :cond_9

    .line 1267
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v6, v6, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v6}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v6

    iput v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->GamePID:I

    .line 1268
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->GamePID:I

    invoke-virtual {v6, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 1269
    iget v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->GamePID:I

    if-eqz v6, :cond_7

    .line 1270
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadPos()Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

    move-result-object v6

    .line 1271
    iget v7, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->mapid:I

    if-nez v7, :cond_1

    iget v7, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    if-eqz v7, :cond_0

    goto :goto_1

    .line 1309
    :cond_0
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v7, "pczdjunGsfTVoen1jtPJgZqp1onBq/rLhMzsRI3v/obu4Ynzmte7iKn68oH3/7H9+q306Y3h3A=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 1272
    :cond_1
    :goto_1
    iget v7, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    if-lez v7, :cond_8

    iget v7, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    if-lez v7, :cond_8

    .line 1273
    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    iget v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    sub-int/2addr v8, v9

    int-to-double v8, v8

    invoke-virtual {v7, v8, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->Abs(D)D

    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/high16 v9, 0x4024000000000000L    # 10.0

    const-string v11, "ZQ=="

    const-string v12, "YA=="

    cmpl-double v13, v7, v9

    if-gez v13, :cond_6

    :try_start_1
    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    iget v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    sub-int/2addr v8, v9

    int-to-double v8, v8

    invoke-virtual {v7, v8, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->Abs(D)D

    move-result-wide v7

    const-wide/high16 v9, 0x4014000000000000L    # 5.0

    cmpl-double v13, v7, v9

    if-ltz v13, :cond_2

    goto/16 :goto_2

    .line 1282
    :cond_2
    iget v7, v1, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v9, "pObcgdrqsvvvoenTgvTMgJWL17rZbV1IhuHijezJkNnMj8b+CBg="

    if-ne v7, v8, :cond_5

    :try_start_2
    iget v7, v1, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    if-ne v7, v8, :cond_5

    .line 1283
    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v10, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v10, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    cmp-long v7, v4, v2

    if-nez v7, :cond_3

    .line 1286
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v4}, Lcom/lineagem/pronew/service/FloatingViewService;->Time()J

    move-result-wide v4

    goto/16 :goto_4

    .line 1288
    :cond_3
    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v7}, Lcom/lineagem/pronew/service/FloatingViewService;->Time()J

    move-result-wide v7

    sub-long/2addr v7, v4

    const-wide/16 v9, 0x3

    cmp-long v13, v7, v9

    if-ltz v13, :cond_8

    .line 1289
    iget v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    if-ne v7, v8, :cond_4

    iget v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    if-eq v7, v8, :cond_8

    .line 1290
    :cond_4
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->AddRecordPath(Lcom/lineagem/pronew/script/DThreadClass$MapCoor;)V

    .line 1291
    iget v4, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    iput v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    .line 1292
    iget v4, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    iput v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    .line 1295
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "qffwjsntsd/Xo8HjguXqTw=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v6, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1299
    :cond_5
    iget v4, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    iput v4, v1, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    .line 1300
    iget v4, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    iput v4, v1, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    .line 1303
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v6, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto :goto_3

    .line 1274
    :cond_6
    :goto_2
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->AddRecordPath(Lcom/lineagem/pronew/script/DThreadClass$MapCoor;)V

    .line 1275
    iget v4, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    iput v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    .line 1276
    iget v4, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    iput v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    .line 1278
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "qffwjsntsd/Xo8HjguXqRxo="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v8, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v6, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    :goto_3
    move-wide v4, v2

    goto :goto_4

    .line 1314
    :cond_7
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$7;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$7;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v7, "pObcjeT8s/zNo/zajt7LjqS716TTpNbih/zm"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    :cond_8
    :goto_4
    const-wide/16 v6, 0x3e8

    .line 1317
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    goto/16 :goto_0

    .line 1319
    :cond_9
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService$7$RecordPathThread;->SaveRecordPath()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-void
.end method
