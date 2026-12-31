.class Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;
.super Landroid/os/AsyncTask;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$50;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CloudBackUpTask"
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

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$50;)V
    .locals 0

    .line 7407
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method public CheckFileExist(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 7884
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ID53"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "bDF3DxMRJEhC"

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "aw=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7885
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 7886
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 7887
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 7888
    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-le v2, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 7407
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->doInBackground([Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Integer;)Ljava/lang/String;
    .locals 36

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 7411
    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CalledElementID:I

    const/4 v2, 0x1

    .line 7412
    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->GamePID:I

    .line 7417
    iget v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CalledElementID:I

    const v4, 0x7f080273

    const-string v6, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bpYg=="

    const-string v7, "Yz4zCwAGMEc1LRYXHhsLFB18f3Y5KCQcIBc3Rw=="

    const-string v8, "Yz4zCwAGMEc1LRYXHhsLFB18f2IpOSMBDxN7"

    const-string v9, "HCwjAA=="

    const-string v10, "   "

    const-string v11, "F2YK"

    const-string v12, "ZQ=="

    const-string v13, "bGU="

    const-string v14, " "

    const-string v15, "Yw=="

    const-string v16, "e3pg"

    const-string v1, ""

    if-eq v3, v4, :cond_18

    const v4, 0x7f0804ac

    if-eq v3, v4, :cond_0

    return-object v1

    .line 7682
    :cond_0
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v4, 0x7f0d0008

    invoke-virtual {v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    .line 7683
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v4, 0x7f08056d

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/EditTextEx;

    .line 7684
    invoke-virtual {v3}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7687
    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v4, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudGetBackUpSettingList(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 7693
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 7695
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v19, "HygjHAgaMy4MKBAvAhoa"

    move-object/from16 v20, v8

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v19, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v7

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v8, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7696
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    .line 7697
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "dw=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 7699
    array-length v5, v4

    move-object v8, v1

    move-object/from16 v22, v9

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v9, v8

    :goto_0
    const-string v23, "Yz4zCwAGMEc1LRYXHhsLFB18f3Y5KCQcIBc3"

    const-string v24, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bp"

    const-string v25, "Yz4zCwAGMEc1LRYXHhsLFB18f2IpOSMBDxM="

    const-string v26, "Yjk6GA=="

    const-string v27, "CzgyGxVZ"

    move-object/from16 v28, v2

    if-ge v6, v5, :cond_a

    aget-object v2, v4, v6

    move/from16 v29, v5

    .line 7701
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v5, v3, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudGetBackUpSetting(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 7702
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_1

    .line 7704
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    move-object/from16 v30, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v31, v1

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    move/from16 v32, v6

    const v6, 0x7f0d0053

    invoke-virtual {v1, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v6, 0x7f0d0057

    invoke-virtual {v1, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v1, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result v6

    const/16 v18, 0x1

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v1, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 7705
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v6, 0x7f0d0053

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v6, 0x7f0d0057

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v5, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result v6

    const/16 v18, 0x1

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    const-wide/16 v5, 0x3e8

    .line 7707
    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7713
    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v1, v28

    goto/16 :goto_6

    :cond_1
    move-object/from16 v31, v1

    move-object/from16 v30, v3

    move/from16 v32, v6

    .line 7715
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    move-object/from16 v33, v9

    const v9, 0x7f0d0053

    invoke-virtual {v6, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v9, 0x7f0d005b

    invoke-virtual {v6, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v9, v7, 0x1

    invoke-virtual {v6, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    move/from16 v34, v7

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v7, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result v7

    const/16 v18, 0x1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 7716
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v7, 0x7f0d0053

    invoke-virtual {v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v7, 0x7f0d005b

    invoke-virtual {v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v7, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result v7

    const/16 v18, 0x1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7717
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 7719
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "HygjHAgaMy4MKBAwHxs="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7721
    invoke-static/range {v25 .. v25}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CheckFileExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object/from16 v1, v28

    .line 7722
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    move-object/from16 v1, v28

    const/4 v3, 0x1

    .line 7733
    :goto_1
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v7, "HygjHAgaMy4MKBAwHxs="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move/from16 v28, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v35, v8

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v7, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7734
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x4

    invoke-virtual {v3, v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static/range {v24 .. v24}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CheckFileExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 7735
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v28, 0x0

    .line 7746
    :cond_3
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x6

    invoke-virtual {v3, v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v27 .. v27}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static/range {v23 .. v23}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CheckFileExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 7747
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    goto :goto_2

    :cond_4
    move/from16 v3, v28

    :goto_2
    const/4 v6, 0x1

    if-ne v3, v6, :cond_7

    .line 7759
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x6

    invoke-virtual {v3, v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v27 .. v27}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 7760
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-static/range {v23 .. v23}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v2, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7761
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 7762
    :cond_5
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x4

    invoke-virtual {v3, v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 7763
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-static/range {v24 .. v24}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v2, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7764
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 7766
    :cond_6
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-static/range {v25 .. v25}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v2, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7767
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    move v7, v9

    move-object/from16 v9, v33

    goto/16 :goto_5

    .line 7771
    :cond_7
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x6

    invoke-virtual {v3, v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v27 .. v27}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 7772
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-static/range {v23 .. v23}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7773
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 7774
    :cond_8
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x4

    invoke-virtual {v3, v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 7775
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-static/range {v24 .. v24}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7776
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 7778
    :cond_9
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-static/range {v25 .. v25}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7779
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4
    move-object/from16 v9, v33

    move/from16 v7, v34

    :goto_5
    move-object/from16 v8, v35

    :goto_6
    add-int/lit8 v6, v32, 0x1

    move-object v2, v1

    move/from16 v5, v29

    move-object/from16 v3, v30

    move-object/from16 v1, v31

    goto/16 :goto_0

    :cond_a
    move-object/from16 v31, v1

    move-object/from16 v1, v28

    .line 7789
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_16

    .line 7790
    array-length v1, v4

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_16

    aget-object v3, v4, v2

    .line 7792
    invoke-static/range {v25 .. v25}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v3}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CheckFileExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 7795
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v9, 0x7f0d0083

    invoke-virtual {v7, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->Printf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->WaitYesNoMsgBox(Ljava/lang/String;Z)Z

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_b

    goto :goto_8

    :cond_b
    const/4 v5, 0x0

    goto :goto_9

    :cond_c
    :goto_8
    const/4 v5, 0x1

    .line 7802
    :goto_9
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v7, "HygjHAgaMy4MKBAwHxs="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v7, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7803
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v7, 0x4

    invoke-virtual {v6, v3, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-static/range {v24 .. v24}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v3}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CheckFileExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e

    .line 7805
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v10, 0x7f0d0081

    invoke-virtual {v9, v10}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "bGB3"

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "cw=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->WaitYesNoMsgBox(Ljava/lang/String;Z)Z

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_d

    goto :goto_a

    :cond_d
    const/4 v7, 0x0

    goto :goto_b

    :cond_e
    :goto_a
    move v7, v5

    .line 7812
    :goto_b
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v27 .. v27}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-static/range {v23 .. v23}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v3}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CheckFileExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10

    .line 7814
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v10, 0x7f0d0082

    invoke-virtual {v9, v10}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "bGB3"

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "cw=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x0

    invoke-virtual {v5, v6, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->WaitYesNoMsgBox(Ljava/lang/String;Z)Z

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_f

    goto :goto_c

    :cond_f
    const/4 v7, 0x0

    goto :goto_c

    :cond_10
    const/4 v6, 0x1

    const/4 v9, 0x0

    :goto_c
    if-ne v7, v6, :cond_13

    .line 7823
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v27 .. v27}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 7824
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PiB3RQdUexsBJxQRD0Y+DlFER0MpPngkLDMhDRYwNAAIRg=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, v31

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7825
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ITt3RQdUexsBJxQRD0Y+DlFER0MpPngkLDMhDRYwNAAIRg=="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "Yjk6GEE="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v23 .. v23}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7826
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_d

    :cond_11
    move-object/from16 v7, v31

    .line 7829
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x4

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 7830
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "PiB3RQdUexsBJxQRD0aLw5vVkrMBqt7RhMPxRw=="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7831
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ITt3RQdUexsBJxQRD0aLw5vVkrMBqt7RhMPxRw=="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "Yjk6GEE="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7832
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d

    .line 7836
    :cond_12
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "PiB3RQdUexsBJxQRD0Y+DlFER0MpPngkLCcxHBEtGwRE"

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7837
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ITt3RQdUexsBJxQRD0Y+DlFER0MpPngkLCcxHBEtGwRE"

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "Yjk6GEE="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v25 .. v25}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7838
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    :goto_d
    const/4 v6, 0x6

    :goto_e
    const/4 v10, 0x4

    goto/16 :goto_f

    :cond_13
    move-object/from16 v7, v31

    .line 7847
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v6, 0x6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v27 .. v27}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 7848
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "PiB3RQdUexsBJxQRD0Y+DlFER0MpPngkLDMhDRYwNAAIRg=="

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    goto :goto_e

    .line 7849
    :cond_14
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v10, 0x4

    invoke-virtual {v5, v3, v10}, Lcom/lineagem/pronew/service/FloatingViewService;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 7850
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "PiB3RQdUexsBJxQRD0aLw5vVkrMBqt7RhMPxRw=="

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    goto :goto_f

    .line 7853
    :cond_15
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "PiB3RQdUexsBJxQRD0Y+DlFER0MpPngkLCcxHBEtGwRE"

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    :goto_f
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v31, v7

    goto/16 :goto_7

    :cond_16
    move-object/from16 v7, v31

    .line 7860
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 7861
    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$50$CloudBackUpTask$iFkyueG_MPFLIFYQxatfze16xUE;

    invoke-direct {v2, v0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$50$CloudBackUpTask$iFkyueG_MPFLIFYQxatfze16xUE;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 7868
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v4, 0x7f0d0054

    invoke-virtual {v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ThreadshowOtherDialog(ILjava/lang/String;)V

    goto :goto_10

    :cond_17
    move-object v7, v1

    :goto_10
    return-object v7

    :cond_18
    move-object/from16 v19, v6

    move-object/from16 v21, v7

    move-object/from16 v20, v8

    move-object/from16 v22, v9

    const/4 v9, 0x0

    move-object v7, v1

    .line 7423
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-boolean v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverAuth:Z

    if-nez v1, :cond_1a

    .line 7425
    new-instance v1, Lcom/lineagem/pronew/script/ZScriptThread;

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {v1, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread;-><init>(Landroid/content/Context;Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 7426
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/lineagem/pronew/script/ZScriptThread;->BotPackageName:Ljava/lang/String;

    .line 7427
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMSI:Ljava/lang/String;

    iput-object v2, v1, Lcom/lineagem/pronew/script/ZScriptThread;->PhoneIMSI:Ljava/lang/String;

    .line 7428
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMEI:Ljava/lang/String;

    iput-object v2, v1, Lcom/lineagem/pronew/script/ZScriptThread;->PhoneIMEI:Ljava/lang/String;

    .line 7429
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenX:I

    iput v2, v1, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenX:I

    .line 7430
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenY:I

    iput v2, v1, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenY:I

    .line 7432
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v2, v1, Lcom/lineagem/pronew/script/ZScriptThread;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 7434
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "pdvcjcb/vcHyrNjqRUdAgo2125HEpP7/idndju3UkOn0j+fq17+d1ffos9DrkdbbgMbsh9DUiM2m1pO5bQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7437
    new-instance v2, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v2, v1, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;-><init>(Lcom/lineagem/pronew/script/ZScriptThread;Lcom/lineagem/pronew/script/ZScriptThread;)V

    .line 7439
    :try_start_1
    invoke-virtual {v2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Verify()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 7440
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "peTAgMz9suD1of/8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7441
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverAuth:Z

    .line 7442
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->ActivationCode:Ljava/lang/String;

    iput-object v2, v1, Lcom/lineagem/pronew/service/FloatingViewService;->EverAuthCard:Ljava/lang/String;

    goto :goto_11

    .line 7446
    :cond_19
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "peTAgMz9sczUouD0R4HF7Ne1utnw9bLtxJL5y4Lmz4rC/obKu9WIvqTUyA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_11
    const-wide/16 v1, 0x3e8

    .line 7452
    :try_start_2
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_12

    :catch_2
    nop

    .line 7462
    :cond_1a
    :goto_12
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-boolean v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverAuth:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_32

    .line 7465
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v2, 0x7f0d0008

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    .line 7470
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->EverAuthCard:Ljava/lang/String;

    .line 7472
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFilePath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFileName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7473
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFilePath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFileName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 7474
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFilePath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFileName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7475
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 7476
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFilePath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFileName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1b

    move-object v2, v7

    .line 7480
    :cond_1b
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v4, "F2YKPAwEBxwAFwER"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7482
    :cond_1c
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v2, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudCreateBackUpSettingFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Dz8yCRURFgkGLyATOQwPBFp9U0k="

    .line 7485
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 7486
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v4, 0x7f0d004c

    invoke-virtual {v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->showErrorDialog(ILjava/lang/String;)V

    goto/16 :goto_1f

    .line 7487
    :cond_1d
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->Len(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_31

    .line 7488
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "HywhDSIbMA0="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7501
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "ID53RxIQNwkXIFozAgoaEkBVQR4AAAQNFQA9BgI="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 7503
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_23

    .line 7504
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 7505
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6, v7, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7506
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v8, "YjU6BA=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v6, v9, v5, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_1e

    .line 7507
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v5, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    :cond_1e
    const/4 v9, 0x0

    goto :goto_13

    .line 7515
    :cond_1f
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v5, "GCIjCQ03Ox0LMA=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v8, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7516
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v3, v7

    move-object v5, v3

    const/16 v17, 0x0

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_22

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 7517
    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v9, "YjU6BA=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v23, v2

    const/4 v2, 0x1

    invoke-virtual {v8, v2, v6, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_21

    .line 7519
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->readBinaryFileStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_21

    .line 7522
    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v8, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->Len(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_21

    add-int/lit8 v17, v17, 0x1

    .line 7530
    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v11

    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v1, v6, v2, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudSaveBackUpSettingData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "Diw0AzQEBx0GJxAQGA=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 7531
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0086

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0061

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v17, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v4, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7532
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_15

    .line 7535
    :cond_20
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0086

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0057

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v17, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v4, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7536
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_15
    const-wide/16 v8, 0x1f4

    .line 7540
    :try_start_3
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_16

    :cond_21
    move-object/from16 v24, v11

    :catch_3
    :goto_16
    move-object/from16 v2, v23

    move-object/from16 v11, v24

    goto/16 :goto_14

    :cond_22
    move-object/from16 v24, v11

    move/from16 v2, v17

    move/from16 v17, v4

    goto :goto_17

    :cond_23
    move-object/from16 v24, v11

    move-object v3, v7

    move-object v5, v3

    const/4 v2, 0x0

    const/16 v17, 0x0

    .line 7553
    :goto_17
    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "ID53RxIQNwkXIFozAgoaEkBVQR4AABAdBAcgKQYn"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 7555
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_29

    .line 7556
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move/from16 v8, v17

    :goto_18
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_25

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 7557
    iget-object v11, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v11, v11, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v11, v7, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7558
    iget-object v11, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v11, v11, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v17, "YjU6BA=="

    move/from16 v20, v2

    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v3

    const/4 v3, 0x1

    invoke-virtual {v11, v3, v9, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_24

    .line 7559
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v3, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    :cond_24
    move/from16 v2, v20

    move-object/from16 v3, v23

    goto :goto_18

    :cond_25
    move/from16 v20, v2

    move-object/from16 v23, v3

    .line 7567
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "GCIjCQ03Ox0LMA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v24 .. v24}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v9, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7568
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object/from16 v3, v23

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 7569
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v9, "YjU6BA=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x1

    invoke-virtual {v6, v11, v4, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_27

    .line 7571
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->readBinaryFileStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_27

    .line 7574
    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v9, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Len(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_27

    add-int/lit8 v20, v20, 0x1

    .line 7579
    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v2

    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v1, v4, v6, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudSaveBackUpSettingData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "Diw0AzQEBx0GJxAQGA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 7580
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0088

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0061

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v20, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v8, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7581
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1a

    .line 7584
    :cond_26
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0088

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0057

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v20, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v8, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7585
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1a

    :cond_27
    move-object/from16 v17, v2

    :goto_1a
    move-object/from16 v2, v17

    goto/16 :goto_19

    :cond_28
    move/from16 v17, v8

    move/from16 v2, v20

    goto :goto_1b

    :cond_29
    move/from16 v20, v2

    move-object/from16 v23, v3

    .line 7596
    :goto_1b
    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "ID53RxIQNwkXIFqGz8CLx7B91bj1qODN"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 7598
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_2e

    .line 7599
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move/from16 v8, v17

    :goto_1c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 7600
    iget-object v11, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v11, v11, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v11, v7, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7601
    iget-object v11, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v11, v11, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    move/from16 v17, v2

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v20, v3

    const/4 v3, 0x1

    invoke-virtual {v11, v3, v9, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_2a

    .line 7602
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v3, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    :cond_2a
    move/from16 v2, v17

    move-object/from16 v3, v20

    goto :goto_1c

    :cond_2b
    move/from16 v17, v2

    move-object/from16 v20, v3

    .line 7610
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "GCIjCQ03Ox0LMA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v24 .. v24}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v9, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7611
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object/from16 v3, v20

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 7612
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x1

    invoke-virtual {v6, v11, v4, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_2d

    .line 7616
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->readBinaryFileStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2d

    .line 7619
    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v9, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Len(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_2d

    add-int/lit8 v17, v17, 0x1

    .line 7624
    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v2

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v1, v4, v6, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudSaveBackUpSettingData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "Diw0AzQEBx0GJxAQGA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 7627
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0087

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0061

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v17, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v8, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7628
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1e

    .line 7631
    :cond_2c
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0087

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v11, 0x7f0d0057

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v17, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    add-int/lit8 v11, v8, 0x1

    invoke-virtual {v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7632
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1e

    :cond_2d
    move-object/from16 v16, v2

    :goto_1e
    move-object/from16 v2, v16

    goto/16 :goto_1d

    :cond_2e
    move-object/from16 v20, v3

    :cond_2f
    const-string v2, "Dz8yCRURFgkGLyATOQwPBFp9U0k="

    .line 7661
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 7662
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ThreadSetClipText(Ljava/lang/String;)V

    .line 7663
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v4, 0x2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v9, 0x7f0d0085

    invoke-virtual {v8, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v9, 0x7f0d007c

    invoke-virtual {v8, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v9, 0x7f0d0062

    invoke-virtual {v8, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n\n "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\n"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v8, 0x7f0d0058

    invoke-virtual {v3, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->ThreadshowOtherDialog(ILjava/lang/String;)V

    .line 7664
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ThreadSetClipText(Ljava/lang/String;)V

    goto :goto_1f

    .line 7666
    :cond_30
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0d0084

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ThreadshowOtherDialog(ILjava/lang/String;)V

    goto :goto_1f

    .line 7670
    :cond_31
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0d0070

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto :goto_1f

    .line 7673
    :cond_32
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0d007a

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    :goto_1f
    return-object v7
.end method

.method public synthetic lambda$doInBackground$0$FloatingViewService$50$CloudBackUpTask()V
    .locals 2

    .line 7862
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v1, 0x7f080350

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 7863
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 7864
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 7865
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->AddPathSettingList(Landroid/widget/Spinner;)V

    return-void
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 7897
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "F2YK"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 7898
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7899
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 7901
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 7407
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 2

    .line 7910
    iget p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->CalledElementID:I

    const v0, 0x7f050042

    const v1, 0x7f080273

    if-eq p1, v1, :cond_1

    const v1, 0x7f0804ac

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 7916
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 7917
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundColor(I)V

    goto :goto_0

    .line 7912
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 7913
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 7924
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v0, 0x7f080350

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    .line 7925
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 7926
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 7929
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$50$CloudBackUpTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$50;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$50;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->IsCloudBackUping:Z

    return-void
.end method
