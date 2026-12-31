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

    const-string v0, "AAAHOi4="

    .line 420
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->AppName:Ljava/lang/String;

    .line 421
    iput-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsWritePermission:Ljava/lang/Boolean;

    .line 425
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

.method private bytesToHexString([B)Ljava/lang/String;
    .locals 6

    .line 3598
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    .line 3599
    array-length v1, p1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3602
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    .line 3603
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    .line 3604
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 3605
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    .line 3606
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3608
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3610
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

    .line 3794
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 3796
    array-length v2, p0

    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 3798
    array-length v2, p0

    invoke-virtual {v1, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 3801
    :cond_0
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 3802
    :goto_0
    array-length v1, p0

    if-ge v3, v1, :cond_1

    .line 3804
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

    .line 3807
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3808
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMd5OfFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    .line 3764
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 p0, 0x400

    new-array p0, p0, [B

    const-string v2, "AQli"

    .line 3766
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

    .line 3770
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 3773
    invoke-virtual {v2, p0, v3, v4}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 3776
    :cond_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 3778
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 3779
    :goto_1
    array-length v1, p0

    if-ge v3, v1, :cond_2

    .line 3781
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

    .line 3784
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3785
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static md5(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "AQli"

    .line 3564
    :try_start_0
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 3565
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 3566
    new-instance v1, Ljava/math/BigInteger;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 p0, 0x10

    .line 3567
    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p0

    .line 3569
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x20

    if-ge v1, v2, :cond_0

    .line 3570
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

    .line 3574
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

    .line 660
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 661
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 664
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 665
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    const/4 v3, 0x0

    .line 668
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const-string v5, "Iiw6DQ=="

    if-ge v3, v4, :cond_4

    .line 669
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 670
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

    .line 674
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

    .line 681
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 682
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 683
    invoke-virtual {p0, v0, v3, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 692
    :cond_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "ODQnDQ=="

    .line 693
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x39

    invoke-virtual {p0, v2, v3, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "ICQkHA=="

    .line 694
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 697
    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 703
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p1, v2, :cond_6

    .line 704
    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 706
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 707
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 713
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

    .line 1333
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1334
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "e3g="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1335
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1336
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public BuyListItem(Lorg/json/JSONArray;I)V
    .locals 3

    .line 1686
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1687
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eX0="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1688
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    if-lez p2, :cond_0

    const-string p2, "HyU4GCMBLS8KKxEQJwAdEw=="

    .line 1691
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1697
    :cond_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public CClickUI(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1144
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

    .line 1146
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "DyE+CwohHQ=="

    .line 1148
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

    .line 1836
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

    .line 244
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

    .line 1962
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 1963
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1964
    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 1965
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1966
    :cond_1
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_2

    .line 1967
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1968
    :cond_2
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    .line 1969
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1970
    :cond_3
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 1971
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_4
    const-string p1, ""

    return-object p1
.end method

.method public ChangeGameDefaultHPItem(II)V
    .locals 3

    .line 1219
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1220
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eXU="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1221
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "BQk="

    .line 1222
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1224
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 601
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 602
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "e3pg"

    .line 605
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p2, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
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

    .line 610
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public CheckIsMapOpen(Ljava/lang/String;)Z
    .locals 3

    .line 3062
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

    .line 3064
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

    .line 3070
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

    .line 1304
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1305
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x24

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Iiw6DQ=="

    .line 1306
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1307
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public CheckYesPickCount([Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/4 v1, 0x0

    .line 1573
    :goto_0
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    if-gt v0, v2, :cond_1

    .line 1574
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

    .line 423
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

    .line 2382
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2383
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fnk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "LiQ5"

    .line 2384
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2385
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public CloseUILog()V
    .locals 3

    .line 631
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 632
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 633
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 634
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public CloudCheckBackUpMD5Data(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 3720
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

    .line 3721
    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {p3, v0, v1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p2

    const-string p3, ""

    if-eqz p2, :cond_2

    .line 3724
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x1

    .line 3727
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p3, p2, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-lez p3, :cond_1

    .line 3728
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

    .line 3515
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

    .line 3517
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_3

    .line 3520
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 3523
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    .line 3524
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

    .line 3526
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-object v0

    :cond_2
    const-string p1, "Dz8yCRURFgkGLyATOAwaE1teVQw="

    .line 3529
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

    .line 3857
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

    .line 3858
    iget-object v4, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v7, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v4, v6, v7, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    if-eqz v3, :cond_b

    .line 3864
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_7

    .line 3867
    :cond_0
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v0, v7, v3, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_1

    .line 3868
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

    .line 3871
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v3, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 3872
    array-length v6, v3

    const/4 v8, 0x0

    if-le v6, v7, :cond_2

    .line 3873
    aget-object v6, v3, v8

    .line 3874
    aget-object v3, v3, v7

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v3

    goto :goto_0

    :cond_2
    move-object v6, v4

    const/4 v3, 0x0

    .line 3878
    :goto_0
    iput v3, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    .line 3879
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

    .line 3884
    iput v9, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NowProgressCount:I

    .line 3886
    iget v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    if-lez v11, :cond_3

    .line 3887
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

    .line 3891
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

    .line 3892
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

    .line 3893
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v13, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v11, v12, v13, v8}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 3896
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    goto :goto_3

    .line 3899
    :cond_4
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v0, v12, v8, v11}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v11

    if-lez v11, :cond_5

    .line 3900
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

    .line 3902
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    const-string v8, "CygjOwwVOAQnJRYIPhkoBltcEmMpOSURQQ=="

    .line 3904
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    goto :goto_4

    .line 3907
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

    .line 3908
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

    .line 3916
    :cond_9
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 3917
    invoke-virtual {v0, v10}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->hexToByteArray(Ljava/lang/String;)[B

    move-result-object v1

    .line 3919
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "GRkRRVk="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    .line 3921
    :catch_0
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    .line 3925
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

    .line 3927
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

    .line 3740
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

    .line 3741
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fX9k"

    .line 3743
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

    .line 3744
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 3747
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    .line 3748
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

    .line 3750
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

    .line 3832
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

    .line 3833
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v0, v1, v2, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p2

    const-string v0, "F2YKKw0bIQwiIQ=="

    .line 3835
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

    .line 3836
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 3839
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, p2, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1

    .line 3840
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

    .line 3842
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

    .line 3635
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->StrToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 3639
    :goto_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xdac

    if-ge v5, v7, :cond_0

    .line 3640
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    add-int/lit16 v6, v5, 0xdac

    move/from16 v18, v6

    move v6, v5

    move/from16 v5, v18

    goto :goto_0

    .line 3647
    :cond_0
    iput v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    .line 3650
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    const-string v5, ""

    move-object v9, v5

    const/4 v7, 0x0

    .line 3652
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    const-string v11, "HywhDTIBNwsANwY="

    if-ge v7, v10, :cond_7

    .line 3653
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v7

    if-le v10, v8, :cond_1

    add-int/lit16 v10, v7, 0xdac

    .line 3655
    invoke-virtual {v3, v7, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    .line 3658
    :cond_1
    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 3662
    :goto_2
    iput v7, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->NowProgressCount:I

    const/4 v12, 0x0

    :goto_3
    const/16 v13, 0xa

    if-ge v12, v13, :cond_6

    .line 3668
    iget-object v9, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v9, :cond_2

    .line 3669
    iget v14, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->MaxProgressCount:I

    if-lez v14, :cond_2

    .line 3670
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

    .line 3674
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

    .line 3675
    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v9, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v14, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v5, v9, v14, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, v16

    if-eqz v4, :cond_5

    .line 3678
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_5

    .line 3681
    :cond_3
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v14, 0x1

    invoke-virtual {v0, v14, v4, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_5

    .line 3682
    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v9

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v8

    sub-int/2addr v9, v8

    invoke-virtual {v0, v4, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 3684
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    if-ne v12, v13, :cond_5

    const-string v1, "Diw0AzQEMgkMKA=="

    .line 3686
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

    .line 3700
    :cond_7
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 3701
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

    .line 3702
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_7

    :cond_8
    const-string v1, "CCQxDgQGMQYRCTFW"

    .line 3704
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_9
    :goto_7
    return-object v9
.end method

.method public CloudSaveBackUpSettingData_old(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 3538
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

    .line 3539
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->BackUpServerPort:I

    invoke-virtual {v1, v2, v3, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_4

    .line 3542
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    .line 3545
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1

    .line 3546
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

    .line 3549
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 3550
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

    .line 3553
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

    .line 615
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

    .line 616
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

    .line 619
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

    .line 621
    aget-object v3, v2, v4

    .line 622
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

    .line 1236
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1237
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fXs="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSMyDBk="

    .line 1238
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1239
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1241
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public DepositItem2(Ljava/lang/String;J)V
    .locals 3

    .line 1349
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1350
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Q="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1351
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1352
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1353
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public DepositItem3(Ljava/lang/String;J)V
    .locals 3

    .line 1357
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1358
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Rm"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1359
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1360
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1361
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public DirectClickUI(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1155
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

    .line 1157
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CCQlDQIAASEmKBwAAA=="

    .line 1159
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

    .line 586
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 587
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x59

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 588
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

    .line 413
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 414
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 415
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

    .line 944
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CheckUIRun(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public FindWawaServer(Ljava/lang/String;)Z
    .locals 5

    .line 3362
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

    .line 3363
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

    .line 3364
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object v0

    .line 3367
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    .line 3368
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    const/16 v2, 0x78ad

    invoke-virtual {v1, p1, v2, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object v0

    .line 3370
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    const/4 v1, 0x0

    const-string v3, "CiQ5DDURNQU2IQcVDhtOAVNZXlQo"

    if-eqz v0, :cond_2

    const-string v4, ""

    .line 3371
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    const-string v4, "GywgCTIRJh4ANj0GGQxDSldeVhxh"

    .line 3375
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3376
    iput v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    .line 3377
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    .line 3378
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const-string v0, "CiQ5DDURNQU2IQcVDhtONEdTUVQ/Pg=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 3379
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const-string v0, "GCg2BTIRJh4ANj0GGQw="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    .line 3383
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    return v1

    .line 3373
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

    .line 1374
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1375
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fnU="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v2, "Pzo+HAIc"

    .line 1376
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1377
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-string v0, "fA=="

    .line 1378
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1379
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 1380
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "eH0="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, p1, v1, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1381
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v0, "Iiw6DQ=="

    .line 1382
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {p0, p1, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1383
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    :cond_0
    return-void
.end method

.method public FoundUICheck(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1117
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

    .line 1119
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1120
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CiIiBgUhHSsNIRYI"

    .line 1122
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

    .line 1087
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

    .line 1089
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CiIiBgUhHTwAPAE="

    .line 1091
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

    .line 1098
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

    .line 1100
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "CiIiBgUhHTwAPAEmEw=="

    .line 1102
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

    .line 2809
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2810
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2815
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2816
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2817
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2819
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2820
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->id:I

    const-string v4, "Aiw6DQ=="

    .line 2821
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->Name:Ljava/lang/String;

    const-string v4, "HhkuGAQ="

    .line 2822
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->RType:I

    const-string v4, "BT4WHAo="

    .line 2823
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->IsAtk:I

    const-string v4, "Jygu"

    .line 2824
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->key:I

    const-string v4, "NA=="

    .line 2825
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->x:D

    const-string v4, "NQ=="

    .line 2826
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->y:D

    const-string v4, "Ng=="

    .line 2827
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->z:D

    .line 2828
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetAllUITextLog()V
    .locals 3

    .line 595
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 596
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x63

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 597
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public GetChooseMonsterInfo()Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;
    .locals 4

    .line 1897
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 1899
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ODQnDQ=="

    .line 1900
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x43

    invoke-virtual {p0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1902
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 1905
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    const-string v2, "ACwkHCIcOwcWITgMBRoaAkBkW1wp"

    .line 1908
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterTime:I

    .line 1909
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjNQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfox:I

    .line 1910
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjNA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfoy:I

    .line 1911
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjAicBBQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfoOpid:I

    .line 1912
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCIcOwcWITgMBRoaAkB5XFcjAzYFBA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastChooseMonsterInfoName:Ljava/lang/String;

    const-string v2, "Cyw6DSIcOwcWITgMBRoaAkBkW1wp"

    .line 1914
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->GameChooseMonsterTime:I

    .line 1915
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "Cyw6DSIcOwcWITgMBRoaAkB5XFcjAicBBQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->GameChooseMonsterInfoOpid:I

    .line 1917
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHCcdOBwANiYUAh0NDw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastFilterSwitch:I

    .line 1918
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ACwkHDMRNQsRBQEXCgoFKld2W0M/OQQfCAA3AA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->LastReactAttackMeFirstSwitch:I

    .line 1919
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

    .line 132
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsSeted文字数据:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 134
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InitDescTxtIndex()V

    const/4 v0, 0x1

    .line 135
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsSeted文字数据:Ljava/lang/Boolean;

    .line 154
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

    .line 155
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    array-length v2, v1

    if-ge p1, v2, :cond_1

    .line 158
    aget-object p1, v1, p1

    if-eqz p1, :cond_1

    .line 161
    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;->Description:Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object p1, v0

    .line 167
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

    .line 2017
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 2021
    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {p3, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2023
    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0

    .line 2028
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

    .line 2036
    iget p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, p3, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvSpecial(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 2040
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2042
    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p3
.end method

.method public GetIsAutoCollect()Z
    .locals 3

    .line 3076
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRI1IRwKBxoPBwwNEw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "CygjIRI1IRwKBxoPBwwNEwgB"

    .line 3078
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

    .line 3084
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

    .line 2995
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRI1IRwKBhQXHwUL"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "BT4WHRUbFgkRMBkGUVg="

    .line 2997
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

    .line 3003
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

    .line 3104
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRIyPRsNLRsE"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "JT4RARIcPQYCfkQ="

    .line 3106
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

    .line 3112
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

    .line 3090
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjIRIgPQUACwMGGS8HFFpZXFY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "JT4DAQwRGx4ANjMKGAEHCVUKAw=="

    .line 3092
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

    .line 3098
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

    .line 3119
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "CygjARI9OhsMIBA1AgUCBlVV"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "JT4eBhIdMA0zLRkPCg4LXQ=="

    .line 3121
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "fQ=="

    .line 3122
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "CygjIRIiPQQJJRIG"

    .line 3128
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

    .line 2894
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2895
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_5

    .line 2902
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_5

    const/4 v1, 0x0

    .line 2903
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 2904
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 2906
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2907
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    const-string v4, "KCgkCwgQ"

    .line 2908
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    const-string v4, "KDomAA0C"

    .line 2909
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    const-string v4, "KDokEgc="

    .line 2910
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const-string v4, "Ijg6"

    .line 2912
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    const-string v4, "Iy89"

    .line 2913
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->obj:Ljava/lang/String;

    const-string v4, "PignCQgG"

    .line 2914
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->repair:I

    const-string v4, "KTwiAREdOg0BPA=="

    .line 2915
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->equipinedx:I

    const-string v4, "JSMyDBk="

    .line 2916
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->inedx:I

    const-string v4, "ICI0Aw=="

    .line 2917
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->lock:I

    const-string v4, "BT4UBw4Y"

    .line 2920
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->IsCool:I

    const-string v4, "Dyw5Ig4WARsA"

    .line 2921
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->CanJobUse:I

    const-string v4, "DjgxDigw"

    .line 2922
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffID:I

    const-string v4, "BCwkKhQSMg=="

    .line 2923
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->HasBuff:I

    const-string v2, ""

    .line 2925
    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffName:Ljava/lang/String;

    .line 2926
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_0

    .line 2927
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffID:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->BuffName:Ljava/lang/String;

    .line 2930
    :cond_0
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_3

    .line 2931
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    if-lez v2, :cond_1

    .line 2932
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

    .line 2935
    :cond_1
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    .line 2939
    :goto_1
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 2940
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

    .line 2943
    :cond_2
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->ItemGradeData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->GradeID:I

    .line 2944
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->ItemCatageryData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->CategoryID:I

    .line 2949
    :cond_3
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_5
    return-object v0
.end method

.method public GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonBoolean(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 1

    .line 323
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonBoolean(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J
    .locals 1

    .line 336
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 307
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public GetLastPlayerInfo()Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;
    .locals 1

    .line 1847
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    return-object v0
.end method

.method public GetMapName(Lcom/lineagem/pronew/script/DThreadClass$MapCoor;)Ljava/lang/String;
    .locals 3

    .line 1929
    iget v0, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    const-string v1, "GSM8Hw4BOg=="

    if-nez v0, :cond_2

    .line 1930
    iget p1, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->mapid:I

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadMapNameByLandID(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1932
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 1933
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 1935
    :cond_0
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 1938
    :cond_1
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 1943
    :cond_2
    iget p1, p1, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object p1

    .line 1945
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

    .line 1947
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_3

    .line 1948
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 1950
    :cond_3
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    goto :goto_0

    .line 1954
    :cond_4
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastCurrentMap:Ljava/lang/String;

    .line 1958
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

    .line 2508
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2509
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2514
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2515
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2516
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2518
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2519
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;->id:I

    const-string v4, "Pzk2HBQH"

    .line 2520
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;->status:I

    const-string v4, "ODQnDQ=="

    .line 2521
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;->type:I

    .line 2523
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetPort()I
    .locals 1

    .line 239
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    return v0
.end method

.method public GetRelatedServerTime()J
    .locals 4

    .line 3206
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

    .line 2596
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2597
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2603
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2604
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2605
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2607
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2609
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "ODQnDQ=="

    .line 2610
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v2, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    .line 2611
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v5, :cond_0

    .line 2613
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据:Lorg/json/JSONObject;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    .line 2614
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

    .line 2615
    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->type:I

    .line 2618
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

    .line 2633
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2634
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2640
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2641
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2642
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2644
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2646
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    .line 2648
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v4, :cond_0

    .line 2650
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据3:Lorg/json/JSONObject;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    .line 2651
    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->id:I

    .line 2655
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

    .line 2670
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2671
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2677
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2678
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2679
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2681
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2683
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    .line 2685
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v5, :cond_0

    .line 2687
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据3:Lorg/json/JSONObject;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    .line 2688
    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->id:I

    const-string v4, "Pzo+HAIc"

    .line 2689
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Switch:I

    .line 2693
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

    .line 2844
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2845
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_3

    .line 2849
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_3

    const/4 v1, 0x0

    .line 2850
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 2851
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 2853
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2854
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    const-string v4, "KCgkCwgQ"

    .line 2855
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    const-string v4, "Ijg6"

    .line 2856
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    const-string v4, "Iy89"

    .line 2857
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->obj:Ljava/lang/String;

    const-string v4, "KDomAA0C"

    .line 2858
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    const-string v4, "KDokEgc="

    .line 2859
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    .line 2861
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_1

    .line 2864
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    if-lez v2, :cond_0

    .line 2865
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

    .line 2868
    :cond_0
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetDescTxtByID(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    .line 2872
    :goto_1
    iget v2, v3, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1

    .line 2873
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

    .line 2878
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    return-object v0
.end method

.method public GetStorageItem(Ljava/lang/String;J)V
    .locals 3

    .line 1364
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1365
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Q="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1366
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1367
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "ISIzDQ=="

    .line 1368
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1369
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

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

    .line 2709
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2710
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 2714
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 2715
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2716
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2718
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "LjgxDggQ"

    .line 2719
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    .line 2721
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v2, :cond_0

    .line 2722
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    iget v5, v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->Name:Ljava/lang/String;

    .line 2724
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

    .line 2965
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2966
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2971
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2972
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2973
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2975
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2976
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->id:I

    const-string v4, "HCE2EQQGHSw="

    .line 2977
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->PlayerID:J

    const-string v4, "Iiw6DQ=="

    .line 2978
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->Name:Ljava/lang/String;

    const-string v4, "ICg2DAQG"

    .line 2979
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->leader:I

    const-string v4, "BT4aDQ=="

    .line 2980
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->IsMe:I

    const-string v4, "LzglABE="

    .line 2981
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->curhp:J

    const-string v4, "ISwvABE="

    .line 2982
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->maxhp:J

    const-string v4, "ASwn"

    .line 2983
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->Map:Ljava/lang/String;

    .line 2984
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

    .line 2565
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2566
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2571
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2572
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2573
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2575
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "JSk="

    .line 2576
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->id:I

    const-string v4, "GCg7DTEbJhwsAA=="

    .line 2577
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->TeleportID:I

    const-string v4, "BT4WBA0bIw=="

    .line 2578
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->isAllow:I

    const-string v4, "Aiw6DQ=="

    .line 2579
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->Name:Ljava/lang/String;

    .line 2580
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

    .line 2537
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2538
    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_1

    .line 2543
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 2544
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2545
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2547
    new-instance v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;

    invoke-direct {v3, p0}, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v4, "GQQ+DA=="

    .line 2548
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;->UIid:I

    const-string v4, "GQQZCQwR"

    .line 2549
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;->UIName:Ljava/lang/String;

    const-string v4, "BT4EAA4D"

    .line 2550
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/lineagem/pronew/script/DThreadClass$UIHeadListClass;->IsShow:I

    .line 2551
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public GetUIChild(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 776
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 777
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 778
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 780
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public GetUIHeadList()Lorg/json/JSONArray;
    .locals 4

    .line 720
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 752
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ODQnDQ=="

    .line 753
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x33

    invoke-virtual {p0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "ICQkHA=="

    .line 754
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    const/4 v0, 0x0

    .line 756
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetParentErr:I

    .line 757
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x1

    .line 762
    iput v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetParentErr:I

    :cond_0
    return-object v0
.end method

.method public GetUIHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1129
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FoundUIText(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    const-string v1, "HigkHQ0A"

    .line 1131
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v0, "BCgv"

    .line 1132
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

    .line 639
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

    .line 1072
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FoundUIText(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    const-string v1, "HigkHQ0A"

    .line 1074
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v0, "GDUj"

    .line 1075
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

    .line 1061
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindUITreeNode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1064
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

    .line 1065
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

    .line 1423
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1424
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fX4="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1425
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1426
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 3435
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

    .line 3438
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

    .line 182
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    if-nez v0, :cond_0

    const-string v0, "BSM+HCURJwsxPAEqBQ0LHxLWpLap4MCO9MSy5csFBxEKEF8="

    .line 185
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 187
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Str:Ljava/lang/String;

    const-class v2, [Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    .line 189
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v1, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    const-string v0, "BSM+HCURJwsxPAEqBQ0LHxLWpLap4MCO9MSy5csFBxEKEFw="

    .line 191
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Str:Ljava/lang/String;

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    .line 196
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->文字数据:Lorg/json/JSONObject;

    const/4 v0, 0x1

    .line 197
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsSeted文字数据:Ljava/lang/Boolean;

    const-string v0, "BSM+HCURJwsxPAEqBQ0LHwE="

    .line 229
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    return-void
.end method

.method public IsBagSpaceExists(I)Z
    .locals 4

    .line 3037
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

    .line 3040
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Yw=="

    .line 3044
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 3045
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    const/4 v3, 0x0

    if-lt v2, v1, :cond_0

    .line 3047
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

    .line 3056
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

    .line 883
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 884
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastUIParent:Lorg/json/JSONArray;

    goto :goto_0

    .line 886
    :cond_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIParent()Lorg/json/JSONArray;

    move-result-object v0

    .line 889
    :goto_0
    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetParentErr:I

    const/4 v3, 0x0

    if-ne v2, v1, :cond_1

    .line 890
    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    goto :goto_1

    .line 892
    :cond_1
    iput v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->PluginErrCount:I

    .line 895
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

    .line 900
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 901
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v6, v0, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v6

    .line 902
    iget-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 903
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    if-ne p1, v1, :cond_4

    .line 904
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

    .line 912
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIChild(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 914
    :goto_4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v0, v6, :cond_7

    .line 915
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v6, p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v6

    .line 916
    array-length v7, p2

    const/4 v8, 0x0

    :goto_5
    if-ge v8, v7, :cond_6

    aget-object v9, p2, v8

    .line 917
    iget-object v10, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v6, v11}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 918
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

    .line 315
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->IsJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public IsMapLoading()Z
    .locals 3

    .line 3009
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    const-string v1, "DyUyCwo9JysQNjgCGyUBBlZZXFY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3010
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const-string v2, "BT4UHRM5NRgpKxQHAgcJXQM="

    .line 3012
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

    .line 3018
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

    .line 1601
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1604
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "ODQnDQ=="

    .line 1605
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "eHg="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v4, v6, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v6, "LywkDQ=="

    .line 1606
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "fA=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v4, v8, v10}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1608
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1609
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "eHs="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v8, v10, v12}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v10, "Pzo+HAIc"

    .line 1610
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v8, v12, v13}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    if-nez p1, :cond_0

    goto/16 :goto_7

    .line 1616
    :cond_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1617
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v4, v8, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1618
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v4, v7, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1620
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1621
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v8, v5, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1622
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v8, v5, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1625
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 1626
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 1627
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    const-string v11, "DywkDTEdNwMiKxoHGCMdCFw="

    const-string v12, "Iiw6DQ=="

    const-string v13, ""

    if-eqz v1, :cond_3

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 1631
    :goto_0
    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v14

    if-gt v15, v14, :cond_2

    .line 1632
    aget-object v14, v1, v15

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1

    .line 1633
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v17, v10

    .line 1634
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v18, v8

    aget-object v8, v1, v15

    invoke-virtual {v0, v14, v10, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1635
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

    .line 1639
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

    .line 1643
    :goto_3
    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v8

    if-gt v5, v8, :cond_5

    .line 1644
    aget-object v8, v2, v5

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 1645
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1646
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aget-object v14, v2, v5

    invoke-virtual {v0, v8, v10, v14}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1647
    invoke-virtual {v0, v7, v5, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 1650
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

    .line 1655
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_4

    :cond_8
    if-lez v16, :cond_9

    .line 1657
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

    .line 1663
    :goto_5
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v1

    if-gt v14, v1, :cond_b

    .line 1664
    aget-object v1, v3, v14

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 1665
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1666
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aget-object v6, v3, v14

    invoke-virtual {v0, v1, v2, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1667
    invoke-virtual {v0, v9, v14, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_a
    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    :cond_b
    const-string v1, "GyU+HAQxJR0MND8QBAc="

    .line 1670
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v18

    invoke-virtual {v0, v2, v1, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1671
    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_6

    :cond_c
    move-object/from16 v2, v18

    .line 1675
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

    .line 1676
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

    .line 1679
    :goto_7
    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 1680
    invoke-virtual {v0, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public KeepUI()V
    .locals 1

    const/4 v0, 0x1

    .line 1004
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    .line 1005
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIParent()Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastUIParent:Lorg/json/JSONArray;

    return-void
.end method

.method public LCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 1109
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public LeaveTeam()V
    .locals 3

    .line 1298
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1299
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f30="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1300
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public Left(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 3135
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    const/4 v0, 0x0

    .line 3136
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public Len(Ljava/lang/String;)I
    .locals 0

    .line 1979
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public LibLogEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 295
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public MissionAchieve()Lorg/json/JSONArray;
    .locals 3

    .line 1446
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1447
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3k="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1448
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

    .line 1480
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "ODQnDQ=="

    .line 1481
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "eg=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v5, "Pzo+HAIc"

    .line 1482
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move/from16 v6, p1

    invoke-virtual {v0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "LyIiGhURJxE="

    .line 1483
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1485
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 1486
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 1487
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    const-string v9, "Iiw6DQ=="

    const-string v10, ""

    const/4 v11, 0x1

    if-eqz v1, :cond_5

    const/4 v12, 0x0

    .line 1491
    :goto_0
    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v13

    if-gt v12, v13, :cond_4

    .line 1492
    aget-object v13, v1, v12

    if-eqz v13, :cond_3

    .line 1493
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

    .line 1497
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

    .line 1504
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1505
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    aget-object v14, v1, v12

    invoke-virtual {v0, v6, v13, v14}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1506
    invoke-virtual {v0, v5, v12, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_3
    add-int/lit8 v12, v12, 0x1

    const/4 v6, 0x0

    goto :goto_0

    :cond_4
    const-string v1, "PD8+BxMdIBE6JQEXCgoF"

    .line 1512
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    :cond_5
    if-eqz v2, :cond_b

    const/4 v1, 0x0

    .line 1516
    :goto_2
    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v5

    if-gt v1, v5, :cond_a

    .line 1517
    aget-object v5, v2, v1

    if-eqz v5, :cond_9

    .line 1518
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

    .line 1522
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

    .line 1529
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1530
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aget-object v12, v2, v1

    invoke-virtual {v0, v5, v6, v12}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1531
    invoke-virtual {v0, v7, v1, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_a
    const-string v1, "NSgkNwAAIAkGLw=="

    .line 1536
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    :cond_b
    if-eqz v3, :cond_11

    const/4 v1, 0x0

    .line 1540
    :goto_4
    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    if-gt v1, v2, :cond_10

    .line 1541
    aget-object v2, v3, v1

    if-eqz v2, :cond_f

    .line 1542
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

    .line 1546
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

    .line 1552
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1553
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aget-object v6, v3, v1

    invoke-virtual {v0, v2, v5, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1554
    invoke-virtual {v0, v8, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_10
    const-string v1, "IiIICRUANQsO"

    .line 1560
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1564
    :cond_11
    iget-object v1, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1565
    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-string v1, "Cm0aBw8HIA0XAhwPHwwc"

    .line 1566
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    return-void
.end method

.method public MoveTo(II)V
    .locals 3

    .line 1407
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1408
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "NA=="

    .line 1409
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "NQ=="

    .line 1410
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1411
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public NoTeamFollowLeaderFight(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1388
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1389
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eH0="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1390
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Iiw6DQ=="

    .line 1391
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1392
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public OpenNPC(Ljava/lang/String;)V
    .locals 3

    .line 1325
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1326
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fX0="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1327
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1328
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public OpenObject(Ljava/lang/String;)V
    .locals 3

    .line 1430
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1431
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1432
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1433
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public OpenTelePortMap(II)V
    .locals 3

    .line 1415
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1416
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fXg="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "NA=="

    .line 1417
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "NQ=="

    .line 1418
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1419
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public OpenUILog()V
    .locals 3

    .line 579
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 580
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 581
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 582
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public ReactMonster(I)V
    .locals 3

    .line 1312
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1313
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fns="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 1317
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1319
    :cond_0
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1321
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

    .line 2054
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

    .line 2057
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2058
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2060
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

    .line 2066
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

    .line 2069
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2070
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2072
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

    .line 2277
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2278
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x34

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2280
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2281
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2282
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2284
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    .line 2285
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

    .line 2292
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2293
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x48

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2295
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2296
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2297
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2299
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    .line 2300
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetSkillClassListFromJsonArray2(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadBag()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation

    .line 2452
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2453
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2455
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2456
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2457
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2461
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v1, :cond_0

    const-string v2, "q/7sj9TF"

    .line 2462
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "q8Dlje7iven2ofDUjuH5j5OY15X9q8L/"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 2465
    :cond_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetItemClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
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

    .line 2077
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

    .line 2082
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2083
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2085
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2086
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2087
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2091
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v0, :cond_3

    const-string v2, "q/7sj9TF"

    .line 2092
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "q8Dlje7iFh0DIpDr/IHPz9eUg9fZ2g=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_3

    .line 2100
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_3

    const/4 v2, 0x0

    .line 2101
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 2102
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 2104
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "JSk="

    .line 2105
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    const-string v5, "CCgkCygw"

    .line 2106
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->DescID:I

    .line 2107
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v3, :cond_1

    .line 2108
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    iget v6, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$BuffClass;->Name:Ljava/lang/String;

    .line 2110
    :cond_1
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2117
    :cond_3
    :goto_1
    iput-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordBuffList:Ljava/util/List;

    return-object v1
.end method

.method public ReadEnemy()Lorg/json/JSONArray;
    .locals 3

    .line 836
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 837
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fn4="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 839
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public ReadLeaderAttackTarget()Lorg/json/JSONObject;
    .locals 3

    .line 1292
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1293
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eH4="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1294
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public ReadMap()Lcom/lineagem/pronew/script/DThreadClass$MapCoor;
    .locals 1

    .line 1199
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadPos()Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

    move-result-object v0

    return-object v0
.end method

.method public ReadMapID()I
    .locals 5

    .line 1171
    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x50

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_0

    .line 1173
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_2

    .line 1178
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1179
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1180
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1182
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    .line 1183
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    :cond_2
    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 1190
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

    .line 3026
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

    .line 3027
    iget v2, v1, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->LandID:I

    if-ne v2, p1, :cond_0

    .line 3028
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

    .line 1397
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1398
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fX8="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1400
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1401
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

    .line 2307
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2308
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x45

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2310
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2311
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2312
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2314
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    .line 2315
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

    .line 2175
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2176
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2178
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2180
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2181
    invoke-interface {v2}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2184
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v0, :cond_5

    const-string v1, "q/7sj9TF"

    .line 2185
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "q8Dlje7isfnNoenuj9PUgLuZfGEPqN//idX8jcH1k/b8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_0
    if-eqz v0, :cond_5

    .line 2192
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

    .line 2193
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_5

    const/4 v3, 0x0

    .line 2194
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    .line 2195
    invoke-virtual {p0, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    const-string v5, "KCg2DA=="

    .line 2197
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_4

    .line 2198
    new-instance v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    invoke-direct {v5, p0}, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v7, "Iiw6DQ=="

    .line 2199
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    .line 2200
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    iput v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    const-string v7, "CSwlHAk7NgIAJwEgBwgdFHt0"

    .line 2201
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->npcid:J

    const-string v7, "LiQ5AQU="

    .line 2202
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->binid:J

    const-string v7, "PCw7EQQGPQw="

    .line 2203
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->palyerid:J

    .line 2205
    iget v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    if-eq v7, v6, :cond_2

    .line 2206
    iget-wide v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->npcid:J

    const-wide/32 v8, 0x11759

    cmp-long v10, v6, v8

    if-nez v10, :cond_1

    const-string v6, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZLIxIzv4Uo="

    .line 2207
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    goto :goto_1

    .line 2208
    :cond_1
    iget-wide v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->npcid:J

    const-wide/32 v8, 0x11763

    cmp-long v10, v6, v8

    if-nez v10, :cond_2

    const-string v6, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZHc7o3+3ko="

    .line 2209
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    :cond_2
    :goto_1
    const-string v6, "KDo4GAQaPQw="

    .line 2213
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->dwopenid:Ljava/lang/String;

    const-string v6, "NA=="

    .line 2214
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->x:I

    const-string v6, "NQ=="

    .line 2215
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->y:I

    const-string v6, "Iy89"

    .line 2216
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->obj:Ljava/lang/String;

    const-string v6, "GyIlBAU6Ow=="

    .line 2217
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->WorldNo:I

    const-string v6, "KyQ7DA8VOQ0="

    .line 2218
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->gildname:Ljava/lang/String;

    .line 2219
    iget-object v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v4, :cond_3

    .line 2220
    iget-object v6, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->ServerNameData:Lorg/json/JSONObject;

    iget v7, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->WorldNo:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->ServerName:Ljava/lang/String;

    .line 2222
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

    .line 2235
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2236
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2238
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2239
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2240
    invoke-interface {v2}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2243
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v0, :cond_2

    const-string v1, "q/7sj9TF"

    .line 2244
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "q8Dlje7isfnNoenuj9PUgLuZfGEPqN//idX8jcH1k/b8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_2

    .line 2252
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_2

    const/4 v3, 0x0

    .line 2253
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 2254
    invoke-virtual {p0, v0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 2256
    new-instance v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;

    invoke-direct {v5, p0}, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v6, "Iiw6DQ=="

    .line 2257
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->name:Ljava/lang/String;

    .line 2258
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->type:I

    const-string v6, "LiQ5AQU="

    .line 2259
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->binid:J

    const-string v6, "KDo4GAQaPQw="

    .line 2261
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->dwopenid:Ljava/lang/String;

    const-string v6, "NA=="

    .line 2262
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->x:I

    const-string v6, "NQ=="

    .line 2263
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->y:I

    const-string v6, "Iy89"

    .line 2264
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->obj:Ljava/lang/String;

    .line 2266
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

    .line 2390
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2391
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fnk="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "LiQ5"

    .line 2392
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2395
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2396
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2397
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2400
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_3

    .line 2409
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_3

    const/4 v2, 0x0

    .line 2410
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 2411
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 2413
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "Pzc5CQwR"

    .line 2414
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->szname:Ljava/lang/String;

    const-string v5, "KyQ7DA8VOQ0="

    .line 2415
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->gildname:Ljava/lang/String;

    const-string v5, "PyglHgQGPQw="

    .line 2416
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->serverid:I

    .line 2417
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v3, :cond_1

    .line 2418
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->ServerNameData:Lorg/json/JSONObject;

    iget v6, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->serverid:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$GuildPlayerClass;->ServerName:Ljava/lang/String;

    .line 2421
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
    .locals 9

    .line 1766
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 1768
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ODQnDQ=="

    .line 1769
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    invoke-virtual {p0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1771
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfoTime:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1e

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    if-eqz v2, :cond_0

    move-object v0, v2

    goto/16 :goto_0

    .line 1776
    :cond_0
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 1777
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1779
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HCE2EQQGHQYDK0dRVg=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v4, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 1780
    iput-boolean v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->IsVaild:Z

    if-eqz v1, :cond_3

    const-string v3, "IDs="

    .line 1784
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->lv:I

    .line 1785
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "PyY+BA0XMA=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->skillcd:I

    .line 1786
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "Hig0HiAAIAkGLw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvAttack:I

    .line 1787
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "ATQWHBUVNwMWMBQXHho="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->MyAttackstatus:I

    .line 1791
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "PyglHggXMSE1"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->serviceIP:Ljava/lang/String;

    .line 1792
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "Hig0HiAAIAkGLxsCBgw="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvAttackname:Ljava/lang/String;

    .line 1793
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "Iiw6DQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    .line 1794
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "Hig0HiwNFRwRJRYIKRA6AlNd"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvMyAttackByTeam:I

    .line 1795
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "Hig0HiAAIAkGLzsCBgwsHmZVU1w="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->RecvAttackNameByTeam:Ljava/lang/String;

    .line 1796
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "DzglOwQYMQsRCRoNGB0LFVtURkg8KA=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsteridtype:I

    .line 1797
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "DzglOwQYMQsRCRoNGB0LFVtU"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterid:J

    .line 1798
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "DzglOwQYMQsRCRoNGB0LFXFFQFk8"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterCurhp:I

    .line 1799
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "DzglOwQYMQsRCRoNGB0LFX9RSlk8"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterMaxhp:I

    .line 1800
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "LzglABE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->curhp:I

    .line 1801
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "ISwvABE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxhp:I

    .line 1802
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "LzglBRE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->curmp:I

    .line 1803
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "ISwvBRE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxmp:I

    .line 1804
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "DTkjCQIfGREoKxsQHwwcNFtKVw=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->AttackMyMonsterSize:I

    .line 1805
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "DzglOwQYMQsRCRoNGB0LFVFRXkI/JDM="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    int-to-long v5, v3

    iput-wide v5, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonstercalssid:J

    .line 1807
    iget-wide v5, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonstercalssid:J

    iput-wide v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    .line 1808
    iget-wide v5, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->CurSelectMonsterid:J

    iput-wide v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonsterid:J

    .line 1810
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "Nis="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->zf:I

    .line 1811
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "LTgjBw=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->auto:I

    .line 1812
    iget v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->lv:I

    if-lez v3, :cond_1

    .line 1813
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "KTUn"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v5

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double v5, v5, v7

    iput-wide v5, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->exp:D

    .line 1818
    :cond_1
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "ASwvKgATFwcQKgE="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->MaxBagCount:I

    .line 1821
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfoTime:J

    .line 1822
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {p0, v3, v2, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_2

    iget v1, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->maxhp:I

    if-lez v1, :cond_3

    .line 1823
    :cond_2
    iput-boolean v3, v0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->IsVaild:Z

    .line 1827
    :cond_3
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastPlayerInfo:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    :goto_0
    return-object v0
.end method

.method public ReadPos()Lcom/lineagem/pronew/script/DThreadClass$MapCoor;
    .locals 7

    .line 1852
    new-instance v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;-><init>(Lcom/lineagem/pronew/script/DThreadClass;ILjava/lang/String;II)V

    .line 1856
    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x50

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_0

    .line 1858
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_2

    .line 1863
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1864
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1865
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1867
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorJson:Lorg/json/JSONObject;

    .line 1868
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastReadMapCoorTime:J

    :cond_2
    if-eqz v0, :cond_3

    const-string v1, "ISwnAQU="

    .line 1877
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->mapid:I

    .line 1878
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "CCgkCygw"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    .line 1879
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "GCglGggAOxocDTE="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->TerritoryID:I

    .line 1881
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "LzglEA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    .line 1882
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v2, "LzglEQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    iput v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    .line 1883
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetMapName(Lcom/lineagem/pronew/script/DThreadClass$MapCoor;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->MapName:Ljava/lang/String;

    .line 1885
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

    .line 1886
    iget v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordPosX:I

    .line 1887
    iget v0, v6, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->RecordPosY:I

    .line 1889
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

    .line 2346
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2347
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x14

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2349
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2350
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2351
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2353
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrintLarge(Ljava/lang/String;)V

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_2

    .line 2366
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    const/4 v2, 0x0

    .line 2367
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2368
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 2370
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "JSk="

    .line 2371
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    .line 2373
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

    .line 2494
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

    .line 2497
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2498
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2500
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

    .line 2432
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2433
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2c

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2435
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2436
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2437
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    .line 2441
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    if-eqz v1, :cond_0

    const-string v2, "q/7sj9TF"

    .line 2442
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "q8Dlje7isejsoc/IjuH5j5OY15X9q8L/"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 2446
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

    .line 2470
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

    .line 2473
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2474
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2477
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

    .line 2482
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

    .line 2485
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2486
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2489
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetItemClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ReadTargetInfo()Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;
    .locals 6

    .line 1702
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1703
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 1705
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ODQnDQ=="

    .line 1706
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x42

    invoke-virtual {p0, v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1708
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1716
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFXFFQFk8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetHP:I

    .line 1717
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFX9RSlk8"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetMaxHP:I

    .line 1718
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "KxIkEiIBJjsAKBAAHyQBCUFEV0M="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetName:Ljava/lang/String;

    .line 1719
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "KxIzHyIBJjsAKBAAHyQBCUFEV0MAIiQbCQQ="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->DeductHP:I

    .line 1720
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFVtURkg8KA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetType:I

    .line 1721
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "DzglOwQYMQsRCRoNGB0LFVtU"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->Targetid:J

    .line 1723
    iget-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->Targetid:J

    iget-wide v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonsterid:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 1724
    iget-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->CurSelectMonstercalssid:J

    goto :goto_0

    .line 1727
    :cond_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadPlayerInfo()Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    .line 1728
    iget-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->Targetid:J

    iget-wide v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonsterid:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    .line 1729
    iget-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->CurSelectMonstercalssid:J

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x0

    .line 1731
    iput-wide v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->CurSelectMonstercalssid:J

    .line 1736
    :goto_0
    iget-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GeneralCurSelectMonstercalssid:J

    const-wide/32 v3, 0x11759

    cmp-long v5, v1, v3

    if-nez v5, :cond_2

    const-string v1, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZLIxIzv4Uo="

    .line 1737
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetName:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-wide/32 v3, 0x11763

    cmp-long v5, v1, v3

    if-nez v5, :cond_3

    const-string v1, "pO/8geDOsdf9o+/njt7agbm517ztq8HHSZHc7o3+3ko="

    .line 1739
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->TargetName:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-wide/16 v3, 0x3cb

    cmp-long v5, v1, v3

    :goto_1
    return-object v0

    .line 1756
    :cond_4
    new-instance v0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    return-object v0
.end method

.method public ReadTeamAttackList()Lorg/json/JSONArray;
    .locals 3

    .line 1286
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1287
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eH8="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1288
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

    .line 2123
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2124
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fno="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2126
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2127
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2128
    invoke-interface {v1}, Ljava/util/List;->clear()V

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    if-eqz v0, :cond_2

    .line 2141
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    const/4 v2, 0x0

    .line 2142
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2143
    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 2145
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v5, "Iiw6DQ=="

    .line 2146
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->Name:Ljava/lang/String;

    const-string v5, "Iy89"

    .line 2147
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->obj:Ljava/lang/String;

    const-string v5, "NA=="

    .line 2148
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->x:I

    const-string v5, "NQ=="

    .line 2149
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->y:I

    const-string v5, "ICg2DAQG"

    .line 2150
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->leader:I

    const-string v5, "CCgkCygw"

    .line 2151
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->DescID:I

    const-string v5, "ISwnAQU="

    .line 2152
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->mapid:I

    const-string v5, "LzglABE="

    .line 2153
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    iput-wide v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->curhp:J

    const-string v5, "ISwvABE="

    .line 2154
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    iput-wide v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->maxhp:J

    const-string v5, "Hig0HiAAICcVLRE="

    .line 2158
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->RecvAttOpid:J

    const-string v5, "LjgxDg=="

    .line 2161
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2162
    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetTeamBuffClassListFromJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->buff:Ljava/util/List;

    .line 2164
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

    .line 1009
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    return-void
.end method

.method public Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 3400
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public SaveDepositItem(Ljava/lang/String;I)V
    .locals 3

    .line 1340
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1341
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3Q="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 1342
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1343
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "ISIzDQ=="

    .line 1344
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1345
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public SendAndRecv(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "YWAyBgVZeQ=="

    .line 344
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 350
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    invoke-virtual {v1, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 353
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v1, -0x1

    if-le p2, v1, :cond_0

    const/4 p2, 0x0

    .line 354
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

    .line 384
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public SendAndRecvSpecial(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "YWAyBgVZeQ=="

    .line 364
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 370
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    invoke-virtual {v1, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 373
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v1, -0x1

    if-le p2, v1, :cond_0

    const/4 p2, 0x0

    .line 374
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

    .line 392
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 394
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    invoke-virtual {v1, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->SendAndRecvinByte(I[B)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 397
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v1, -0x1

    if-le p2, v1, :cond_0

    const/4 p2, 0x0

    .line 398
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

    .line 406
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvinArr(I[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public SendRequest(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 569
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 572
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

    .line 547
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 549
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 553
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

    .line 559
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 560
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 563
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

    .line 436
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v3

    .line 441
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

    .line 442
    iget-object v5, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    invoke-virtual {v5, v1, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->MakeCodeinArr(Ljava/lang/String;[I)[B

    move-result-object v5

    .line 444
    iget v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {v0, v6, v5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvinArr(I[B)Ljava/lang/String;

    move-result-object v5

    .line 445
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

    .line 450
    iget-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsWritePermission:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    const-string v7, "Yw=="

    const-string v8, "Yz4zCwAGMEc1LRYXHhsLFB0="

    const/4 v9, 0x1

    if-nez v6, :cond_0

    .line 451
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

    .line 452
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsWritePermission:Ljava/lang/Boolean;

    .line 454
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

    .line 455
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

    .line 458
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v11, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_1

    .line 459
    iget-object v11, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v11, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v11

    goto :goto_0

    .line 461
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

    .line 466
    iget-object v13, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v13, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 468
    iget-object v14, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v15, "ODQnDQ=="

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v13, v15}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v13

    const/16 v14, 0x20

    if-ne v13, v14, :cond_3

    const/4 v12, 0x1

    .line 473
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TickCount()J

    move-result-wide v13

    sub-long/2addr v13, v3

    const-wide/16 v15, 0x64

    const-string v2, ""

    cmp-long v17, v13, v15

    if-gez v17, :cond_4

    if-nez v12, :cond_5

    .line 476
    iget-object v3, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    goto/16 :goto_1

    .line 485
    :cond_4
    iget-object v12, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v12, :cond_5

    .line 487
    iget-boolean v12, v12, Lcom/lineagem/pronew/service/FloatingViewService;->儲存腳本Log开关:Z

    if-eqz v12, :cond_5

    .line 488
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

    .line 498
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    :cond_6
    const-string v2, "bj4+Dw8VOEo="

    .line 502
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

    .line 503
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

    .line 524
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    invoke-virtual {v1, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->MakeCodeinArr(Ljava/lang/String;[I)[B

    move-result-object v1

    .line 526
    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    invoke-virtual {p0, v2, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendAndRecvinArr(I[B)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, ""

    .line 528
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "bj4+Dw8VOEo="

    .line 532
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

    .line 533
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

    .line 1254
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1255
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3U="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1256
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1258
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public SetAutoRecoverHp(IIIIIII)V
    .locals 3

    .line 1203
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1204
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fng="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1205
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE6IQUk"

    .line 1206
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE9ECk="

    .line 1207
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE6IQUn"

    .line 1208
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE9ECo="

    .line 1209
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p5}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE6IQUm"

    .line 1210
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p6}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "GT4yIBE9ECs="

    .line 1211
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1214
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public SetEncryptKey(Ljava/lang/String;)V
    .locals 3

    const-string v0, "YA=="

    .line 252
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 253
    array-length v0, p1

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    .line 255
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x0

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 256
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x1

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 257
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x2

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 258
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptKey:[I

    const/4 v1, 0x3

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 259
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

    .line 2335
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2336
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x46

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 2337
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2340
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public SetFixFight(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 1438
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1439
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "f3o="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1440
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "KCQk"

    .line 1441
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1442
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public SetNoPickItem(I)V
    .locals 3

    .line 1583
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1586
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1587
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eXs="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 1590
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1592
    :cond_0
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1595
    :goto_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public SetONOFFSkill(II)V
    .locals 3

    .line 2322
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 2323
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x44

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 2324
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "Pzo+HAIc"

    .line 2325
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2328
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    return-void
.end method

.method public SetPort(I)V
    .locals 2

    .line 234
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

    .line 235
    iput p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ApiPort:I

    return-void
.end method

.method public SetServerLocalTime(J)V
    .locals 0

    .line 3390
    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServerRecordTime:J

    .line 3391
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaLocalRecordTime:J

    return-void
.end method

.method public SetWawaTeamate(I[Ljava/lang/String;)V
    .locals 5

    .line 1454
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1455
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eHw="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1456
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1458
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    if-eqz p2, :cond_1

    const/4 v1, 0x0

    .line 1461
    :goto_0
    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->UBOUND([Ljava/lang/Object;)I

    move-result v2

    if-gt v1, v2, :cond_0

    .line 1462
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "Iiw6DQ=="

    .line 1463
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aget-object v4, p2, v1

    invoke-virtual {p0, v2, v3, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1464
    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const-string p2, "CiI7BA4DFRwRJRYIOwUPHldCflg/OQ=="

    .line 1466
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    .line 1471
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 1472
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    const-string p1, "Cm0EDRUjNR8EEBACBggaAg=="

    .line 1473
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TracePrint(Ljava/lang/String;)V

    return-void
.end method

.method public SetcounterFirstNoPick(Ljava/lang/String;I)V
    .locals 3

    .line 1245
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1246
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eXg="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Pzo+HAIc"

    .line 1247
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string p1, "Ijg6"

    .line 1248
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1249
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 3395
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

    .line 3588
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 3591
    invoke-direct {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 3592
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

    .line 3155
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 3159
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "CygjKQIXEAkRJQ=="

    .line 3161
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3163
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    .line 3164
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

    .line 3170
    invoke-static {p8, p9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3171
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

    .line 3173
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

    .line 3182
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3187
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xf

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 3188
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3189
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3191
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    const-string v0, ""

    .line 3194
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3197
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const/4 v1, 0x1

    const-string v2, "YWAyBgVZeQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, p1, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_2

    .line 3198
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

    .line 3200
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

    .line 1278
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1279
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fXw="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1280
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1281
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public TickCount()J
    .locals 2

    .line 1843
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public Time()J
    .locals 4

    .line 291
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

    .line 299
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public TryPutJSONObjectArray(Lorg/json/JSONObject;Ljava/lang/String;[Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    .line 3503
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 0

    .line 3453
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;J)Lorg/json/JSONObject;
    .locals 0

    .line 3445
    :try_start_0
    invoke-virtual {p1, p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 0

    .line 3462
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 0

    .line 3486
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 0

    .line 3478
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonObjectToArray(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONArray;
    .locals 0

    .line 3494
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 3471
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

    .line 3427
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

    .line 3411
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

    .line 3419
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public UIButtonClick(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 788
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 789
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x21

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 790
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 792
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UIMainButtonClick(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 811
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 812
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x21

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "ISw+Bg=="

    .line 813
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 814
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 816
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UIMainButtonRelease(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 823
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 824
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x14c

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "ISw+Bg=="

    .line 825
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "Iy89"

    .line 826
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 828
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UIStrButtonClick(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 2

    .line 800
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "ODQnDQ=="

    .line 801
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x14d

    invoke-virtual {p0, p2, v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "Iiw6DQ=="

    .line 802
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2, v0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 804
    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public UseItem(I)V
    .locals 3

    .line 1228
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1229
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSMyDBk="

    .line 1230
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1232
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public UseSkill(I)V
    .locals 3

    .line 1262
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1263
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1264
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1266
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public UseTargetSkill(ILjava/lang/String;)V
    .locals 3

    .line 1270
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ODQnDQ=="

    .line 1271
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    const-string v1, "JSk="

    .line 1272
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJson(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "Iy89"

    .line 1273
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1274
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestObject(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void
.end method

.method public WawaCreateDataStr(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;IIIIIIIILjava/lang/String;ILjava/lang/String;ILjava/lang/String;IIILjava/lang/String;J)Ljava/lang/String;
    .locals 4

    move-object v0, p0

    .line 3816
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

    .line 3817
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

    .line 3818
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

    .line 3819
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

    .line 3820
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

    .line 3821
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

    .line 3822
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

    .line 3277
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

    .line 3278
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {p2, p1, p3}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3280
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0xf

    cmp-long v2, p2, v0

    if-lez v2, :cond_0

    .line 3281
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3282
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3285
    :cond_0
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {p2, p3, v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    .line 3287
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p2, p1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const-string p2, ""

    .line 3288
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    const-string p3, "YWAyBgVZeQ=="

    .line 3292
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2, p1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_2

    const/4 p2, 0x0

    .line 3293
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v0

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p3

    sub-int/2addr v0, p3

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3295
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

    .line 3296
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

    .line 3216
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

    .line 3217
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v1, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object v0

    .line 3219
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xf

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 3220
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3221
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3224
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

    .line 3226
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    :cond_1
    const-string v7, "CygjOwQAIAELIyEKBgwoBltcHxwpIzNFTA=="

    .line 3228
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    .line 3231
    :cond_2
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v2, v0, v7}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_3

    .line 3232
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

    .line 3237
    :goto_1
    iget-object v7, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastSetTimeStr:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_5

    .line 3238
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastSetTimeStr:Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-object v8

    .line 3241
    :cond_4
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastLeaderSetting:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 3245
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

    .line 3248
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iget-wide v9, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr p2, v9

    cmp-long v7, p2, v3

    if-lez v7, :cond_6

    .line 3249
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3250
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3253
    :cond_6
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {p2, p1, p3}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3256
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {p2, p3, v3, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 3259
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_2

    .line 3262
    :cond_7
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v2, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_8

    .line 3263
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p2

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3266
    :cond_8
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastSetTimeStr:Ljava/lang/String;

    .line 3267
    iput-object p1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastLeaderSetting:Ljava/lang/String;

    .line 3268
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

    .line 3269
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

    .line 3304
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

    .line 3305
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3307
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xf

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 3308
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3309
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3312
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    .line 3314
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const-string v0, ""

    .line 3315
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    const-string v1, "YWAyBgVZeQ=="

    .line 3319
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, p1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    .line 3320
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Len(Ljava/lang/String;)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3322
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

    .line 3333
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

    .line 3334
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->EncryptTeamKey:[I

    invoke-virtual {v0, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->FullMakeCode(Ljava/lang/String;[I)[B

    move-result-object p1

    .line 3336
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

    .line 3337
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

    .line 3339
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xf

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 3340
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->WawaServer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindWawaServer(Ljava/lang/String;)Z

    .line 3341
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Time()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastTestTeamSocketTime:J

    .line 3344
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TestSocket:Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamServerIP:Ljava/lang/String;

    iget v2, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->TeamPort:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSendAndRecv3(Ljava/lang/String;I[B)Ljava/lang/String;

    move-result-object p1

    .line 3346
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

    .line 3347
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "GT0zCRURBx0GJxAQGERDAlxUHxw="

    .line 3349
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

    .line 1018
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

    .line 1020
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

    .line 1023
    invoke-virtual {v0, v1, v8}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Left(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "cCIlDAQGag=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1025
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

    .line 1028
    :goto_1
    invoke-virtual {v0, v9}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIChild(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const/4 v11, 0x0

    if-eqz v9, :cond_7

    move-object v12, v11

    const/4 v11, 0x0

    .line 1031
    :goto_2
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v6, v13, :cond_6

    .line 1032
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

    .line 1040
    iget-object v15, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v15, v13, v14}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v14

    if-ne v14, v2, :cond_5

    goto :goto_3

    .line 1045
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

    .line 1047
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

    .line 848
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->IsRecordUIParent:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 849
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->LastUIParent:Lorg/json/JSONArray;

    goto :goto_0

    .line 851
    :cond_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIParent()Lorg/json/JSONArray;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    .line 857
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 858
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, v0, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    .line 859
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

    .line 3614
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

    .line 3616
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

    .line 3620
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    .line 3621
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 264
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "F2YK"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 265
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

    .line 266
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 268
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

    .line 3148
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x4

    .line 3149
    invoke-virtual {v0, p3, p1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    .line 3150
    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method
