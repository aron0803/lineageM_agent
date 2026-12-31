.class public Lcom/framework/starlib/view/PluginLib;
.super Lcom/framework/starlib/view/DThreadClass;
.source "PluginLib.java"


# instance fields
.field private ApiHost:Ljava/lang/String;

.field ApiPort:I

.field private BackUpServerIP:Ljava/lang/String;

.field private BackUpServerPort:I

.field public Cjson:Lcom/framework/starlib/view/jsonUtil;

.field private EncryptKey:[I

.field private EncryptTeamKey:[I

.field public ExceptionScreenName:Ljava/lang/String;

.field public ExceptionScreenTime:I

.field public GameName:Ljava/lang/String;

.field NextLineMarker:Ljava/lang/String;

.field public PluginErrCount:I

.field SeparateSplitMarker:Ljava/lang/String;

.field private SpecialEncryptKey:[I

.field private TeamPort:I

.field private TeamServerIP:Ljava/lang/String;

.field public TeamServerLocalRecordTime:I

.field public TeamServerRecordTime:I

.field TestSocket:Lcom/framework/starlib/view/SocketUtil;

.field TimeStampMarker:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 14
    invoke-direct {p0}, Lcom/framework/starlib/view/DThreadClass;-><init>()V

    const/4 v0, 0x5

    new-array v1, v0, [I

    .line 15
    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/framework/starlib/view/PluginLib;->EncryptTeamKey:[I

    const/4 v1, 0x0

    .line 16
    iput v1, p0, Lcom/framework/starlib/view/PluginLib;->TeamPort:I

    const-string v2, "127.0.0.1"

    .line 17
    iput-object v2, p0, Lcom/framework/starlib/view/PluginLib;->TeamServerIP:Ljava/lang/String;

    const-string v3, "103.206.21.89"

    .line 19
    iput-object v3, p0, Lcom/framework/starlib/view/PluginLib;->BackUpServerIP:Ljava/lang/String;

    const v3, 0xc73d

    .line 20
    iput v3, p0, Lcom/framework/starlib/view/PluginLib;->BackUpServerPort:I

    const-string v3, "_NTGSep_"

    .line 23
    iput-object v3, p0, Lcom/framework/starlib/view/PluginLib;->SeparateSplitMarker:Ljava/lang/String;

    const-string v3, "_NTG/n_"

    .line 24
    iput-object v3, p0, Lcom/framework/starlib/view/PluginLib;->NextLineMarker:Ljava/lang/String;

    const-string v3, "_$#NTGTimS$#_"

    .line 25
    iput-object v3, p0, Lcom/framework/starlib/view/PluginLib;->TimeStampMarker:Ljava/lang/String;

    const-string v3, "com.netmarble.bnsmkr"

    .line 26
    iput-object v3, p0, Lcom/framework/starlib/view/PluginLib;->GameName:Ljava/lang/String;

    new-array v3, v0, [I

    .line 28
    fill-array-data v3, :array_1

    iput-object v3, p0, Lcom/framework/starlib/view/PluginLib;->EncryptKey:[I

    new-array v0, v0, [I

    .line 29
    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/framework/starlib/view/PluginLib;->SpecialEncryptKey:[I

    .line 31
    iput-object v2, p0, Lcom/framework/starlib/view/PluginLib;->ApiHost:Ljava/lang/String;

    .line 32
    iput v1, p0, Lcom/framework/starlib/view/PluginLib;->ApiPort:I

    .line 33
    iput v1, p0, Lcom/framework/starlib/view/PluginLib;->PluginErrCount:I

    .line 35
    iput v1, p0, Lcom/framework/starlib/view/PluginLib;->ExceptionScreenTime:I

    const-string v0, ""

    .line 36
    iput-object v0, p0, Lcom/framework/starlib/view/PluginLib;->ExceptionScreenName:Ljava/lang/String;

    .line 38
    iput v1, p0, Lcom/framework/starlib/view/PluginLib;->TeamServerRecordTime:I

    .line 39
    iput v1, p0, Lcom/framework/starlib/view/PluginLib;->TeamServerLocalRecordTime:I

    .line 40
    new-instance v0, Lcom/framework/starlib/view/SocketUtil;

    invoke-direct {v0}, Lcom/framework/starlib/view/SocketUtil;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/PluginLib;->TestSocket:Lcom/framework/starlib/view/SocketUtil;

    .line 42
    new-instance v0, Lcom/framework/starlib/view/jsonUtil;

    invoke-direct {v0}, Lcom/framework/starlib/view/jsonUtil;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    return-void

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


# virtual methods
.method public CLNG(Ljava/lang/String;)I
    .locals 0

    .line 56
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

    .line 199
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 200
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 201
    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 202
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 203
    :cond_1
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_2

    .line 204
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 205
    :cond_2
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    .line 206
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 207
    :cond_3
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 208
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_4
    const-string p1, ""

    return-object p1
.end method

.method public GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public GetPort()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/framework/starlib/view/PluginLib;->ApiPort:I

    return v0
.end method

.method GetRelatedServerTime()J
    .locals 4

    .line 189
    invoke-virtual {p0}, Lcom/framework/starlib/view/PluginLib;->Time()J

    move-result-wide v0

    iget v2, p0, Lcom/framework/starlib/view/PluginLib;->TeamServerLocalRecordTime:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/framework/starlib/view/PluginLib;->TeamServerRecordTime:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 219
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

    .line 222
    invoke-virtual {p2, p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public IsJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/jsonUtil;->IsJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public Len(Ljava/lang/String;)I
    .locals 0

    .line 195
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public LibLogEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public SendAndRecv(ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 154
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->TestSocket:Lcom/framework/starlib/view/SocketUtil;

    iget-object v1, p0, Lcom/framework/starlib/view/PluginLib;->EncryptKey:[I

    invoke-virtual {v0, p2, v1}, Lcom/framework/starlib/view/SocketUtil;->MakeCode(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcom/framework/starlib/view/PluginLib;->TestSocket:Lcom/framework/starlib/view/SocketUtil;

    invoke-virtual {v1, p1, v0}, Lcom/framework/starlib/view/SocketUtil;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "  ,No Recv~~!!"

    if-eqz v0, :cond_1

    .line 159
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x1

    if-gt p1, v2, :cond_0

    .line 160
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SendAndRecv1:"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/PluginLib;->TracePrint(Ljava/lang/String;)V

    :cond_0
    const-string p1, "--end--"

    .line 162
    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/4 p2, -0x1

    if-le p1, p2, :cond_2

    const/4 p1, 0x0

    .line 163
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    add-int/lit8 p2, p2, -0x7

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 166
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/PluginLib;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",SendAndRecv:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/PluginLib;->TracePrint(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-object v0
.end method

.method public SendAndRecv(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 174
    iget v0, p0, Lcom/framework/starlib/view/PluginLib;->ApiPort:I

    invoke-virtual {p0, v0, p1}, Lcom/framework/starlib/view/PluginLib;->SendAndRecv(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public SetEncryptKey(Ljava/lang/String;)V
    .locals 3

    const-string v0, ","

    .line 64
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 65
    array-length v0, p1

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    .line 68
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->EncryptKey:[I

    const/4 v1, 0x0

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/framework/starlib/view/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 69
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->EncryptKey:[I

    const/4 v1, 0x1

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/framework/starlib/view/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 70
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->EncryptKey:[I

    const/4 v1, 0x2

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/framework/starlib/view/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 71
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->EncryptKey:[I

    const/4 v1, 0x3

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/framework/starlib/view/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 72
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->EncryptKey:[I

    const/4 v1, 0x4

    aget-object p1, p1, v1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/PluginLib;->CLNG(Ljava/lang/String;)I

    move-result p1

    aput p1, v0, v1

    :cond_0
    return-void
.end method

.method public SetPort(I)V
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SetPort:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/PluginLib;->TracePrint(Ljava/lang/String;)V

    .line 47
    iput p1, p0, Lcom/framework/starlib/view/PluginLib;->ApiPort:I

    return-void
.end method

.method public Time()J
    .locals 4

    .line 107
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

    .line 115
    iget-object v0, p0, Lcom/framework/starlib/view/PluginLib;->Cjson:Lcom/framework/starlib/view/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/view/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 77
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "[+]"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/framework/starlib/view/PluginLib;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 81
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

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

    .line 181
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x4

    .line 182
    invoke-virtual {v0, p3, p1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    .line 183
    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method
