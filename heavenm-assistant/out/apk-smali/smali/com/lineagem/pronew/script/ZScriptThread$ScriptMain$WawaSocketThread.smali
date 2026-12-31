.class public Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;
.super Ljava/lang/Thread;
.source "ZScriptThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WawaSocketThread"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;)V
    .locals 0

    .line 21184
    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 34

    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    .line 21200
    :goto_0
    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-boolean v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->IsEndAllThread:Z

    if-nez v3, :cond_9

    .line 21201
    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-boolean v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->SyncTeamLock:Z

    if-nez v3, :cond_7

    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-boolean v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->GettedTeamLock:Z

    const/4 v4, 0x1

    if-ne v3, v4, :cond_7

    .line 21202
    iget-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iput-boolean v4, v1, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->SyncTeamLock:Z

    .line 21203
    iget-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TickCount()J

    move-result-wide v1

    .line 21205
    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LineageMLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v3, v3, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastMap:Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

    .line 21206
    iget-object v5, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v5, v5, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LineageMLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v5, v5, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    .line 21207
    iget-object v6, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v6, v6, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LineageMLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v6, v6, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordBuffList:Ljava/util/List;

    .line 21208
    iget-object v7, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v14, v7, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->RecordLastCurrentMap:Ljava/lang/String;

    .line 21210
    iget-object v7, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    const/4 v15, 0x0

    if-eqz v7, :cond_6

    iget-object v7, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 21211
    iget-object v7, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-boolean v7, v7, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->自动跟随开关:Z

    if-nez v7, :cond_1

    iget-object v7, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v7, v7, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->MyPlayerName:Ljava/lang/String;

    iget-object v9, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v9, v9, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->队长名称:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    iget-object v7, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-boolean v7, v7, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->我是队长开关:Z

    if-nez v7, :cond_0

    goto :goto_1

    .line 21215
    :cond_0
    iget-object v7, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    goto :goto_2

    .line 21212
    :cond_1
    :goto_1
    iget-object v7, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v7, v7, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->队长名称:Ljava/lang/String;

    .line 21218
    :goto_2
    iget-object v9, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v9, v7}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    if-eqz v6, :cond_4

    .line 21223
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v9, v8

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;

    .line 21224
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2

    .line 21225
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "YA=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 21227
    :cond_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget v10, v10, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    :cond_3
    move-object v6, v9

    goto :goto_4

    :cond_4
    move-object v6, v8

    .line 21232
    :goto_4
    iget-object v8, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-boolean v8, v8, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->AttackStatus:Z

    if-ne v8, v4, :cond_5

    const/16 v22, 0x1

    goto :goto_5

    :cond_5
    const/16 v22, 0x0

    .line 21243
    :goto_5
    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DjgxDjIAJlU="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 21245
    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "HCE2EQQGHQYDK1sQDhsYDlFVe2Fx"

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->serviceIP:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 21246
    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v8, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LineageMLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v4, "GT0WCwI1OgwiIQE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget v10, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->MyServerDataPos:I

    iget-object v11, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    iget-object v12, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->serviceIP:Ljava/lang/String;

    iget v13, v3, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->mapid:I

    iget v4, v3, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    move v15, v4

    iget v4, v3, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    move/from16 v16, v4

    iget v4, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->curhp:I

    move/from16 v17, v4

    iget v4, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxhp:I

    move/from16 v18, v4

    iget v4, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->curmp:I

    move/from16 v19, v4

    iget v4, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxmp:I

    move/from16 v20, v4

    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget v4, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->MyStatus:I

    move/from16 v21, v4

    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v4, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->AttackPlayerName:Ljava/lang/String;

    move-object/from16 v23, v4

    iget v4, v5, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->lv:I

    move/from16 v24, v4

    iget v3, v3, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    move/from16 v26, v3

    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->挂机状态:I

    move/from16 v28, v3

    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->挂机点编号:I

    move/from16 v29, v3

    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->地监编号:I

    move/from16 v30, v3

    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->ActivationCode:Ljava/lang/String;

    move-object/from16 v31, v3

    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v3, v3, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->this$0:Lcom/lineagem/pronew/script/ZScriptThread;

    .line 21247
    invoke-virtual {v3}, Lcom/lineagem/pronew/script/ZScriptThread;->Time()J

    move-result-wide v32

    move-object/from16 v25, v7

    move-object/from16 v27, v6

    .line 21246
    invoke-virtual/range {v8 .. v33}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaCreateDataStr(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;IIIIIIIILjava/lang/String;ILjava/lang/String;ILjava/lang/String;IIILjava/lang/String;J)Ljava/lang/String;

    move-result-object v3

    .line 21248
    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v4, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LineageMLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v4, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaUpLoadAndGetTeamData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 21251
    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "OBk6GDMRJx0JMEg="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 21252
    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v4, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v4, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 21254
    iget-object v4, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v5, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "ASg6JAgHIA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->WawaReturnData:Lorg/json/JSONArray;

    .line 21262
    :cond_6
    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TickCount()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 21263
    iget-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iput-wide v3, v1, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->WawaInterval:J

    .line 21264
    iget-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "GywgCUEkPQYCZJP66YD49BINEg=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "IT4="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 21267
    iget-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-wide v5, v1, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->WawaThreadCount:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, v1, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->WawaThreadCount:J

    .line 21269
    iget-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$WawaSocketThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->SyncTeamLock:Z

    move-wide v1, v3

    :cond_7
    const-wide/16 v3, 0x7d0

    cmp-long v5, v1, v3

    if-gez v5, :cond_8

    const-wide/16 v3, 0x708

    .line 21274
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    goto/16 :goto_0

    :cond_8
    const-wide/16 v3, 0xa

    .line 21276
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    nop

    goto/16 :goto_0

    :cond_9
    return-void
.end method
