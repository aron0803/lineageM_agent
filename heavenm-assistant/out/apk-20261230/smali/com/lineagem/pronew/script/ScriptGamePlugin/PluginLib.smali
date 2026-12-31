.class public Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;
.super Lcom/lineagem/pronew/script/DThreadClass;
.source "PluginLib.java"


# instance fields
.field private ApiHost:Ljava/lang/String;

.field ApiPort:I

.field private AppName:Ljava/lang/String;

.field private BackUpServerIP:Ljava/lang/String;

.field private BackUpServerPort:I

.field public Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

.field public CurrentGold:J

.field private EncryptKey:[I

.field private EncryptTeamKey:[I

.field public ExceptionScreenName:Ljava/lang/String;

.field public ExceptionScreenTime:I

.field public FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

.field public GameName:Ljava/lang/String;

.field public GeneralCurSelectMonstercalssid:J

.field public GeneralCurSelectMonsterid:J

.field public GetParentErr:I

.field IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

.field public IsRecordUIParent:I

.field public IsSeted文字数据:Ljava/lang/Boolean;

.field private IsWritePermission:Ljava/lang/Boolean;

.field public LastCurrentMap:Ljava/lang/String;

.field public LastLeaderSetting:Ljava/lang/String;

.field public LastMap:Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

.field public LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

.field public LastPlayerInfoTime:J

.field public LastPluginErrCount:I

.field public LastReadBagList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field public LastReadBagTime:J

.field public LastReadMapCoorJson:Lorg/json/JSONObject;

.field public LastReadMapCoorTime:J

.field public LastSetTimeStr:Ljava/lang/String;

.field public LastTestTeamSocketTime:J

.field public LastUIParent:Lorg/json/JSONArray;

.field private LogServerIP:Ljava/lang/String;

.field private LogServerPort:I

.field public MaxProgressCount:I

.field NextLineMarker:Ljava/lang/String;

.field public NowProgressCount:I

.field public ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

.field public PluginErrCount:I

.field public RecordBuffList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$BuffClass;",
            ">;"
        }
    .end annotation
.end field

.field public RecordPosX:I

.field public RecordPosY:I

.field SeparateSplitMarker:Ljava/lang/String;

.field private SpecialEncryptKey:[I

.field private TeamPort:I

.field private TeamServerIP:Ljava/lang/String;

.field public TeamServerLocalRecordTime:I

.field public TeamServerRecordTime:I

.field public TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

.field TimeStampMarker:Ljava/lang/String;

.field public WawaLocalRecordTime:J

.field private WawaServer:Ljava/lang/String;

.field public WawaServerRecordTime:J

.field public 文字数据:Lorg/json/JSONObject;

.field public 文字数据2:Lorg/json/JSONObject;

.field public 文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 48
    invoke-direct {p0}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    const/4 v0, 0x5

    new-array v1, v0, [I

    .line 51
    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    const/4 v1, 0x0

    .line 85
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 52
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    const-string v3, "fX9gRlFaZEZU"

    .line 53
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    const-string v4, "EwMDLzIRJDc="

    .line 55
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    const-string v4, "EwMDL04aCw=="

    .line 56
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    const-string v4, "E2l0JjUzAAEIF1FANA=="

    .line 57
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    const-string v4, "LyI6RgYVOQkLLRRNBwAAAlNXV1w="

    .line 58
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    const-wide/16 v4, 0x0

    .line 60
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServerRecordTime:J

    .line 61
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaLocalRecordTime:J

    .line 62
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    const-string v6, ""

    .line 64
    iput-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    new-array v7, v0, [I

    .line 66
    fill-array-data v7, :array_1

    iput-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    new-array v0, v0, [I

    .line 67
    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SpecialEncryptKey:[I

    const-string v0, "fXxjRlNNelpWcltSUw=="

    .line 70
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    const v0, 0xc73e

    .line 74
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    .line 77
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    .line 78
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NowProgressCount:I

    .line 80
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据:Lorg/json/JSONObject;

    const/4 v0, 0x0

    .line 83
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    .line 84
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    iput-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据2:Lorg/json/JSONObject;

    .line 85
    iput-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsSeted文字数据:Ljava/lang/Boolean;

    const-string v7, "fnxuRlZMel5TakBQ"

    .line 86
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LogServerIP:Ljava/lang/String;

    const v7, 0x97d1

    .line 87
    iput v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LogServerPort:I

    .line 90
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiHost:Ljava/lang/String;

    .line 91
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    .line 92
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    .line 93
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPluginErrCount:I

    .line 95
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CurrentGold:J

    .line 96
    iput-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    .line 97
    iput-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastSetTimeStr:Ljava/lang/String;

    .line 98
    iput-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastLeaderSetting:Ljava/lang/String;

    .line 100
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ExceptionScreenTime:I

    .line 101
    iput-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ExceptionScreenName:Ljava/lang/String;

    .line 102
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    .line 104
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordPosX:I

    .line 105
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordPosY:I

    .line 107
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetParentErr:I

    .line 108
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerRecordTime:I

    .line 109
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerLocalRecordTime:I

    .line 110
    new-instance v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    .line 115
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    .line 116
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 119
    new-instance v1, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    .line 120
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    .line 121
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfoTime:J

    .line 122
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordBuffList:Ljava/util/List;

    .line 124
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    .line 125
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonsterid:J

    .line 127
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    .line 128
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    .line 129
    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    .line 130
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagList:Ljava/util/List;

    const-string v0, "AAAHOi4="

    .line 422
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->AppName:Ljava/lang/String;

    .line 423
    iput-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsWritePermission:Ljava/lang/Boolean;

    .line 427
    new-instance v0, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    return-void

    nop

    :array_0
    .array-data 4
        0x5
        0x2
        0x8
        0x1
        0x3
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x4
        0x5
        0x7
        0x8
        0x1
    .end array-data
.end method

.method private CheckHuntOptionsResult(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const-string v1, "IyY="

    .line 2452
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "ISw5BgQG"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "LSowGgQHJwETIQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 2455
    :cond_1
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    return-object v0

    :cond_2
    return-object p1

    :cond_3
    :goto_0
    return-object v0
.end method

.method private ParsePlayerInfoFromJson(Lorg/json/JSONObject;)Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;
    .locals 8

    .line 1815
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 1816
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 1817
    iput-boolean v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->IsVaild:Z

    if-eqz p1, :cond_2

    const-string v2, "IDs="

    .line 1822
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->lv:I

    .line 1823
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "PyY+BA0XMA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->skillcd:I

    .line 1824
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "Hig0HiAAIAkGLw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvAttack:I

    .line 1825
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ATQWHBUVNwMWMBQXHho="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->MyAttackstatus:I

    .line 1829
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "PyglHggXMSE1"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->serviceIP:Ljava/lang/String;

    .line 1830
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "Hig0HiAAIAkGLxsCBgw="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvAttackname:Ljava/lang/String;

    .line 1831
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "Iiw6DQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    .line 1832
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "Hig0HiwNFRwRJRYIKRA6AlNd"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvMyAttackByTeam:I

    .line 1833
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "Hig0HiAAIAkGLzsCBgwsHmZVU1w="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvAttackNameByTeam:Ljava/lang/String;

    .line 1834
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFVtURkg8KA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsteridtype:I

    .line 1835
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFVtU"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterid:J

    .line 1836
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFXFFQFk8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterCurhp:I

    .line 1837
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFX9RSlk8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterMaxhp:I

    .line 1838
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "LzglABE="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->curhp:I

    .line 1839
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ISwvABE="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxhp:I

    .line 1840
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "LzglBRE="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->curmp:I

    .line 1841
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ISwvBRE="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxmp:I

    .line 1842
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "DTkjCQIfGREoKxsQHwwcNFtKVw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->AttackMyMonsterSize:I

    .line 1843
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "DzglOwQYMQsRCRoNGB0LFVFRXkI/JDM="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    int-to-long v4, v2

    iput-wide v4, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonstercalssid:J

    .line 1845
    iget-wide v4, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonstercalssid:J

    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    .line 1846
    iget-wide v4, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterid:J

    iput-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonsterid:J

    .line 1848
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "Nis="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->zf:I

    .line 1849
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "LTgjBw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->auto:I

    .line 1850
    iget v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->lv:I

    if-lez v2, :cond_0

    .line 1851
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "KTUn"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double v4, v4, v6

    iput-wide v4, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->exp:D

    .line 1856
    :cond_0
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "ASwvKgATFwcQKgE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->MaxBagCount:I

    .line 1859
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-gtz p1, :cond_1

    iget p1, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxhp:I

    if-lez p1, :cond_2

    .line 1860
    :cond_1
    iput-boolean v2, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->IsVaild:Z

    :cond_2
    return-object v0
.end method

.method private bytesToHexString([B)Ljava/lang/String;
    .locals 6

    .line 3746
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    .line 3747
    array-length v1, p1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3750
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    .line 3751
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    .line 3752
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 3753
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    .line 3754
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3756
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3758
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public static getMd5OfArray([B)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    :try_start_0
    const-string v1, "AQli"

    .line 3942
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 3944
    array-length v2, p0

    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 3946
    array-length v2, p0

    invoke-virtual {v1, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 3949
    :cond_0
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 3950
    :goto_0
    array-length v1, p0

    if-ge v3, v1, :cond_1

    .line 3952
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, p0, v3

    and-int/lit16 v2, v2, 0xff

    add-int/lit16 v2, v2, 0x100

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 3955
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3956
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMd5OfFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    .line 3912
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 p0, 0x400

    new-array p0, p0, [B

    const-string v2, "AQli"

    .line 3914
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_0
    :goto_0
    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 3918
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 3921
    invoke-virtual {v2, p0, v3, v4}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 3924
    :cond_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 3926
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 3927
    :goto_1
    array-length v1, p0

    if-ge v3, v1, :cond_2

    .line 3929
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, p0, v3

    and-int/lit16 v2, v2, 0xff

    add-int/lit16 v2, v2, 0x100

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 3932
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3933
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static md5(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "AQli"

    .line 3712
    :try_start_0
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 3713
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 3714
    new-instance v1, Ljava/math/BigInteger;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 p0, 0x10

    .line 3715
    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p0

    .line 3717
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x20

    if-ge v1, v2, :cond_0

    .line 3718
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-object p0

    :catch_0
    move-exception p0

    .line 3722
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public AddUIHeadList(Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 662
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 663
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 666
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 667
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    const/4 v3, 0x0

    .line 670
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const-string v5, "Iiw6DQ=="

    if-ge v3, v4, :cond_4

    .line 671
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 672
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v6, ""

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const/4 v4, 0x1

    if-lez v3, :cond_1

    const/4 v6, 0x0

    const/4 v7, 0x1

    :goto_1
    add-int/lit8 v8, v3, -0x1

    if-gt v6, v8, :cond_2

    .line 676
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v7, 0x0

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v7, 0x1

    :cond_2
    if-ne v7, v4, :cond_3

    .line 683
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 684
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 685
    invoke-virtual {p0, v0, v3, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 694
    :cond_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "ODQnDQ=="

    .line 695
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x39

    invoke-virtual {p0, v2, v3, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "ICQkHA=="

    .line 696
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 699
    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 705
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p1, v2, :cond_6

    .line 706
    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 708
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 709
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 715
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DSkzPSg8MQkBCBwQH0k9DkhVDw=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    return-object v1
.end method

.method public AttackMonster(Ljava/lang/String;)V
    .locals 3

    .line 1352
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1353
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "e3g="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1354
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1355
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public BuyListItem(Lorg/json/JSONArray;I)V
    .locals 3

    .line 1712
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1713
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eX0="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1714
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    if-lez p2, :cond_0

    const-string p2, "HyU4GCMBLS8KKxEQJwAdEw=="

    .line 1717
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1723
    :cond_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1724
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    return-void
.end method

.method public CClickUI(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DyE+CwohHVJffk8="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1161
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "DyE+CwohHQ=="

    .line 1163
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public CDbl(Ljava/lang/String;)D
    .locals 2

    .line 1894
    :try_start_0
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public CLNG(Ljava/lang/String;)I
    .locals 0

    .line 246
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public CSTR(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 2020
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 2021
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2022
    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 2023
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2024
    :cond_1
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_2

    .line 2025
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2026
    :cond_2
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    .line 2027
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2028
    :cond_3
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 2029
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_4
    const-string p1, ""

    return-object p1
.end method

.method public ChangeGameDefaultHPItem(II)V
    .locals 3

    .line 1234
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1235
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eXU="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1236
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "BQk="

    .line 1237
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1239
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 603
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 604
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "e3pg"

    .line 607
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p2, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Pzh3RQJUcwUOIBwRSw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "aw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 612
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public CheckIsMapOpen(Ljava/lang/String;)Z
    .locals 3

    .line 3210
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DyUyCwo9JyUENDoTDgdV"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-string v1, "BT4aCRE7JA0LfkQ="

    .line 3212
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0

    :cond_1
    const-string p1, "DyUyCwo9JyUENDoTDgc="

    .line 3218
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public CheckUIRun(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 1323
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1324
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x24

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Iiw6DQ=="

    .line 1325
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1326
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public CheckYesPickCount([Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/4 v1, 0x0

    .line 1599
    :goto_0
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    if-gt v0, v2, :cond_1

    .line 1600
    aget-object v2, p1, v0

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :cond_2
    return v0
.end method

.method public ChmodEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LyU6BwVU"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public ClearGuildData()V
    .locals 3

    .line 2510
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2511
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fnk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "LiQ5"

    .line 2512
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2513
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public CloseUILog()V
    .locals 3

    .line 633
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 634
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 635
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 636
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public CloudCheckBackUpMD5Data(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 3868
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DyUyCwoyPQQACRFW"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YWAyBgVZeQ=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object p2

    .line 3869
    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {p3, v0, v1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p2

    const-string p3, ""

    if-eqz p2, :cond_2

    .line 3872
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x1

    .line 3875
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p3, p2, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-lez p3, :cond_1

    .line 3876
    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p3

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr p3, p1

    invoke-virtual {p0, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    :cond_1
    return-object p2

    :cond_2
    :goto_0
    return-object p3
.end method

.method public CloudCreateBackUpSettingFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 3663
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dz8yCRURFgkGLyATOAwaE1teVQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YWAyBgVZeQ=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object v0

    .line 3665
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_3

    .line 3668
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 3671
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    .line 3672
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v2

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v2, p1

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string p1, "Dz8yCRURFgkGLyATOQwPBFp9U0k="

    .line 3674
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-object v0

    :cond_2
    const-string p1, "Dz8yCRURFgkGLyATOAwaE1teVQw="

    .line 3677
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    return-object v1
.end method

.method public CloudGetBackUpSetting(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 4005
    iget-object v3, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CygjOwwVOAQnJRYIHhktCEdeRg=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "YWAyBgVZeQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object v3

    .line 4006
    iget-object v4, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v7, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v4, v6, v7, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    if-eqz v3, :cond_b

    .line 4012
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_7

    .line 4015
    :cond_0
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v0, v7, v3, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_1

    .line 4016
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v8

    sub-int/2addr v6, v8

    invoke-virtual {v0, v3, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    :cond_1
    const-string v6, "Y2I="

    .line 4019
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v3, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 4020
    array-length v6, v3

    const/4 v8, 0x0

    if-le v6, v7, :cond_2

    .line 4021
    aget-object v6, v3, v8

    .line 4022
    aget-object v3, v3, v7

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v3

    goto :goto_0

    :cond_2
    move-object v6, v4

    const/4 v3, 0x0

    .line 4026
    :goto_0
    iput v3, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    .line 4027
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "AQliOxUGaUg="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    move-object v10, v4

    if-lez v3, :cond_9

    const/4 v9, 0x1

    :goto_1
    if-gt v9, v3, :cond_9

    .line 4032
    iput v9, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NowProgressCount:I

    .line 4034
    iget v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    if-lez v11, :cond_3

    .line 4035
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "qPXcgN39"

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "bKnvxU9aekhN"

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NowProgressCount:I

    int-to-double v13, v13

    iget v15, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    int-to-double v7, v15

    div-double/2addr v13, v7

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double v13, v13, v7

    double-to-int v7, v13

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "aWQ="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    :cond_3
    const/4 v7, 0x0

    :goto_2
    const/16 v8, 0xa

    if-ge v7, v8, :cond_8

    .line 4039
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "CygjOwwVOAQnJRYIPhk="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v0, v12}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v0, v12}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 4040
    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object v8

    .line 4041
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v13, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v11, v12, v13, v8}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 4044
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    goto :goto_3

    .line 4047
    :cond_4
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v0, v12, v8, v11}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v11

    if-lez v11, :cond_5

    .line 4048
    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v11

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v13

    sub-int/2addr v11, v13

    invoke-virtual {v0, v8, v11}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    :cond_5
    const-string v11, "CygjOwwVOAQnJRYIPhkoBltc"

    .line 4050
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    const-string v8, "CygjOwwVOAQnJRYIPhkoBltcEmMpOSURQQ=="

    .line 4052
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    goto :goto_4

    .line 4055
    :cond_6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "bB8yGxQYIFU="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 4056
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_5

    :cond_7
    :goto_3
    const/4 v12, 0x1

    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    :cond_8
    const/4 v12, 0x1

    :goto_5
    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    goto/16 :goto_1

    .line 4064
    :cond_9
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 4065
    invoke-virtual {v0, v10}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->hexToByteArray(Ljava/lang/String;)[B

    move-result-object v1

    .line 4067
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "GRkRRVk="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    .line 4069
    :catch_0
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    .line 4073
    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AQliOxUGaQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "YCAzXVxU"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 4075
    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->getMd5OfArray([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_7

    :cond_a
    move-object v4, v2

    :cond_b
    :goto_7
    return-object v4
.end method

.method public CloudGetBackUpSettingList(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 3888
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CygjKgAXPz0VFxAXHwAAAH5ZQUU="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YWAyBgVZeQ=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object v0

    .line 3889
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fX9k"

    .line 3891
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKKw0bIQwiIQEhCgoFMkJjV0U4JDkPLR0nHFg="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, ""

    if-eqz v0, :cond_3

    .line 3892
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 3895
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    .line 3896
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v2

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v2, p1

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string p1, "CygjOwQAIAELIzkKGB0oBltc"

    .line 3898
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-object v1

    :cond_2
    return-object v0

    :cond_3
    :goto_0
    return-object v1
.end method

.method public CloudGetBackUpSetting_old(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 3980
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CygjKgAXPz0VFxAXHwAAAA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YWAyBgVZeQ=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object p2

    .line 3981
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v0, v1, v2, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p2

    const-string v0, "F2YKKw0bIQwiIQ=="

    .line 3983
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKKw0bIQwiIQEhCgoFMkJjV0U4JDkPLR0nHFg="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    if-eqz p2, :cond_3

    .line 3984
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 3987
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, p2, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1

    .line 3988
    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v1

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v1, p1

    invoke-virtual {p0, p2, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    :cond_1
    const-string p1, "CygjOwQAIAELIzMCAgU="

    .line 3990
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-object v0

    :cond_2
    return-object p2

    :cond_3
    :goto_0
    return-object v0
.end method

.method public CloudSaveBackUpSettingData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 3783
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->StrToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 3787
    :goto_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xdac

    if-ge v5, v7, :cond_0

    .line 3788
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    add-int/lit16 v6, v5, 0xdac

    move/from16 v18, v6

    move v6, v5

    move/from16 v5, v18

    goto :goto_0

    .line 3795
    :cond_0
    iput v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    .line 3798
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    const-string v5, ""

    move-object v9, v5

    const/4 v7, 0x0

    .line 3800
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    const-string v11, "HywhDTIBNwsANwY="

    if-ge v7, v10, :cond_7

    .line 3801
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v7

    if-le v10, v8, :cond_1

    add-int/lit16 v10, v7, 0xdac

    .line 3803
    invoke-virtual {v3, v7, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    .line 3806
    :cond_1
    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 3810
    :goto_2
    iput v7, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NowProgressCount:I

    const/4 v12, 0x0

    :goto_3
    const/16 v13, 0xa

    if-ge v12, v13, :cond_6

    .line 3816
    iget-object v9, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v9, :cond_2

    .line 3817
    iget v14, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    if-lez v14, :cond_2

    .line 3818
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "qPXdjePH"

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "bKnvxU9aekhN"

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NowProgressCount:I

    move-object/from16 v16, v5

    int-to-double v4, v15

    iget v15, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    move-object/from16 v17, v9

    int-to-double v8, v15

    div-double/2addr v4, v8

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double v4, v4, v8

    double-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "aWQ="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, v17

    invoke-virtual {v5, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto :goto_4

    :cond_2
    move-object/from16 v16, v5

    .line 3822
    :goto_4
    iget-object v4, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "HyA2BA0nNR4AFxAXHwAAAA=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "YWAyBgVZeQ=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object v4

    .line 3823
    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v9, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v14, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v5, v9, v14, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, v16

    if-eqz v4, :cond_5

    .line 3826
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_5

    .line 3829
    :cond_3
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v14, 0x1

    invoke-virtual {v0, v14, v4, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_5

    .line 3830
    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v9

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v8

    sub-int/2addr v9, v8

    invoke-virtual {v0, v4, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 3832
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    if-ne v12, v13, :cond_5

    const-string v1, "Diw0AzQEMgkMKA=="

    .line 3834
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_4
    move-object v9, v4

    goto :goto_6

    :cond_5
    :goto_5
    move-object v9, v4

    add-int/lit8 v12, v12, 0x1

    const/16 v8, 0xdac

    goto/16 :goto_3

    :cond_6
    :goto_6
    add-int/lit16 v7, v7, 0xdac

    const/16 v8, 0xdac

    goto/16 :goto_1

    .line 3848
    :cond_7
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 3849
    invoke-static/range {p4 .. p4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->getMd5OfFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudCheckBackUpMD5Data(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Hyw6DSwwYQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "Diw0AzQEBx0GJxAQGA=="

    .line 3850
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_7

    :cond_8
    const-string v1, "CCQxDgQGMQYRCTFW"

    .line 3852
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_9
    :goto_7
    return-object v9
.end method

.method public CloudSaveBackUpSettingData_old(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 3686
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HywhDSMVNwMwNCYGHx0HCVU="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "YWAyBgVZeQ=="

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->NoMakeCode(Ljava/lang/String;)[B

    move-result-object v0

    .line 3687
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_4

    .line 3690
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    .line 3693
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1

    .line 3694
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v1

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p3

    sub-int/2addr v1, p3

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string p3, "Diw0AzQEBx0GJxAQGA=="

    .line 3697
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 3698
    invoke-static {p4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->getMd5OfFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloudCheckBackUpMD5Data(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "Hyw6DSwwYQ=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const-string p1, "CCQxDgQGMQYRCTFW"

    .line 3701
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_0
    return-object v0

    :cond_4
    :goto_1
    return-object v1
.end method

.method public CopyContentFile()V
    .locals 7

    .line 617
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "NTQuESw5MAw="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 618
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Yz4zCwAGMEc1LRYXHhsLFB0="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xb

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "LyI5HAQaIFlLIBQX"

    .line 621
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "LyI5HAQaIFpLIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIFtLIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIFxLIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIF1LIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIF5LIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x5

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIF9LIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x6

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIFBLIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x7

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIFFLIBQX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x8

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIFlVahECHw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x9

    aput-object v3, v2, v5

    const-string v3, "LyI5HAQaIFlUahECHw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xa

    aput-object v3, v2, v5

    :goto_0
    if-ge v4, v1, :cond_0

    .line 623
    aget-object v3, v2, v4

    .line 624
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Pzh3RQJUcwsVZFgFS0YKBkZRHVUtOTZHAhs5RgIlGAIFAA9JXllcVC0qMgVOEj0EADdaTQcAAAJTV1dcYwk2HABb"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "bGIkDAIVJgxKFBwAHxwcAkEf"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "Yw=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "aw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Execute(Ljava/lang/String;)Ljava/util/List;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public DeleteItem(IJ)V
    .locals 3

    .line 1253
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1254
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fXs="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSMyDBk="

    .line 1255
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1256
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1258
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1259
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    return-void
.end method

.method public DepositItem2(Ljava/lang/String;J)V
    .locals 3

    .line 1369
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1370
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Q="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1371
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1372
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1373
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1374
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    return-void
.end method

.method public DepositItem3(Ljava/lang/String;J)V
    .locals 3

    .line 1378
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1379
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Rm"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1380
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1381
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1382
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1383
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    return-void
.end method

.method public DirectClickUI(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CCQlDQIAASEmKBwAAFNUXQg="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1172
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CCQlDQIAASEmKBwAAA=="

    .line 1174
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public DumpGameSO()V
    .locals 3

    .line 588
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 589
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x59

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 590
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public Execute(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 415
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 416
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 417
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public FindUITreeNode(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 959
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CheckUIRun(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public FindWawaServer(Ljava/lang/String;)Z
    .locals 5

    .line 3510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HCQ5DzIbNwMAMA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3511
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GCgkHDIAJlU="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 3512
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object v0

    .line 3515
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    .line 3516
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    const/16 v2, 0x78ad

    invoke-virtual {v1, p1, v2, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    .line 3518
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    const/4 v1, 0x0

    const-string v3, "CiQ5DDURNQU2IQcVDhtOAVNZXlQo"

    if-eqz v0, :cond_2

    const-string v4, ""

    .line 3519
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    const-string v4, "GywgCTIRJh4ANj0GGQxDSldeVhxh"

    .line 3523
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3524
    iput v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    .line 3525
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    .line 3526
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const-string v0, "CiQ5DDURNQU2IQcVDhtONEdTUVQ/Pg=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 3527
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const-string v0, "GCg2BTIRJh4ANj0GGQw="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    .line 3531
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    return v1

    .line 3521
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    return v1
.end method

.method public FollowLeaderFight(Ljava/lang/String;)V
    .locals 4

    .line 1397
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1398
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fnU="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v2, "Pzo+HAIc"

    .line 1399
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1400
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-string v0, "fA=="

    .line 1401
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1402
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 1403
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "eH0="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, p1, v1, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1404
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v0, "Iiw6DQ=="

    .line 1405
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {p0, p1, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1406
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    :cond_0
    return-void
.end method

.method public FoundUICheck(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CygjPSg3PA0GLxAHUVNUXQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1134
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1135
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CiIiBgUhHSsNIRYI"

    .line 1137
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public FoundUIText(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CygjPSggMRARfk9ZUQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1104
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CiIiBgUhHTwAPAE="

    .line 1106
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public FoundUITextEx(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CygjPSggMRARAQ1ZUVNU"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1115
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CiIiBgUhHTwAPAEmEw=="

    .line 1117
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public GetActorClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ActorClass;",
            ">;"
        }
    .end annotation

    .line 2945
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2946
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2951
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2952
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2953
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2955
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2956
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->id:I

    const-string v4, "Aiw6DQ=="

    .line 2957
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->Name:Ljava/lang/String;

    const-string v4, "HhkuGAQ="

    .line 2958
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->RType:I

    const-string v4, "BT4WHAo="

    .line 2959
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->IsAtk:I

    const-string v4, "Jygu"

    .line 2960
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->key:I

    const-string v4, "NA=="

    .line 2961
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->x:D

    const-string v4, "NQ=="

    .line 2962
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->y:D

    const-string v4, "Ng=="

    .line 2963
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->z:D

    .line 2964
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetAllUITextLog()V
    .locals 3

    .line 597
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 598
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x63

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 599
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public GetChooseMonsterInfo()Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;
    .locals 4

    .line 1955
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 1957
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ODQnDQ=="

    .line 1958
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x43

    invoke-virtual {p0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1960
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 1963
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    const-string v2, "ACwkHCIcOwcWITgMBRoaAkBkW1wp"

    .line 1966
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterTime:I

    .line 1967
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjNQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfox:I

    .line 1968
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjNA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfoy:I

    .line 1969
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjAicBBQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfoOpid:I

    .line 1970
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjAzYFBA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfoName:Ljava/lang/String;

    const-string v2, "Cyw6DSIcOwcWITgMBRoaAkBkW1wp"

    .line 1972
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->GameChooseMonsterTime:I

    .line 1973
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "Cyw6DSIcOwcWITgMBRoaAkB5XFcjAicBBQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->GameChooseMonsterInfoOpid:I

    .line 1975
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCcdOBwANiYUAh0NDw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastFilterSwitch:I

    .line 1976
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHDMRNQsRBQEXCgoFKld2W0M/OQQfCAA3AA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastReactAttackMeFirstSwitch:I

    .line 1977
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCcbIQYBNAcKBBsHE0s="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastFoundpriority:I

    :cond_0
    return-object v0
.end method

.method public GetDescTxtByID(I)Ljava/lang/String;
    .locals 3

    .line 134
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsSeted文字数据:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 136
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InitDescTxtIndex()V

    const/4 v0, 0x1

    .line 137
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsSeted文字数据:Ljava/lang/Boolean;

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据:Lorg/json/JSONObject;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    const-string v0, ""

    if-lez p1, :cond_1

    .line 157
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    array-length v2, v1

    if-ge p1, v2, :cond_1

    .line 160
    aget-object p1, v1, p1

    if-eqz p1, :cond_1

    .line 163
    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;->Description:Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object p1, v0

    .line 169
    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    return-object p1
.end method

.method GetEquipSlotWithEquipCategory(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 p1, 0x1

    return p1

    :pswitch_1
    const/16 p1, 0x17

    goto :goto_0

    :pswitch_2
    const/16 p1, 0xf

    goto :goto_0

    :pswitch_3
    const/16 p1, 0x10

    goto :goto_0

    :pswitch_4
    const/16 p1, 0x11

    goto :goto_0

    :pswitch_5
    const/16 p1, 0x13

    goto :goto_0

    :pswitch_6
    const/16 p1, 0xd

    goto :goto_0

    :pswitch_7
    const/16 p1, 0xb

    goto :goto_0

    :pswitch_8
    const/16 p1, 0xa

    goto :goto_0

    :pswitch_9
    const/16 p1, 0x9

    goto :goto_0

    :pswitch_a
    const/16 p1, 0x8

    goto :goto_0

    :pswitch_b
    const/4 p1, 0x7

    goto :goto_0

    :pswitch_c
    const/4 p1, 0x6

    goto :goto_0

    :pswitch_d
    const/4 p1, 0x5

    goto :goto_0

    :pswitch_e
    const/4 p1, 0x4

    goto :goto_0

    :pswitch_f
    const/4 p1, 0x3

    goto :goto_0

    :pswitch_10
    const/4 p1, 0x2

    :goto_0
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public GetGameDataList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 1

    .line 2075
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 2079
    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {p3, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2081
    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0

    .line 2086
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const-string p2, "pcH4gMvQdY3+2pDh2I7s3dWZiNbV8LTo4w=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public GetGameDataListFromUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 1

    .line 2094
    iget p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, p3, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvSpecial(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 2098
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2100
    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p3
.end method

.method public GetHuntOptions()Lorg/json/JSONObject;
    .locals 3

    .line 2396
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2397
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "e3s="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2398
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CheckHuntOptionsResult(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public GetIsAutoCollect()Z
    .locals 3

    .line 3224
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRI1IRwKBxoPBwwNEw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "CygjIRI1IRwKBxoPBwwNEwgB"

    .line 3226
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1

    :cond_1
    const-string v0, "BT4WHRUbFwcJKBAAHw=="

    .line 3232
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public GetIsAutoFight()Z
    .locals 3

    .line 3143
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRI1IRwKBhQXHwUL"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "BT4WHRUbFgkRMBkGUVg="

    .line 3145
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1

    :cond_1
    const-string v0, "BT4WHRUbEgECLAE="

    .line 3151
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public GetIsFishing()Z
    .locals 3

    .line 3252
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRIyPRsNLRsE"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "JT4RARIcPQYCfkQ="

    .line 3254
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1

    :cond_1
    const-string v0, "JT4RARIcPQYC"

    .line 3260
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public GetIsTimeOverFish()Z
    .locals 3

    .line 3238
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRIgPQUACwMGGS8HFFpZXFY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "JT4DAQwRGx4ANjMKGAEHCVUKAw=="

    .line 3240
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1

    :cond_1
    const-string v0, "CygjIRIgPQUACwMGGS8HFFo="

    .line 3246
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public GetIsVillage()Z
    .locals 4

    .line 3267
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjARI9OhsMIBA1AgUCBlVV"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "JT4eBhIdMA0zLRkPCg4LXQ=="

    .line 3269
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "fQ=="

    .line 3270
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "CygjIRIiPQQJJRIG"

    .line 3276
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return v1
.end method

.method public GetItemClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    .line 3036
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3037
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_6

    .line 3044
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_6

    const/4 v1, 0x0

    .line 3045
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 3046
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 3048
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 3049
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    const-string v4, "KCgkCwgQ"

    .line 3050
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    const-string v4, "KDomAA0C"

    .line 3051
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    const-string v4, "KDokEgc="

    .line 3052
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const-string v4, "Ijg6"

    .line 3054
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    const-string v4, "Iy89"

    .line 3055
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->obj:Ljava/lang/String;

    const-string v4, "PignCQgG"

    .line 3056
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->repair:I

    const-string v4, "KTwiAREdOg0BPA=="

    .line 3057
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->equipinedx:I

    const-string v4, "JSMyDBk="

    .line 3058
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->inedx:I

    const-string v4, "ICI0Aw=="

    .line 3059
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->lock:I

    const-string v4, "BT4UBw4Y"

    .line 3062
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->IsCool:I

    const-string v4, "Dyw5Ig4WARsA"

    .line 3063
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->CanJobUse:I

    const-string v4, "DjgxDigw"

    .line 3064
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffID:I

    const-string v4, "BCwkKhQSMg=="

    .line 3065
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->HasBuff:I

    const-string v2, ""

    .line 3067
    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffName:Ljava/lang/String;

    .line 3068
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_0

    .line 3069
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffID:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffName:Ljava/lang/String;

    .line 3072
    :cond_0
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_4

    .line 3073
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    if-lez v2, :cond_1

    .line 3074
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "ZGY="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "ZQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    goto :goto_1

    .line 3077
    :cond_1
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    .line 3081
    :goto_1
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 3082
    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "qcLAj8Tps87qo+/n"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "q+jKj8f7s/Lh"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 3083
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "qcLAj8Tps87qo+/nSw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    goto :goto_2

    .line 3085
    :cond_2
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_3

    .line 3086
    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "qcLAgMjvsfr3o+/n"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "pOTMjfPms/Lh"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 3087
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "qcLAgMjvsfr3o+/nSw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    .line 3091
    :cond_3
    :goto_2
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->ItemGradeData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->GradeID:I

    .line 3092
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->ItemCatageryData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->CategoryID:I

    .line 3097
    :cond_4
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-object v0
.end method

.method public GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonBoolean(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonBoolean(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D
    .locals 1

    .line 321
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 1

    .line 313
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public GetLastPlayerInfo()Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;
    .locals 1

    .line 1905
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    return-object v0
.end method

.method public GetMapName(Lcom/lineagem/pronew/script/DThreadClass$MapCoor;)Ljava/lang/String;
    .locals 3

    .line 1987
    iget v0, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    const-string v1, "GSM8Hw4BOg=="

    if-nez v0, :cond_2

    .line 1988
    iget p1, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->mapid:I

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadMapNameByLandID(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1990
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 1991
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 1993
    :cond_0
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 1996
    :cond_1
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 2001
    :cond_2
    iget p1, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object p1

    .line 2003
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKLwQAGQkVChQODlQ="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    if-eqz p1, :cond_4

    .line 2005
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_3

    .line 2006
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 2008
    :cond_3
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 2012
    :cond_4
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    .line 2016
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    return-object p1
.end method

.method public GetMissionClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$MissionClass;",
            ">;"
        }
    .end annotation

    .line 2644
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2645
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2650
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2651
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2652
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2654
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2655
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;->id:I

    const-string v4, "Pzk2HBQH"

    .line 2656
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;->status:I

    const-string v4, "ODQnDQ=="

    .line 2657
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;->type:I

    .line 2659
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetPort()I
    .locals 1

    .line 241
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    return v0
.end method

.method public GetRelatedServerTime()J
    .locals 4

    .line 3354
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaLocalRecordTime:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServerRecordTime:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public GetSkillClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$SkillClass;",
            ">;"
        }
    .end annotation

    .line 2732
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2733
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2739
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2740
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2741
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2743
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2745
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "ODQnDQ=="

    .line 2746
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v2, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    .line 2747
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v5, :cond_0

    .line 2749
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据:Lorg/json/JSONObject;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    .line 2750
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据2:Lorg/json/JSONObject;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->id:I

    .line 2751
    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->type:I

    .line 2754
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public GetSkillClassListFromJsonArray2(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$SkillClass;",
            ">;"
        }
    .end annotation

    .line 2769
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2770
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2776
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2777
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2778
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2780
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2782
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    .line 2784
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v4, :cond_0

    .line 2786
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据3:Lorg/json/JSONObject;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    .line 2787
    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->id:I

    .line 2791
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public GetSkillClassListFromJsonArray3(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$SkillClass;",
            ">;"
        }
    .end annotation

    .line 2806
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2807
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2813
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2814
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2815
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2817
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2819
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    .line 2821
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v5, :cond_0

    .line 2823
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据3:Lorg/json/JSONObject;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    .line 2824
    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->id:I

    const-string v4, "Pzo+HAIc"

    .line 2825
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Switch:I

    .line 2829
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public GetStorageClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    .line 2980
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2981
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_4

    .line 2985
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_4

    const/4 v1, 0x0

    .line 2986
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 2987
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 2989
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2990
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    const-string v4, "KCgkCwgQ"

    .line 2991
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    const-string v4, "Ijg6"

    .line 2992
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    const-string v4, "Iy89"

    .line 2993
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->obj:Ljava/lang/String;

    const-string v4, "KDomAA0C"

    .line 2994
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    const-string v4, "KDokEgc="

    .line 2995
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    .line 2997
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_2

    .line 3000
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    if-lez v2, :cond_0

    .line 3001
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "ZGY="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "ZQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    goto :goto_1

    .line 3004
    :cond_0
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    .line 3008
    :goto_1
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1

    .line 3009
    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "qcLAj8Tps87qo+/n"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "q+jKj8f7s/Lh"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 3010
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "qcLAj8Tps87qo+/nSw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    goto :goto_2

    .line 3012
    :cond_1
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_2

    .line 3013
    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "qcLAgMjvsfr3o+/n"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v4, "pOTMjfPms/Lh"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 3014
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "qcLAgMjvsfr3o+/nSw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    .line 3020
    :cond_2
    :goto_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_4
    return-object v0
.end method

.method public GetStorageItem(Ljava/lang/String;J)V
    .locals 3

    .line 1386
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1387
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Q="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1388
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1389
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "ISIzDQ=="

    .line 1390
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1391
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1392
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    return-void
.end method

.method public GetTeamBuffClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$BuffClass;",
            ">;"
        }
    .end annotation

    .line 2845
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2846
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2850
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2851
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2852
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2854
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "LjgxDggQ"

    .line 2855
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    .line 2857
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_0

    .line 2858
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->Name:Ljava/lang/String;

    .line 2860
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public GetTeamClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$TeamClass;",
            ">;"
        }
    .end annotation

    .line 3113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3114
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 3119
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 3120
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 3121
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 3123
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 3124
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->id:I

    const-string v4, "HCE2EQQGHSw="

    .line 3125
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->PlayerID:J

    const-string v4, "Iiw6DQ=="

    .line 3126
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->Name:Ljava/lang/String;

    const-string v4, "ICg2DAQG"

    .line 3127
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->leader:I

    const-string v4, "BT4aDQ=="

    .line 3128
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->IsMe:I

    const-string v4, "LzglABE="

    .line 3129
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->curhp:J

    const-string v4, "ISwvABE="

    .line 3130
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->maxhp:J

    const-string v4, "ASwn"

    .line 3131
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->Map:Ljava/lang/String;

    .line 3132
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetTeleportClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;",
            ">;"
        }
    .end annotation

    .line 2701
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2702
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2707
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2708
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2709
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2711
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2712
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->id:I

    const-string v4, "GCg7DTEbJhwsAA=="

    .line 2713
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->TeleportID:I

    const-string v4, "BT4WBA0bIw=="

    .line 2714
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->isAllow:I

    const-string v4, "Aiw6DQ=="

    .line 2715
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->Name:Ljava/lang/String;

    .line 2716
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetUICheckListClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;",
            ">;"
        }
    .end annotation

    .line 2673
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2674
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2679
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2680
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2681
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2683
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "GQQ+DA=="

    .line 2684
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;->UIid:I

    const-string v4, "GQQZCQwR"

    .line 2685
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;->UIName:Ljava/lang/String;

    const-string v4, "BT4EAA4D"

    .line 2686
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;->IsShow:I

    .line 2687
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetUIChild(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 778
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 779
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 780
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 782
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public GetUIHeadList()Lorg/json/JSONArray;
    .locals 4

    .line 722
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 754
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ODQnDQ=="

    .line 755
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x33

    invoke-virtual {p0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "ICQkHA=="

    .line 756
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    const/4 v0, 0x0

    .line 758
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetParentErr:I

    .line 759
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x1

    .line 764
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetParentErr:I

    :cond_0
    return-object v0
.end method

.method public GetUIHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1144
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FoundUIText(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    const-string v1, "HigkHQ0A"

    .line 1146
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v0, "BCgv"

    .line 1147
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method public GetUIParent()Lorg/json/JSONArray;
    .locals 2

    .line 641
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v1, "FxA="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public GetUIText(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1087
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FoundUIText(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    const-string v1, "HigkHQ0A"

    .line 1089
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v0, "GDUj"

    .line 1090
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "DGkGHQAbcCg="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "bg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method public GetUIText2(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1076
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindUITreeNode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1079
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v1, "BT4FHQ8a"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v1, "GCgvHA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1080
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public GotoMission(I)V
    .locals 3

    .line 1448
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1449
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fX4="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1450
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1451
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 v0, 0x0

    .line 1452
    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    return-void
.end method

.method public InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 3583
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-gt p1, v1, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    if-lez p1, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 3586
    invoke-virtual {p2, p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public InitDescTxtIndex()V
    .locals 3

    const-string v0, "BSM+HCURJwsxPAEqBQ0LHxLWpLap4MCO9MSy5csFBxEKEF4="

    .line 184
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 186
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    if-nez v0, :cond_0

    const-string v0, "BSM+HCURJwsxPAEqBQ0LHxLWpLap4MCO9MSy5csFBxEKEF8="

    .line 187
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 189
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Str:Ljava/lang/String;

    const-class v2, [Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    .line 191
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v1, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    const-string v0, "BSM+HCURJwsxPAEqBQ0LHxLWpLap4MCO9MSy5csFBxEKEFw="

    .line 193
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 194
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Str:Ljava/lang/String;

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    .line 198
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据:Lorg/json/JSONObject;

    const/4 v0, 0x1

    .line 199
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsSeted文字数据:Ljava/lang/Boolean;

    const-string v0, "BSM+HCURJwsxPAEqBQ0LHwE="

    .line 231
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    return-void
.end method

.method public IsBagSpaceExists(I)Z
    .locals 4

    .line 3185
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CygjKgATBxgEJxAmEwAdE0EL"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const-string v2, "DiwwOxEVNw0gPBwQHxpU"

    .line 3188
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Yw=="

    .line 3192
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 3193
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    const/4 v3, 0x0

    if-lt v2, v1, :cond_0

    .line 3195
    aget-object v2, v0, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aget-object v0, v0, v3

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v2, v0

    if-lt v2, p1, :cond_0

    return v1

    :cond_0
    return v3

    :cond_1
    const-string p1, "DiwwOxEVNw0gPBwQHxo="

    .line 3204
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public IsChildListRunning(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 12

    .line 898
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 899
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastUIParent:Lorg/json/JSONArray;

    goto :goto_0

    .line 901
    :cond_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIParent()Lorg/json/JSONArray;

    move-result-object v0

    .line 904
    :goto_0
    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetParentErr:I

    const/4 v3, 0x0

    if-ne v2, v1, :cond_1

    .line 905
    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    goto :goto_1

    .line 907
    :cond_1
    iput v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    .line 910
    :goto_1
    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    const/16 v4, 0x64

    if-le v2, v4, :cond_2

    return v3

    :cond_2
    const-string v2, "BT4FHQ8a"

    const-string v4, "Iiw6DQ=="

    if-eqz v0, :cond_4

    const/4 v5, 0x0

    .line 915
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 916
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v6, v0, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v6

    .line 917
    iget-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 918
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    if-ne p1, v1, :cond_4

    .line 919
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v0, "Iy89"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_3
    if-eqz p1, :cond_8

    .line 927
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIChild(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 929
    :goto_4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v0, v6, :cond_7

    .line 930
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v6, p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v6

    .line 931
    array-length v7, p2

    const/4 v8, 0x0

    :goto_5
    if-ge v8, v7, :cond_6

    aget-object v9, p2, v8

    .line 932
    iget-object v10, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v6, v11}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 933
    iget-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    if-ne v6, v1, :cond_6

    const/4 v5, 0x1

    goto :goto_6

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_6
    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_7
    move v3, v5

    :cond_8
    return v3
.end method

.method public IsJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->IsJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public IsMapLoading()Z
    .locals 3

    .line 3157
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "DyUyCwo9JysQNjgCGyUBBlZZXFY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3158
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const-string v2, "BT4UHRM5NRgpKxQHAgcJXQM="

    .line 3160
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const-string v0, "BT4aCRE4OwkBLRsE"

    .line 3166
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "CT8lBxNVdCYQKBlDJwAdExJiV0U5Pzk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LibLogEx(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public ItemFilter(I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    .line 1627
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1630
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "ODQnDQ=="

    .line 1631
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "eHg="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v4, v6, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v6, "LywkDQ=="

    .line 1632
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "fA=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v4, v8, v10}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1634
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1635
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "eHs="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v8, v10, v12}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v10, "Pzo+HAIc"

    .line 1636
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v8, v12, v13}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    if-nez p1, :cond_0

    goto/16 :goto_7

    .line 1642
    :cond_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1643
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v4, v8, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1644
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v4, v7, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1646
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1647
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v8, v5, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1648
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v8, v5, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1651
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 1652
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 1653
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    const-string v11, "DywkDTEdNwMiKxoHGCMdCFw="

    const-string v12, "Iiw6DQ=="

    const-string v13, ""

    if-eqz v1, :cond_3

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 1657
    :goto_0
    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v14

    if-gt v15, v14, :cond_2

    .line 1658
    aget-object v14, v1, v15

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1

    .line 1659
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v17, v10

    .line 1660
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v18, v8

    aget-object v8, v1, v15

    invoke-virtual {v0, v14, v10, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1661
    invoke-virtual {v0, v5, v15, v14}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    add-int/lit8 v16, v16, 0x1

    goto :goto_1

    :cond_1
    move-object/from16 v18, v8

    move-object/from16 v17, v10

    :goto_1
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v10, v17

    move-object/from16 v8, v18

    goto :goto_0

    :cond_2
    move-object/from16 v18, v8

    move-object/from16 v17, v10

    .line 1665
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v4, v8, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_3
    move-object/from16 v18, v8

    move-object/from16 v17, v10

    const/16 v16, 0x0

    :goto_2
    if-eqz v2, :cond_6

    if-nez v16, :cond_6

    const/4 v5, 0x0

    .line 1669
    :goto_3
    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v8

    if-gt v5, v8, :cond_5

    .line 1670
    aget-object v8, v2, v5

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 1671
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1672
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aget-object v14, v2, v5

    invoke-virtual {v0, v8, v10, v14}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1673
    invoke-virtual {v0, v7, v5, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 1676
    :cond_5
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    :cond_6
    const-string v5, "fQ=="

    if-nez v1, :cond_7

    if-eqz v2, :cond_9

    :cond_7
    if-nez v16, :cond_8

    .line 1681
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_4

    :cond_8
    if-lez v16, :cond_9

    .line 1683
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    :cond_9
    :goto_4
    if-eqz v3, :cond_c

    const/4 v14, 0x0

    .line 1689
    :goto_5
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v1

    if-gt v14, v1, :cond_b

    .line 1690
    aget-object v1, v3, v14

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 1691
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1692
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aget-object v6, v3, v14

    invoke-virtual {v0, v1, v2, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1693
    invoke-virtual {v0, v9, v14, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_a
    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    :cond_b
    const-string v1, "GyU+HAQxJR0MND8QBAc="

    .line 1696
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v18

    invoke-virtual {v0, v2, v1, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1697
    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_6

    :cond_c
    move-object/from16 v2, v18

    .line 1701
    :goto_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FSgkJg4mMRkQIQYXVg=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1702
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GyU+HAQmMRkQIQYXVg=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    move-object v8, v2

    .line 1705
    :goto_7
    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 1706
    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public KeepUI()V
    .locals 1

    const/4 v0, 0x1

    .line 1019
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    .line 1020
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIParent()Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastUIParent:Lorg/json/JSONArray;

    return-void
.end method

.method public LCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 1124
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public LeaveTeam()V
    .locals 3

    .line 1317
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1318
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f30="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1319
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public Left(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 3283
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    const/4 v0, 0x0

    .line 3284
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public Len(Ljava/lang/String;)I
    .locals 0

    .line 2037
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public LibLogEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public MissionAchieve()Lorg/json/JSONArray;
    .locals 3

    .line 1472
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1473
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3k="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1474
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public MonsterFilter(I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    .line 1506
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "ODQnDQ=="

    .line 1507
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "eg=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v5, "Pzo+HAIc"

    .line 1508
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move/from16 v6, p1

    invoke-virtual {v0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "LyIiGhURJxE="

    .line 1509
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1511
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 1512
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 1513
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    const-string v9, "Iiw6DQ=="

    const-string v10, ""

    const/4 v11, 0x1

    if-eqz v1, :cond_5

    const/4 v12, 0x0

    .line 1517
    :goto_0
    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v13

    if-gt v12, v13, :cond_4

    .line 1518
    aget-object v13, v1, v12

    if-eqz v13, :cond_3

    .line 1519
    aget-object v13, v1, v12

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_3

    if-lez v12, :cond_1

    const/4 v13, 0x0

    const/4 v14, 0x1

    :goto_1
    add-int/lit8 v15, v12, -0x1

    if-gt v13, v15, :cond_2

    .line 1523
    aget-object v15, v1, v12

    aget-object v6, v1, v13

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v14, 0x0

    :cond_0
    add-int/lit8 v13, v13, 0x1

    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    const/4 v14, 0x1

    :cond_2
    if-ne v14, v11, :cond_3

    .line 1530
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1531
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    aget-object v14, v1, v12

    invoke-virtual {v0, v6, v13, v14}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1532
    invoke-virtual {v0, v5, v12, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_3
    add-int/lit8 v12, v12, 0x1

    const/4 v6, 0x0

    goto :goto_0

    :cond_4
    const-string v1, "PD8+BxMdIBE6JQEXCgoF"

    .line 1538
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    :cond_5
    if-eqz v2, :cond_b

    const/4 v1, 0x0

    .line 1542
    :goto_2
    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v5

    if-gt v1, v5, :cond_a

    .line 1543
    aget-object v5, v2, v1

    if-eqz v5, :cond_9

    .line 1544
    aget-object v5, v2, v1

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    if-lez v1, :cond_7

    const/4 v5, 0x0

    const/4 v6, 0x1

    :goto_3
    add-int/lit8 v12, v1, -0x1

    if-gt v5, v12, :cond_8

    .line 1548
    aget-object v12, v2, v1

    aget-object v13, v2, v5

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    const/4 v6, 0x0

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_7
    const/4 v6, 0x1

    :cond_8
    if-ne v6, v11, :cond_9

    .line 1555
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1556
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aget-object v12, v2, v1

    invoke-virtual {v0, v5, v6, v12}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1557
    invoke-virtual {v0, v7, v1, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_a
    const-string v1, "NSgkNwAAIAkGLw=="

    .line 1562
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    :cond_b
    if-eqz v3, :cond_11

    const/4 v1, 0x0

    .line 1566
    :goto_4
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    if-gt v1, v2, :cond_10

    .line 1567
    aget-object v2, v3, v1

    if-eqz v2, :cond_f

    .line 1568
    aget-object v2, v3, v1

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    if-lez v1, :cond_d

    const/4 v2, 0x0

    const/4 v5, 0x1

    :goto_5
    add-int/lit8 v6, v1, -0x1

    if-gt v2, v6, :cond_e

    .line 1572
    aget-object v6, v3, v1

    aget-object v7, v3, v2

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    const/4 v5, 0x0

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_d
    const/4 v5, 0x1

    :cond_e
    if-ne v5, v11, :cond_f

    .line 1578
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1579
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aget-object v6, v3, v1

    invoke-virtual {v0, v2, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1580
    invoke-virtual {v0, v8, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_10
    const-string v1, "IiIICRUANQsO"

    .line 1586
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1590
    :cond_11
    iget-object v1, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1591
    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-string v1, "Cm0aBw8HIA0XAhwPHwwc"

    .line 1592
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    return-void
.end method

.method public MoveTo(II)V
    .locals 3

    .line 1430
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1431
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "NA=="

    .line 1432
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "NQ=="

    .line 1433
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1434
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1435
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    return-void
.end method

.method public NoTeamFollowLeaderFight(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1411
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1412
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eH0="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1413
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Iiw6DQ=="

    .line 1414
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1415
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public OpenNPC(Ljava/lang/String;)V
    .locals 3

    .line 1344
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1345
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fX0="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1346
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1347
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public OpenObject(Ljava/lang/String;)V
    .locals 3

    .line 1456
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1457
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1458
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1459
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public OpenTelePortMap(II)V
    .locals 3

    .line 1439
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1440
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fXg="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "NA=="

    .line 1441
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "NQ=="

    .line 1442
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1443
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1444
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    return-void
.end method

.method public OpenUILog()V
    .locals 3

    .line 581
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 582
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 583
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 584
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public ReactMonster(I)V
    .locals 3

    .line 1331
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1332
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fns="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 1336
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1338
    :cond_0
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1340
    :goto_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public ReadActorList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ActorClass;",
            ">;"
        }
    .end annotation

    const-string v0, "CygjKQIAOxopLQYX"

    .line 2112
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DS4jBxM4PRsR"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pMPgje7isNLfo/zKjuH5j5OY"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetGameDataList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2115
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2116
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2118
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetActorClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadActorListFromUI()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ActorClass;",
            ">;"
        }
    .end annotation

    const-string v0, "CygjKQIAOxopLQYX"

    .line 2124
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DS4jBxM4PRsR"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pMPgje7isNLfo/zKjuH5j5OY"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetGameDataListFromUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2127
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2128
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2130
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetActorClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadAllSkill()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$SkillClass;",
            ">;"
        }
    .end annotation

    .line 2335
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2336
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x34

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2338
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2339
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2340
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2342
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    .line 2343
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetSkillClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadAllSkill2()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$SkillClass;",
            ">;"
        }
    .end annotation

    .line 2350
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2351
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x48

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2353
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2354
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2355
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2357
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    .line 2358
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetSkillClassListFromJsonArray2(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadAllState()V
    .locals 3

    .line 1870
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1871
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1873
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "PCIk"

    .line 1878
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1880
    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    .line 1881
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    :cond_1
    const-string v1, "PCE2EQQG"

    .line 1884
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1886
    invoke-direct {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParsePlayerInfoFromJson(Lorg/json/JSONObject;)Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    move-result-object v0

    .line 1887
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    .line 1888
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfoTime:J

    :cond_2
    return-void
.end method

.method public ReadBag()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    .line 2580
    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x15e

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 2581
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagList:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    .line 2584
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2585
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2587
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2588
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2589
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_1

    .line 2593
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v1, :cond_1

    const-string v2, "q/7sj9TF"

    .line 2594
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "q8Dlje7iven2ofDUjuH5j5OY15X9q8L/"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 2597
    :cond_1
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetItemClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    if-eqz v0, :cond_2

    .line 2599
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagList:Ljava/util/List;

    .line 2600
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    :cond_2
    return-object v1
.end method

.method public ReadBagFromUI()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    .line 2135
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBag()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadBuff()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$BuffClass;",
            ">;"
        }
    .end annotation

    .line 2140
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2141
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2143
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2144
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2145
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2149
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v0, :cond_3

    const-string v2, "q/7sj9TF"

    .line 2150
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "q8Dlje7iFh0DIpDr/IHPz9eUg9fZ2g=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_3

    .line 2158
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_3

    const/4 v2, 0x0

    .line 2159
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 2160
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 2162
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "JSk="

    .line 2163
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    const-string v5, "CCgkCygw"

    .line 2164
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->DescID:I

    .line 2165
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v3, :cond_1

    .line 2166
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    iget v6, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->Name:Ljava/lang/String;

    .line 2168
    :cond_1
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2175
    :cond_3
    :goto_1
    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordBuffList:Ljava/util/List;

    return-object v1
.end method

.method public ReadEnemy()Lorg/json/JSONArray;
    .locals 3

    .line 851
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 852
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fn4="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 854
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public ReadLeaderAttackTarget()Lorg/json/JSONObject;
    .locals 3

    .line 1311
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1312
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eH4="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1313
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public ReadMap()Lcom/lineagem/pronew/script/DThreadClass$MapCoor;
    .locals 1

    .line 1214
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadPos()Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

    move-result-object v0

    return-object v0
.end method

.method public ReadMapID()I
    .locals 5

    .line 1186
    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x15e

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_0

    .line 1188
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_2

    .line 1193
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1194
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1195
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1197
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    .line 1198
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    :cond_2
    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 1205
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ISwnAQU="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonIntWithDefault(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v1

    :cond_3
    return v1
.end method

.method public ReadMapNameByLandID(I)Ljava/lang/String;
    .locals 3

    .line 3174
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->大陆数据:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;

    .line 3175
    iget v2, v1, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->LandID:I

    if-ne v2, p1, :cond_0

    .line 3176
    iget-object p1, v1, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->Name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public ReadMission()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$MissionClass;",
            ">;"
        }
    .end annotation

    .line 1420
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1421
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fX8="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1423
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1424
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetMissionClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadONOFFSkill()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$SkillClass;",
            ">;"
        }
    .end annotation

    .line 2365
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2366
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x45

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2368
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2369
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2370
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2372
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    .line 2373
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetSkillClassListFromJsonArray3(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadObject()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;",
            ">;"
        }
    .end annotation

    .line 2233
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2234
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2236
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2238
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2239
    invoke-interface {v2}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2242
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v0, :cond_5

    const-string v1, "q/7sj9TF"

    .line 2243
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "q8Dlje7isfnNoenuj9PUgLuZfGEPqN//idX8jcH1k/b8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_0
    if-eqz v0, :cond_5

    .line 2250
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "qPftj+jdGjgmof30g8jGWg=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v4, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    .line 2251
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_5

    const/4 v3, 0x0

    .line 2252
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    .line 2253
    invoke-virtual {p0, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    const-string v5, "KCg2DA=="

    .line 2255
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_4

    .line 2256
    new-instance v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    invoke-direct {v5, p0}, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v7, "Iiw6DQ=="

    .line 2257
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    .line 2258
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    iput v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    const-string v7, "CSwlHAk7NgIAJwEgBwgdFHt0"

    .line 2259
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->npcid:J

    const-string v7, "LiQ5AQU="

    .line 2260
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->binid:J

    const-string v7, "PCw7EQQGPQw="

    .line 2261
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->palyerid:J

    .line 2263
    iget v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    if-eq v7, v6, :cond_2

    .line 2264
    iget-wide v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->npcid:J

    const-wide/32 v8, 0x11759

    cmp-long v10, v6, v8

    if-nez v10, :cond_1

    const-string v6, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZLIxIzv4Uo="

    .line 2265
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    goto :goto_1

    .line 2266
    :cond_1
    iget-wide v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->npcid:J

    const-wide/32 v8, 0x11763

    cmp-long v10, v6, v8

    if-nez v10, :cond_2

    const-string v6, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZHc7o3+3ko="

    .line 2267
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    :cond_2
    :goto_1
    const-string v6, "KDo4GAQaPQw="

    .line 2271
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->dwopenid:Ljava/lang/String;

    const-string v6, "NA=="

    .line 2272
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->x:I

    const-string v6, "NQ=="

    .line 2273
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->y:I

    const-string v6, "Iy89"

    .line 2274
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->obj:Ljava/lang/String;

    const-string v6, "GyIlBAU6Ow=="

    .line 2275
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->WorldNo:I

    const-string v6, "KyQ7DA8VOQ0="

    .line 2276
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->gildname:Ljava/lang/String;

    .line 2277
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v4, :cond_3

    .line 2278
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->ServerNameData:Lorg/json/JSONObject;

    iget v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->WorldNo:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->ServerName:Ljava/lang/String;

    .line 2280
    :cond_3
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_5
    :goto_2
    return-object v2
.end method

.method public ReadObject_old()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;",
            ">;"
        }
    .end annotation

    .line 2293
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2294
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2296
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2297
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2298
    invoke-interface {v2}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2301
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v0, :cond_2

    const-string v1, "q/7sj9TF"

    .line 2302
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "q8Dlje7isfnNoenuj9PUgLuZfGEPqN//idX8jcH1k/b8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_2

    .line 2310
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_2

    const/4 v3, 0x0

    .line 2311
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 2312
    invoke-virtual {p0, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 2314
    new-instance v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    invoke-direct {v5, p0}, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v6, "Iiw6DQ=="

    .line 2315
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    .line 2316
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    const-string v6, "LiQ5AQU="

    .line 2317
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->binid:J

    const-string v6, "KDo4GAQaPQw="

    .line 2319
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->dwopenid:Ljava/lang/String;

    const-string v6, "NA=="

    .line 2320
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->x:I

    const-string v6, "NQ=="

    .line 2321
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->y:I

    const-string v6, "Iy89"

    .line 2322
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->obj:Ljava/lang/String;

    .line 2324
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v2
.end method

.method public ReadOtherPlayerGuild()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;",
            ">;"
        }
    .end annotation

    .line 2518
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2519
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fnk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "LiQ5"

    .line 2520
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2523
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2524
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2525
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2528
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_3

    .line 2537
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_3

    const/4 v2, 0x0

    .line 2538
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 2539
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 2541
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "Pzc5CQwR"

    .line 2542
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->szname:Ljava/lang/String;

    const-string v5, "KyQ7DA8VOQ0="

    .line 2543
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->gildname:Ljava/lang/String;

    const-string v5, "PyglHgQGPQw="

    .line 2544
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->serverid:I

    .line 2545
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v3, :cond_1

    .line 2546
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->ServerNameData:Lorg/json/JSONObject;

    iget v6, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->serverid:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->ServerName:Ljava/lang/String;

    .line 2549
    :cond_1
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v1
.end method

.method public ReadPlayerInfo()Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;
    .locals 5

    .line 1793
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfoTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1e

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    if-eqz v0, :cond_0

    return-object v0

    .line 1797
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1798
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1800
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1802
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HCE2EQQGHQYDK0dRVg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1804
    invoke-direct {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParsePlayerInfoFromJson(Lorg/json/JSONObject;)Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 1806
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfoTime:J

    .line 1808
    :cond_1
    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    return-object v1
.end method

.method public ReadPos()Lcom/lineagem/pronew/script/DThreadClass$MapCoor;
    .locals 7

    .line 1910
    new-instance v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;-><init>(Lcom/lineagem/pronew/script/DThreadClass;ILjava/lang/String;II)V

    .line 1914
    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x15e

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_0

    .line 1916
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_2

    .line 1921
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1922
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1923
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1925
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    .line 1926
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    :cond_2
    if-eqz v0, :cond_3

    const-string v1, "ISwnAQU="

    .line 1935
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->mapid:I

    .line 1936
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "CCgkCygw"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    .line 1937
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "GCglGggAOxocDTE="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->TerritoryID:I

    .line 1939
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "LzglEA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    .line 1940
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "LzglEQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    iput v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    .line 1941
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetMapName(Lcom/lineagem/pronew/script/DThreadClass$MapCoor;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->MapName:Ljava/lang/String;

    .line 1943
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HigkHQ0ABAcWZEhD"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v6}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1944
    iget v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordPosX:I

    .line 1945
    iget v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordPosY:I

    .line 1947
    iput-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastMap:Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

    :cond_3
    return-object v6
.end method

.method public ReadShopInfo()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    .line 2474
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2475
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x14

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2477
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2478
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2479
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2481
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_2

    .line 2494
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    const/4 v2, 0x0

    .line 2495
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2496
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 2498
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "JSk="

    .line 2499
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    .line 2501
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v1
.end method

.method public ReadSkillFromUI()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$SkillClass;",
            ">;"
        }
    .end annotation

    const-string v0, "CygjOwodOAQhJQEC"

    .line 2630
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "HyY+BA0wNRwE"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pMPgje7isuLlrPbejuH5j5OY"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetGameDataListFromUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2633
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2634
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2636
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetSkillClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadStorage()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    .line 2560
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2561
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2c

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2563
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2564
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2565
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2569
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v1, :cond_0

    const-string v2, "q/7sj9TF"

    .line 2570
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "q8Dlje7isejsoc/IjuH5j5OY15X9q8L/"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 2574
    :cond_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetStorageClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadStorageItem()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    const-string v0, "CygjOxUbJgkCITwXDgQqBkZR"

    .line 2606
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Hzk4GgATMSERIRgnCh0P"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pMPgje7isejsoc/Iguj9greH17nbpfbA"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetGameDataList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2609
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2610
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2613
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetItemClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadStorageItemFromUI()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    const-string v0, "CygjOxUbJgkCITwXDgQqBkZR"

    .line 2618
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Hzk4GgATMSERIRgnCh0P"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pMPgje7isejsoc/Iguj9greH17nbpfbA"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetGameDataListFromUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2621
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2622
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2625
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetItemClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadTargetInfo()Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;
    .locals 6

    .line 1729
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1730
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 1732
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ODQnDQ=="

    .line 1733
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x42

    invoke-virtual {p0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1735
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1743
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFXFFQFk8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetHP:I

    .line 1744
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFX9RSlk8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetMaxHP:I

    .line 1745
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "KxIkEiIBJjsAKBAAHyQBCUFEV0M="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetName:Ljava/lang/String;

    .line 1746
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "KxIzHyIBJjsAKBAAHyQBCUFEV0MAIiQbCQQ="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->DeductHP:I

    .line 1747
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFVtURkg8KA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetType:I

    .line 1748
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFVtU"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->Targetid:J

    .line 1750
    iget-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->Targetid:J

    iget-wide v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonsterid:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 1751
    iget-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->CurSelectMonstercalssid:J

    goto :goto_0

    .line 1754
    :cond_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadPlayerInfo()Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    .line 1755
    iget-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->Targetid:J

    iget-wide v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonsterid:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    .line 1756
    iget-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->CurSelectMonstercalssid:J

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x0

    .line 1758
    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->CurSelectMonstercalssid:J

    .line 1763
    :goto_0
    iget-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    const-wide/32 v3, 0x11759

    cmp-long v5, v1, v3

    if-nez v5, :cond_2

    const-string v1, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZLIxIzv4Uo="

    .line 1764
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetName:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-wide/32 v3, 0x11763

    cmp-long v5, v1, v3

    if-nez v5, :cond_3

    const-string v1, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZHc7o3+3ko="

    .line 1766
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetName:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-wide/16 v3, 0x3cb

    cmp-long v5, v1, v3

    :goto_1
    return-object v0

    .line 1783
    :cond_4
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    return-object v0
.end method

.method public ReadTeamAttackList()Lorg/json/JSONArray;
    .locals 3

    .line 1305
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1306
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eH8="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1307
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public ReadTeamList()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$TeamClass;",
            ">;"
        }
    .end annotation

    .line 2181
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2182
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fno="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2184
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2185
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2186
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    if-eqz v0, :cond_2

    .line 2199
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    const/4 v2, 0x0

    .line 2200
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2201
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 2203
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "Iiw6DQ=="

    .line 2204
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->Name:Ljava/lang/String;

    const-string v5, "Iy89"

    .line 2205
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->obj:Ljava/lang/String;

    const-string v5, "NA=="

    .line 2206
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->x:I

    const-string v5, "NQ=="

    .line 2207
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->y:I

    const-string v5, "ICg2DAQG"

    .line 2208
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->leader:I

    const-string v5, "CCgkCygw"

    .line 2209
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->DescID:I

    const-string v5, "ISwnAQU="

    .line 2210
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->mapid:I

    const-string v5, "LzglABE="

    .line 2211
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    iput-wide v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->curhp:J

    const-string v5, "ISwvABE="

    .line 2212
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    iput-wide v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->maxhp:J

    const-string v5, "Hig0HiAAICcVLRE="

    .line 2216
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->RecvAttOpid:J

    const-string v5, "LjgxDg=="

    .line 2219
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2220
    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetTeamBuffClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->buff:Ljava/util/List;

    .line 2222
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_2
    :goto_1
    return-object v1
.end method

.method public ReleaseUI()V
    .locals 1

    const/4 v0, 0x0

    .line 1024
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    return-void
.end method

.method public Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 3548
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public SaveDepositItem(Ljava/lang/String;I)V
    .locals 3

    .line 1359
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1360
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Q="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1361
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1362
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "ISIzDQ=="

    .line 1363
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1364
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 p1, 0x0

    .line 1365
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    return-void
.end method

.method public SendAndRecv(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "YWAyBgVZeQ=="

    .line 346
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 352
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    invoke-virtual {v1, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 355
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v1, -0x1

    if-le p2, v1, :cond_0

    const/4 p2, 0x0

    .line 356
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public SendAndRecv(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 386
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public SendAndRecvSpecial(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "YWAyBgVZeQ=="

    .line 366
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 372
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    invoke-virtual {v1, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 375
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v1, -0x1

    if-le p2, v1, :cond_0

    const/4 p2, 0x0

    .line 376
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public SendAndRecvinArr(I[B)Ljava/lang/String;
    .locals 2

    const-string v0, "YWAyBgVZeQ=="

    .line 394
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 396
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    invoke-virtual {v1, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->SendAndRecvinByte(I[B)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 399
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v1, -0x1

    if-le p2, v1, :cond_0

    const/4 p2, 0x0

    .line 400
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public SendAndRecvinArr([B)Ljava/lang/String;
    .locals 1

    .line 408
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvinArr(I[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public SendRequest(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 571
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 574
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 551
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 555
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 1

    .line 561
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 562
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 565
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public SendRequestStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_9

    .line 438
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v3

    .line 443
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ACg5VUE="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "YAckBw9JdA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 444
    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    invoke-virtual {v5, v1, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->MakeCodeinArr(Ljava/lang/String;[I)[B

    move-result-object v5

    .line 446
    iget v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {v0, v6, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvinArr(I[B)Ljava/lang/String;

    move-result-object v5

    .line 447
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HigkHQ0AaUg="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 452
    iget-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsWritePermission:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    const-string v7, "Yw=="

    const-string v8, "Yz4zCwAGMEc1LRYXHhsLFB0="

    const/4 v9, 0x1

    if-nez v6, :cond_0

    .line 453
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->AppName:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v10, "e3pg"

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v6, v10}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsWritePermission:Ljava/lang/Boolean;

    .line 456
    :cond_0
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v10, "KCl6JSxZLREcPQ=="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-direct {v6, v10, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v10, Ljava/util/Date;

    invoke-direct {v10}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    .line 457
    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string v11, "BAVtBQxOJxs="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v11, Ljava/util/Date;

    invoke-direct {v11}, Ljava/util/Date;-><init>()V

    invoke-virtual {v10, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    if-eqz v5, :cond_2

    .line 460
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v11, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_1

    .line 461
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v11, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v11

    goto :goto_0

    .line 463
    :cond_1
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v11, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v11

    goto :goto_0

    :cond_2
    move-object v11, v5

    :goto_0
    const/4 v12, 0x0

    if-eqz v5, :cond_3

    .line 468
    iget-object v13, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v13, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 470
    iget-object v14, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v15, "ODQnDQ=="

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v13, v15}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v13

    const/16 v14, 0x20

    if-ne v13, v14, :cond_3

    const/4 v12, 0x1

    .line 475
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v13

    sub-long/2addr v13, v3

    const-wide/16 v15, 0x64

    const-string v2, ""

    cmp-long v17, v13, v15

    if-gez v17, :cond_4

    if-nez v12, :cond_5

    .line 478
    iget-object v3, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    goto/16 :goto_1

    .line 487
    :cond_4
    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v12, :cond_5

    .line 489
    iget-boolean v12, v12, Lcom/lineagem/pronew/service/FloatingViewService;->儲存腳本Log开关:Z

    if-eqz v12, :cond_5

    .line 490
    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->AppName:Ljava/lang/String;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "ACQ5DQATMSU1NhovBA5GK11eVRg="

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "YjkvHA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Fw=="

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "EWU="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v13

    sub-long/2addr v13, v3

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "IT5+"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "bB8yCxdO"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x32

    invoke-virtual {v0, v11, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v0, v3, v4, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v7, v6, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->AppendFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    if-eqz v5, :cond_8

    .line 500
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    :cond_6
    const-string v2, "bj4+Dw8VOEo="

    .line 504
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v9, v5, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_7

    const-string v2, "bjkuGARW"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v9, v5, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_7

    .line 505
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Hyg5DDMRJR0ANwFeSw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "HigjVQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    const/4 v1, 0x0

    return-object v1

    :cond_7
    return-object v5

    :cond_8
    :goto_2
    const/4 v1, 0x0

    return-object v1

    :cond_9
    const/4 v1, 0x0

    return-object v1
.end method

.method public SendTestRequestStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 526
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    invoke-virtual {v1, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->MakeCodeinArr(Ljava/lang/String;[I)[B

    move-result-object v1

    .line 528
    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v2, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvinArr(I[B)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, ""

    .line 530
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "bj4+Dw8VOEo="

    .line 534
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    const-string v0, "bjkuGARW"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hyg5DDMRJR0ANwFeSw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "HigjVQ=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    :cond_1
    return-object v1

    :cond_2
    :goto_0
    return-object v0
.end method

.method public SetAutoEncounter(Ljava/lang/String;)V
    .locals 3

    .line 1272
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1273
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3U="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1274
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1276
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public SetAutoRecoverHp(IIIIIII)V
    .locals 3

    .line 1218
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1219
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fng="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1220
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE6IQUk"

    .line 1221
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE9ECk="

    .line 1222
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE6IQUn"

    .line 1223
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE9ECo="

    .line 1224
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE6IQUm"

    .line 1225
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE9ECs="

    .line 1226
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1229
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public SetEncryptKey(Ljava/lang/String;)V
    .locals 3

    const-string v0, "YA=="

    .line 254
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 255
    array-length v0, p1

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    .line 257
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x0

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 258
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x1

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 259
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x2

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 260
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x3

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 261
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x4

    aget-object p1, p1, v1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result p1

    aput p1, v0, v1

    :cond_0
    return-void
.end method

.method public SetFishSkipDelay(I)V
    .locals 3

    .line 2463
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2464
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x46

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 2465
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2468
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public SetFixFight(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 1464
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1465
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3o="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1466
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "KCQk"

    .line 1467
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1468
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public SetHuntOptions(III)Lorg/json/JSONObject;
    .locals 1

    const/4 v0, -0x1

    .line 2406
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetHuntOptions(IIII)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public SetHuntOptions(IIII)Lorg/json/JSONObject;
    .locals 8

    .line 2415
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2416
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "e3s="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "ISw5BgQG"

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    if-ne p1, v2, :cond_1

    .line 2418
    :cond_0
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_1
    const-string v3, "LSowGgQHJwETIQ=="

    if-eqz p2, :cond_2

    if-ne p2, v2, :cond_3

    .line 2421
    :cond_2
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v0, v4, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_3
    const-string v4, "PTgyGxU="

    if-eqz p3, :cond_4

    if-ne p3, v2, :cond_5

    .line 2424
    :cond_4
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v0, v5, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_5
    const-string v5, "PywxDQMBMg4="

    if-eqz p4, :cond_6

    if-ne p4, v2, :cond_7

    .line 2427
    :cond_6
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v0, v6, p4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2429
    :cond_7
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CheckHuntOptionsResult(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v6, 0x0

    if-nez v0, :cond_8

    return-object v6

    :cond_8
    if-eqz p1, :cond_9

    if-ne p1, v2, :cond_a

    .line 2433
    :cond_9
    iget-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    if-eq v1, p1, :cond_a

    return-object v6

    :cond_a
    if-eqz p2, :cond_b

    if-ne p2, v2, :cond_c

    .line 2436
    :cond_b
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    if-eq p1, p2, :cond_c

    return-object v6

    :cond_c
    if-eqz p3, :cond_d

    if-ne p3, v2, :cond_e

    .line 2439
    :cond_d
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    if-eq p1, p3, :cond_e

    goto :goto_0

    :cond_e
    if-eqz p4, :cond_f

    if-ne p4, v2, :cond_10

    .line 2442
    :cond_f
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    if-eq p1, p4, :cond_10

    goto :goto_0

    :cond_10
    return-object v0

    :cond_11
    :goto_0
    return-object v6
.end method

.method public SetNoPickItem(I)V
    .locals 3

    .line 1609
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1612
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1613
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eXs="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 1616
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1618
    :cond_0
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1621
    :goto_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public SetONOFFSkill(II)V
    .locals 3

    .line 2380
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2381
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x44

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 2382
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "Pzo+HAIc"

    .line 2383
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2386
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public SetPort(I)V
    .locals 2

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HygjOA4GIFI="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 237
    iput p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    return-void
.end method

.method public SetServerLocalTime(J)V
    .locals 0

    .line 3538
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServerRecordTime:J

    .line 3539
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaLocalRecordTime:J

    return-void
.end method

.method public SetWawaTeamate(I[Ljava/lang/String;)V
    .locals 5

    .line 1480
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1481
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eHw="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1482
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1484
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    if-eqz p2, :cond_1

    const/4 v1, 0x0

    .line 1487
    :goto_0
    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    if-gt v1, v2, :cond_0

    .line 1488
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "Iiw6DQ=="

    .line 1489
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aget-object v4, p2, v1

    invoke-virtual {p0, v2, v3, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1490
    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const-string p2, "CiI7BA4DFRwRJRYIOwUPHldCflg/OQ=="

    .line 1492
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1497
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1498
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-string p1, "Cm0EDRUjNR8EEBACBggaAg=="

    .line 1499
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    return-void
.end method

.method public SetcounterFirstNoPick(Ljava/lang/String;I)V
    .locals 3

    .line 1263
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1264
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eXg="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1265
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1266
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1267
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 3543
    invoke-static {p1, p2}, Lorg/apache/commons/lang3/StringUtils;->splitByWholeSeparatorPreserveAllTokens(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public StrToHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    if-ne p1, v0, :cond_1

    return-object v0

    .line 3736
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 3739
    invoke-direct {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 3740
    invoke-direct {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->bytesToHexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public TeamServerCreateDataStr(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "GT0zCRURFQsGABQXCg=="

    .line 3303
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 3307
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "CygjKQIXEAkRJQ=="

    .line 3309
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3311
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    .line 3312
    invoke-virtual {p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->CStr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3318
    invoke-static {p8, p9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3319
    invoke-static {p10, p11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3321
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public TeamServerUpdateData(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5

    .line 3330
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3335
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xf

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 3336
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3337
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3339
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    const-string v0, ""

    .line 3342
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3345
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const/4 v1, 0x1

    const-string v2, "YWAyBgVZeQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, p1, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_2

    .line 3346
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Len(Ljava/lang/String;)I

    move-result v1

    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Len(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 3348
    :cond_2
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public TeleportToMap2(I)V
    .locals 3

    .line 1296
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1297
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fXw="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1298
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1299
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 v0, 0x0

    .line 1300
    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    return-void
.end method

.method public TickCount()J
    .locals 2

    .line 1901
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public Time()J
    .locals 4

    .line 293
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public TracePrint(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public TracePrintLarge(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public TryPutJSONObjectArray(Lorg/json/JSONObject;Ljava/lang/String;[Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    .line 3651
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 0

    .line 3601
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;
    .locals 0

    .line 3593
    :try_start_0
    invoke-virtual {p1, p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 0

    .line 3610
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 0

    .line 3634
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 0

    .line 3626
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;
    .locals 0

    .line 3642
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 3619
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public UBOUND([I)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 3575
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public UBOUND([Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 3559
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public UBOUND([Z)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 3567
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public UIButtonClick(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 790
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 791
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x21

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 792
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 794
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UICheckBoxClick(Ljava/lang/String;I)Lorg/json/JSONArray;
    .locals 3

    .line 802
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 803
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5d

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 804
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Pyg7DQIAMQw="

    .line 805
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 807
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UIMainButtonClick(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 826
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 827
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x21

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "ISw+Bg=="

    .line 828
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 829
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 831
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UIMainButtonRelease(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 838
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 839
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x14c

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "ISw+Bg=="

    .line 840
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 841
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 843
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UIStrButtonClick(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 2

    .line 815
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "ODQnDQ=="

    .line 816
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x14d

    invoke-virtual {p0, p2, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "Iiw6DQ=="

    .line 817
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 819
    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UseItem(I)V
    .locals 3

    .line 1243
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1244
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSMyDBk="

    .line 1245
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1247
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-wide/16 v0, 0x0

    .line 1248
    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadBagTime:J

    .line 1249
    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    return-void
.end method

.method public UseSkill(I)V
    .locals 3

    .line 1280
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1281
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1282
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1284
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public UseTargetSkill(ILjava/lang/String;)V
    .locals 3

    .line 1288
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1289
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1290
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "Iy89"

    .line 1291
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1292
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public WawaCreateDataStr(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;IIIIIIIILjava/lang/String;ILjava/lang/String;ILjava/lang/String;IIILjava/lang/String;J)Ljava/lang/String;
    .locals 4

    move-object v0, p0

    .line 3964
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v2, p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v2, p4

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v2, p6

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3965
    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3966
    invoke-static/range {p12 .. p12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p13 .. p13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p14 .. p14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p15

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3967
    invoke-static/range {p16 .. p16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p23

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p17

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3968
    invoke-static/range {p18 .. p18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p19

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p21

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p22

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3969
    invoke-static/range {p24 .. p25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3970
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public WawaGetAccData(ILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 3425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HigmHQQHICkGJzECHwg="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3426
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {p2, p1, p3}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3428
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0xf

    cmp-long v2, p2, v0

    if-lez v2, :cond_0

    .line 3429
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3430
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3433
    :cond_0
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {p2, p3, v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    .line 3435
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p2, p1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const-string p2, ""

    .line 3436
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    const-string p3, "YWAyBgVZeQ=="

    .line 3440
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_2

    const/4 p2, 0x0

    .line 3441
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v0

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p3

    sub-int/2addr v0, p3

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3443
    :cond_2
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HigmHQQHICkGJzECHwhU"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 3444
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {p2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public WawaGetSettingData(ILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 11

    .line 3364
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CygjJAQVMA0XFxAXPwADAg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3365
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object v0

    .line 3367
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xf

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 3368
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3369
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3372
    :cond_0
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {v1, v2, v5, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v5, "YWAyBgVZeQ=="

    const-string v6, ""

    if-eqz v0, :cond_3

    .line 3374
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    :cond_1
    const-string v7, "CygjOwQAIAELIyEKBgwoBltcHxwpIzNFTA=="

    .line 3376
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    .line 3379
    :cond_2
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v2, v0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_3

    .line 3380
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v7

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual {v0, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    :goto_0
    move-object v0, v6

    .line 3385
    :goto_1
    iget-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastSetTimeStr:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_5

    .line 3386
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastSetTimeStr:Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-object v8

    .line 3389
    :cond_4
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastLeaderSetting:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 3393
    :cond_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "CygjJAQVMA0XFxAXHwAAAA=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NextLineMarker:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3396
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iget-wide v9, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr p2, v9

    cmp-long v7, p2, v3

    if-lez v7, :cond_6

    .line 3397
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3398
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3401
    :cond_6
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {p2, p1, p3}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3404
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {p2, p3, v3, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 3407
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_2

    .line 3410
    :cond_7
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v2, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_8

    .line 3411
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p2

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3414
    :cond_8
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastSetTimeStr:Ljava/lang/String;

    .line 3415
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastLeaderSetting:Ljava/lang/String;

    .line 3416
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "GywgCSYRIDsAMAEKBQ4qBkZRCA=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 3417
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {p2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_9
    :goto_2
    return-object v8
.end method

.method public WawaUpLoadAndGetTeamData(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 3452
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3453
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3455
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xf

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 3456
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3457
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3460
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    .line 3462
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const-string v0, ""

    .line 3463
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    const-string v1, "YWAyBgVZeQ=="

    .line 3467
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, p1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    .line 3468
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3470
    :cond_2
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GywgCTQEGAcEIDQNDy4LE2ZVU1wILCMJWw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    return-object p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public WawaUpLoadSettingData(Ljava/lang/String;)Z
    .locals 5

    .line 3481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TimeStampMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetRelatedServerTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3482
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GCg2BTIRJh4ANjwzVg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 3485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GCg2BTEbJhxY"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 3487
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xf

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 3488
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3489
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3492
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv3(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    .line 3494
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GywgCTQEGAcEICYGHx0HCVV0U0UtcA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const-string v1, ""

    .line 3495
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "GT0zCRURBx0GJxAQGERDAlxUHxw="

    .line 3497
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public findUIByChildrenByName(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x5

    .line 1033
    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cDk2D18="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, ""

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_0

    .line 1035
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    const/4 v3, 0x0

    :goto_0
    const/4 v8, 0x7

    .line 1038
    invoke-virtual {v0, v1, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "cCIlDAQGag=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1040
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v1, v8, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v8

    move-object/from16 v9, p2

    const/4 v10, 0x1

    goto :goto_1

    :cond_1
    move-object/from16 v9, p2

    const/4 v8, -0x1

    const/4 v10, 0x0

    .line 1043
    :goto_1
    invoke-virtual {v0, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIChild(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const/4 v11, 0x0

    if-eqz v9, :cond_7

    move-object v12, v11

    const/4 v11, 0x0

    .line 1046
    :goto_2
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v6, v13, :cond_6

    .line 1047
    iget-object v13, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v13, v9, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v13

    if-ne v10, v7, :cond_2

    add-int/lit8 v11, v11, 0x1

    if-ne v11, v8, :cond_5

    goto :goto_3

    :cond_2
    const-string v14, "OCww"

    if-ne v3, v7, :cond_3

    .line 1055
    iget-object v15, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v15, v13, v14}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v14

    if-ne v14, v2, :cond_5

    goto :goto_3

    .line 1060
    :cond_3
    iget-object v15, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v16, "Iiw6DQ=="

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v13, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 1062
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    iget-object v7, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v13, v12}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    if-ne v7, v5, :cond_4

    move-object v12, v13

    goto :goto_4

    :cond_4
    :goto_3
    move-object v11, v13

    goto :goto_5

    :cond_5
    :goto_4
    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x1

    goto :goto_2

    :cond_6
    move-object v11, v12

    :cond_7
    :goto_5
    return-object v11
.end method

.method public findUIBySceneType(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    .line 863
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 864
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastUIParent:Lorg/json/JSONArray;

    goto :goto_0

    .line 866
    :cond_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIParent()Lorg/json/JSONArray;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    .line 872
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 873
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    .line 874
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "Iiw6DQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v1, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-object v1
.end method

.method public hexToByteArray(Ljava/lang/String;)[B
    .locals 5

    .line 3762
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3764
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    .line 3768
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    .line 3769
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 266
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "F2YK"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 267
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

    .line 268
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 270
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

.method public round(DI)D
    .locals 1

    .line 3296
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x4

    .line 3297
    invoke-virtual {v0, p3, p1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    .line 3298
    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method
