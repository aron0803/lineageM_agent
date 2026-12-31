.class public Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;
.super Lcom/lineagem/pronew/script/DThreadClass;
.source "CScriptThreadOtherFucntion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;,
        Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;
    }
.end annotation


# instance fields
.field public Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

.field IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

.field IsShowedRedDot:Z

.field MyPlayerName:Ljava/lang/String;

.field public OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

.field public ShellUtil:Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 65
    invoke-direct {p0}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    .line 67
    new-instance v0, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    .line 68
    new-instance v0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->ShellUtil:Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 70
    new-instance v0, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v0, ""

    .line 71
    iput-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->MyPlayerName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 979
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->IsShowedRedDot:Z

    return-void
.end method

.method private capitalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 403
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 406
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    .line 409
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 410
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_0
    if-ge v4, v1, :cond_3

    aget-char v6, p1, v4

    if-eqz v5, :cond_1

    .line 411
    invoke-static {v6}, Ljava/lang/Character;->isLetter(C)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 412
    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    goto :goto_1

    .line 415
    :cond_1
    invoke-static {v6}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v7

    if-eqz v7, :cond_2

    const/4 v5, 0x1

    .line 418
    :cond_2
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 421
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private createHttpClient()Lorg/apache/http/client/HttpClient;
    .locals 3

    .line 621
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    const/16 v1, 0x3a98

    .line 623
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 625
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    const/4 v1, 0x1

    .line 626
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setTcpNoDelay(Lorg/apache/http/params/HttpParams;Z)V

    .line 627
    sget-object v2, Lorg/apache/http/HttpVersion;->HTTP_1_1:Lorg/apache/http/HttpVersion;

    invoke-static {v0, v2}, Lorg/apache/http/params/HttpProtocolParams;->setVersion(Lorg/apache/http/params/HttpParams;Lorg/apache/http/ProtocolVersion;)V

    const-string v2, "GRkRRVk="

    .line 628
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/apache/http/params/HttpProtocolParams;->setContentCharset(Lorg/apache/http/params/HttpParams;Ljava/lang/String;)V

    .line 630
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpProtocolParams;->setUseExpectContinue(Lorg/apache/http/params/HttpParams;Z)V

    .line 631
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    return-object v1
.end method

.method private createHttpClientByProxy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/http/impl/client/DefaultHttpClient;
    .locals 4

    .line 637
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    const/16 v1, 0x3a98

    .line 639
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 641
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    const/4 v1, 0x1

    .line 642
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setTcpNoDelay(Lorg/apache/http/params/HttpParams;Z)V

    .line 643
    sget-object v2, Lorg/apache/http/HttpVersion;->HTTP_1_1:Lorg/apache/http/HttpVersion;

    invoke-static {v0, v2}, Lorg/apache/http/params/HttpProtocolParams;->setVersion(Lorg/apache/http/params/HttpParams;Lorg/apache/http/ProtocolVersion;)V

    const-string v2, "GRkRRVk="

    .line 644
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/apache/http/params/HttpProtocolParams;->setContentCharset(Lorg/apache/http/params/HttpParams;Ljava/lang/String;)V

    .line 646
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpProtocolParams;->setUseExpectContinue(Lorg/apache/http/params/HttpParams;Z)V

    .line 647
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    .line 649
    new-instance v0, Lorg/apache/http/HttpHost;

    const-string v2, "JDkjGA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p1, p2, v2}, Lorg/apache/http/HttpHost;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 650
    invoke-virtual {v1}, Lorg/apache/http/impl/client/DefaultHttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v2

    const-string v3, "JDkjGE8GOx0RIVsHDg8PEl5EH0E+Ii8R"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Lorg/apache/http/params/HttpParams;->setParameter(Ljava/lang/String;Ljava/lang/Object;)Lorg/apache/http/params/HttpParams;

    .line 651
    invoke-virtual {v1}, Lorg/apache/http/impl/client/DefaultHttpClient;->getCredentialsProvider()Lorg/apache/http/client/CredentialsProvider;

    move-result-object v0

    new-instance v2, Lorg/apache/http/auth/AuthScope;

    invoke-direct {v2, p1, p2}, Lorg/apache/http/auth/AuthScope;-><init>(Ljava/lang/String;I)V

    new-instance p1, Lorg/apache/http/auth/UsernamePasswordCredentials;

    invoke-direct {p1, p3, p4}, Lorg/apache/http/auth/UsernamePasswordCredentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2, p1}, Lorg/apache/http/client/CredentialsProvider;->setCredentials(Lorg/apache/http/auth/AuthScope;Lorg/apache/http/auth/Credentials;)V

    return-object v1
.end method


# virtual methods
.method public Abs(D)D
    .locals 0

    .line 494
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public CDbl(Ljava/lang/String;)D
    .locals 2

    .line 471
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

.method public CInt(D)I
    .locals 0

    .line 510
    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 511
    invoke-virtual {p1}, Ljava/lang/Long;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public CLNG(Ljava/lang/String;)I
    .locals 0

    .line 451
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

.method public CLng(Ljava/lang/String;)I
    .locals 0

    .line 487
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

.method public CLong(Ljava/lang/String;)J
    .locals 2

    .line 479
    :try_start_0
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public CSTR(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 814
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 815
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 816
    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 817
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->CStr(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 818
    :cond_1
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_2

    .line 819
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 820
    :cond_2
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    .line 821
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 822
    :cond_3
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 823
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_4
    const-string p1, ""

    return-object p1
.end method

.method public CStr(D)Ljava/lang/String;
    .locals 0

    .line 442
    invoke-static {p1, p2}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public CStr(I)Ljava/lang/String;
    .locals 0

    .line 438
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public CStr(J)Ljava/lang/String;
    .locals 0

    long-to-double p1, p1

    .line 446
    invoke-static {p1, p2}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public CheckBotVersion()Z
    .locals 5

    const-string v0, "JDkjGFtbexwRKQEERQAJBEJDHFIjIHgBDxAxEEolABcDRgkCRm9EVD4+PgcPKzgBCy9KFxIZC1pTQFk="

    .line 922
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 926
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->GetMyVersionNameFull()Ljava/lang/String;

    move-result-object v1

    .line 928
    new-instance v2, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v2, v0}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    const-string v0, "DyI5BgQXIAEKKg=="

    .line 929
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "BygyGEw1OAETIQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 931
    :try_start_0
    invoke-direct {p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->createHttpClient()Lorg/apache/http/client/HttpClient;

    move-result-object v3

    .line 932
    invoke-interface {v3, v2}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v2

    .line 933
    invoke-interface {v2}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v3

    .line 934
    invoke-interface {v2}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v2

    invoke-interface {v2}, Lorg/apache/http/StatusLine;->getStatusCode()I

    if-eqz v3, :cond_0

    .line 936
    invoke-interface {v3}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v2

    .line 937
    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->converStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 940
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 943
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 949
    iget-object v2, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v2, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 951
    iget-object v2, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "KCwjCQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 953
    iget-object v2, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "IiIIGwodJA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    .line 954
    iget-object v2, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "OiglGwgbOjcMIA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 957
    iget-object v2, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 958
    iget-object v3, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "ICQ5Aw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 959
    iget-object v3, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "LT08JgAZMQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 960
    iget-object v3, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "PD84DggYMQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 962
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKPgQGJwEKKiYXGUlT"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TracePrint(Ljava/lang/String;)V

    .line 963
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKJRgiMRoWLRoNJQgDAhIN"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TracePrint(Ljava/lang/String;)V

    .line 964
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DyUyCwo2OxwzIQcQAgYAR2RVQEIlIjk7FQZ0VUU="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TracePrint(Ljava/lang/String;)V

    const-string v0, "Ew=="

    .line 965
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->CLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->CLong(Ljava/lang/String;)J

    move-result-wide v0

    cmp-long v4, v2, v0

    if-lez v4, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public CheckIsInsideDayWeek(Ljava/lang/String;)Z
    .locals 3

    .line 869
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->GetTodayWeekDay()I

    move-result v0

    if-eqz p1, :cond_0

    const-string v1, "qPXX"

    .line 872
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "qPfb"

    .line 873
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "qPXe"

    .line 874
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "qdbM"

    .line 875
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "qPfD"

    .line 876
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "qcj6"

    .line 877
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "eg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "qtry"

    .line 878
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ew=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 880
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, p1, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    return v1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public ChmodEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 93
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

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public DumpFreshUIXml()Ljava/lang/String;
    .locals 2

    .line 320
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, ""

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getSettingVisible()I

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const-string v0, "PiB3RQdUewwEMBRMBwYNBl4fRVgiKTgfPhAhBRVqDQ4HSUhBEkVbUDk5OAUAADsaRSAADhtJQQNTRFMeICI0CQ1bIwELIBoUNA0bCkIeSlwgbXFOQRc8BQogVVVdX05IVlFGUGMhOAsAGHsfDCoRDBw2ChJfQBxJISE="

    .line 323
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Execute(Ljava/lang/String;)Ljava/util/List;

    const-string v0, "Yyk2HABbOAcGJRlMHAAAA11HbVU5ICdGGRk4"

    .line 324
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->ReadDumpXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method public EncodeMD5(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    :try_start_0
    const-string v0, "AQli"

    .line 605
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 606
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, v1, v2, p1}, Ljava/security/MessageDigest;->update([BII)V

    .line 607
    new-instance p1, Ljava/math/BigInteger;

    const/4 v1, 0x1

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-direct {p1, v1, v0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p1

    .line 608
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x20

    if-ge v0, v1, :cond_0

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 613
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 p1, 0x0

    :cond_0
    return-object p1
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

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 111
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 112
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public FindXmlKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 217
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->XmlToTable(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 219
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, ""

    if-lez v0, :cond_3

    .line 221
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v2, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;

    .line 222
    iget-object v4, v3, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str1:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v3, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str2:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bg=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 223
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;

    .line 224
    iget v7, v5, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Index:I

    iget v8, v3, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Index:I

    if-ne v7, v8, :cond_1

    iget-object v7, v5, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str1:Ljava/lang/String;

    invoke-virtual {v7, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 225
    iget-object v2, v5, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str2:Ljava/lang/String;

    .line 226
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v1, v2

    :cond_3
    return-object v1
.end method

.method public FindXmlKeyA(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 239
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 242
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->XmlToTable(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 244
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 246
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;

    .line 247
    iget-object v3, v2, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str1:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str2:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bg=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 248
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;

    .line 249
    iget v6, v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Index:I

    iget v7, v2, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Index:I

    if-ne v6, v7, :cond_1

    iget-object v6, v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str1:Ljava/lang/String;

    invoke-virtual {v6, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 250
    iget-object v4, v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str2:Ljava/lang/String;

    .line 251
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 252
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public FindXmlNodePosByExactLabels(Ljava/lang/String;[Ljava/lang/String;)Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;
    .locals 13

    .line 329
    new-instance v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;-><init>(Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;)V

    if-eqz p1, :cond_e

    .line 330
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_e

    if-eqz p2, :cond_e

    array-length v1, p2

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const-string v1, "cCM4DAQoNjM7eihJVQ=="

    .line 334
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const-string v2, "ZBY2RRs1eTJVaUw8UUQzTBsNEBkXE3U1S112"

    .line 335
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 336
    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 338
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 339
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    const-string v3, "OD8iDQ=="

    .line 344
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 346
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    const-string v5, ""

    move-object v6, v5

    move-object v7, v6

    move-object v8, v7

    .line 347
    :cond_2
    :goto_1
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_7

    .line 348
    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x2

    .line 349
    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "OCgvHA=="

    .line 350
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 351
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_3
    const-string v11, "LyI5HAQaIEUBIQYA"

    .line 352
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 353
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_4
    const-string v11, "LiIiBgUH"

    .line 354
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 355
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_5
    const-string v11, "LyE+CwoVNgQA"

    .line 356
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 357
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_6
    const-string v11, "KSM2Cg0RMA=="

    .line 358
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 359
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_7
    const-string v1, "Kiw7GwQ="

    .line 363
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_0

    .line 368
    :cond_8
    array-length v1, p2

    const/4 v4, 0x0

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v1, :cond_a

    aget-object v11, p2, v9

    if-eqz v11, :cond_9

    .line 369
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_9

    .line 370
    invoke-virtual {v11, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_b

    invoke-virtual {v11, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_9

    goto :goto_3

    :cond_9
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_a
    const/4 v10, 0x0

    :cond_b
    :goto_3
    if-eqz v10, :cond_1

    .line 378
    invoke-virtual {p0, v5}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->GetPointFromUI(Ljava/lang/String;)Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;

    move-result-object v1

    .line 379
    iget v4, v1, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->x:I

    if-lez v4, :cond_1

    iget v4, v1, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->y:I

    if-lez v4, :cond_1

    .line 380
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    return-object v1

    .line 383
    :cond_c
    iget v3, v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->x:I

    if-lez v3, :cond_d

    iget v3, v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->y:I

    if-gtz v3, :cond_1

    :cond_d
    move-object v0, v1

    goto/16 :goto_0

    :cond_e
    :goto_4
    return-object v0
.end method

.method public GetButtonPos(Ljava/lang/String;)Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;
    .locals 4

    .line 299
    new-instance v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;-><init>(Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;)V

    const/4 v1, -0x1

    .line 300
    iput v1, v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->x:I

    .line 301
    iput v1, v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->y:I

    .line 306
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->GetUIXml()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PigkBxQGNw1ILRE="

    .line 307
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "LiIiBgUH"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v2, p1, v3}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->FindXmlKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    if-eq p1, v1, :cond_0

    .line 311
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->GetPointFromUI(Ljava/lang/String;)Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method public GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 1

    .line 775
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonArrayInt(Lorg/json/JSONArray;I)I
    .locals 1

    .line 782
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayInt(Lorg/json/JSONArray;I)I

    move-result p1

    return p1
.end method

.method public GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;
    .locals 1

    .line 779
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D
    .locals 1

    .line 790
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonDouble(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 1

    .line 797
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J
    .locals 1

    .line 800
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 772
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 787
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public GetMyVersionName()Ljava/lang/String;
    .locals 4

    .line 892
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 893
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 896
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 897
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 899
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x8

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Ew=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xe

    const/16 v3, 0x11

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 901
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public GetMyVersionNameFull()Ljava/lang/String;
    .locals 3

    .line 908
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 909
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 912
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 914
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 916
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public GetPointFromUI(Ljava/lang/String;)Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;
    .locals 9

    .line 268
    new-instance v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;-><init>(Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;)V

    const-string v1, ""

    const/4 v2, -0x1

    if-eq p1, v1, :cond_2

    const-string v3, "EREM"

    .line 275
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 276
    array-length v3, p1

    if-lez v3, :cond_2

    const/4 v3, 0x0

    .line 278
    aget-object v4, p1, v3

    const-string v5, "YA=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 279
    array-length v6, v4

    const/4 v7, 0x1

    if-lez v6, :cond_0

    .line 281
    aget-object v6, v4, v3

    const-string v8, "Fw=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TryParseInt(Ljava/lang/String;)I

    move-result v6

    .line 282
    aget-object v4, v4, v7

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TryParseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_0

    :cond_0
    const/4 v4, -0x1

    const/4 v6, -0x1

    .line 285
    :goto_0
    aget-object p1, p1, v7

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 286
    array-length v5, p1

    if-lez v5, :cond_1

    .line 288
    aget-object v2, p1, v3

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TryParseInt(Ljava/lang/String;)I

    move-result v2

    .line 289
    aget-object p1, p1, v7

    const-string v3, "EQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TryParseInt(Ljava/lang/String;)I

    move-result p1

    move v1, p1

    move p1, v2

    move v2, v6

    goto :goto_1

    :cond_1
    move v2, v6

    const/4 p1, -0x1

    const/4 v1, -0x1

    goto :goto_1

    :cond_2
    const/4 p1, -0x1

    const/4 v1, -0x1

    const/4 v4, -0x1

    :goto_1
    add-int/2addr v2, p1

    .line 293
    div-int/lit8 v2, v2, 0x2

    iput v2, v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->x:I

    add-int/2addr v4, v1

    .line 294
    div-int/lit8 v4, v4, 0x2

    iput v4, v0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$Point;->y:I

    return-object v0
.end method

.method public GetTodayWeekDay()I
    .locals 3

    .line 843
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const-string v1, "CwADQ1lOZFg="

    .line 844
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    const/4 v1, 0x7

    .line 846
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "fQ=="

    .line 847
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "fg=="

    .line 849
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const-string v1, "fw=="

    .line 851
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    goto :goto_0

    :cond_2
    const-string v1, "eA=="

    .line 853
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x3

    goto :goto_0

    :cond_3
    const-string v1, "eQ=="

    .line 855
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    goto :goto_0

    :cond_4
    const-string v1, "eg=="

    .line 857
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x5

    goto :goto_0

    :cond_5
    const-string v1, "ew=="

    .line 859
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v1, 0x6

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public GetUIXml()Ljava/lang/String;
    .locals 3

    const-string v0, "pdvcjcb/dC8AMCAqMwQC"

    .line 147
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TracePrint(Ljava/lang/String;)V

    .line 148
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getSettingVisible()I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "OSQ2HRUbOQkRKwdDDxwDFxIfVlA4LHgEDhc1BEozHA0PBhk4VkVfQWI1OgQ="

    .line 149
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Execute(Ljava/lang/String;)Ljava/util/List;

    const-string v0, "Yyk2HABbOAcGJRlMHAAAA11HbVU5ICdGGRk4"

    .line 150
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "e3pg"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->ReadDumpXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "pMjkjv3YvMDIodv5gsnv"

    .line 153
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TracePrint(Ljava/lang/String;)V

    const-string v0, ""

    :goto_0
    const-string v1, "qePbjunkdC8AMCAqMwQC"

    .line 156
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TracePrint(Ljava/lang/String;)V

    return-object v0
.end method

.method public GetURLByProxy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 722
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    const-string p1, "DyI5BgQXIAEKKg=="

    .line 723
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "BygyGEw1OAETIQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 727
    :try_start_0
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->createHttpClientByProxy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/http/impl/client/DefaultHttpClient;

    move-result-object p2

    .line 729
    invoke-interface {p2, v0}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object p2

    .line 730
    invoke-interface {p2}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object p3

    .line 731
    invoke-interface {p2}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object p2

    invoke-interface {p2}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result p2

    if-eqz p3, :cond_0

    .line 733
    invoke-interface {p3}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object p3

    .line 734
    invoke-virtual {p0, p3}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->converStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p4

    const-string p5, "Oyw5DxIcIQ=="

    .line 735
    invoke-static {p5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pOLgjtD2s+LTovXijMnvXQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "RqX434fF1o/e15P991Nk"

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p5, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 737
    :try_start_1
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p2

    move-object p4, p1

    move-object p1, p2

    .line 740
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    move-object p1, p4

    :cond_0
    return-object p1

    .line 745
    :goto_2
    throw p1
.end method

.method public HttpGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 671
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    const-string p1, "DyI5BgQXIAEKKg=="

    .line 672
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "BygyGEw1OAETIQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 674
    :try_start_0
    invoke-direct {p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->createHttpClient()Lorg/apache/http/client/HttpClient;

    move-result-object v1

    .line 675
    invoke-interface {v1, v0}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    .line 676
    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v1

    .line 677
    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v0

    if-eqz v1, :cond_0

    .line 679
    invoke-interface {v1}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v1

    .line 680
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->converStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Oyw5DxIcIQ=="

    .line 681
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pOLgjtD2s+LTovXijMnvXQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "RqX434fF1o/e15P991Nk"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 683
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v2, p1

    move-object p1, v0

    .line 686
    :goto_0
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    move-object p1, v2

    :cond_0
    return-object p1
.end method

.method public InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 539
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

    .line 542
    invoke-virtual {p2, p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public IntToStr(I)Ljava/lang/String;
    .locals 0

    .line 434
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public IsArray([Ljava/lang/Object;)Z
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public IsArray([Z)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 526
    instance-of p1, p1, [Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public IsJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 805
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->IsJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public IsModuleExist(ILjava/lang/String;)Ljava/lang/Boolean;
    .locals 4

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LywjSE4EJgcGaw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YyA2GBJUKEgCNhATS04="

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

    .line 121
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 122
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 124
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 126
    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-le v2, v3, :cond_0

    .line 127
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PigkHQ0AehsQJxYGGBojFFUK"

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->TracePrint(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 128
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    .line 132
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public LCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 550
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Left(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 574
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    const/4 v0, 0x0

    .line 576
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public Len(Ljava/lang/String;)I
    .locals 0

    if-eqz p1, :cond_0

    .line 585
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public Mid(Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    if-lez p2, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 559
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_1

    add-int/2addr p3, p2

    .line 561
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p3, v0, :cond_0

    .line 563
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 565
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method public Printf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 425
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Printf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    .line 429
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ReadDumpXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 161
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 165
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 167
    new-instance p1, Ljava/io/InputStreamReader;

    invoke-direct {p1, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 168
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 169
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_0

    .line 171
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 172
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStreamReader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 176
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 179
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 554
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Right(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 593
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 595
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public Round(DI)D
    .locals 0

    .line 460
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->round(DI)D

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p1

    :catch_0
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public SetClipText(Ljava/lang/String;)V
    .locals 2

    .line 831
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v0, :cond_0

    .line 832
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x5

    .line 833
    iput v1, v0, Landroid/os/Message;->what:I

    .line 834
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 835
    iget-object p1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public SetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    .line 794
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1, p2, p3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->SetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)V

    return-void
.end method

.method public ShowRedDot(Z)V
    .locals 3

    .line 981
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v0, :cond_1

    const-string v0, ""

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 984
    iget-boolean p1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->IsShowedRedDot:Z

    if-nez p1, :cond_1

    .line 985
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/4 v2, 0x6

    .line 986
    iput v2, p1, Landroid/os/Message;->what:I

    .line 987
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 988
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 989
    iput-boolean v1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->IsShowedRedDot:Z

    goto :goto_0

    .line 992
    :cond_0
    iget-boolean p1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->IsShowedRedDot:Z

    if-ne p1, v1, :cond_1

    .line 993
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x7

    .line 994
    iput v1, p1, Landroid/os/Message;->what:I

    .line 995
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 996
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->OFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/4 p1, 0x0

    .line 997
    iput-boolean p1, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->IsShowedRedDot:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public Sqr(D)D
    .locals 0

    .line 498
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public TracePrint(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public TryDecodeJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 769
    iget-object v0, p0, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public TryParseInt(Ljava/lang/String;)I
    .locals 0

    .line 137
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, -0x1

    return p1
.end method

.method public Val(Ljava/lang/String;)I
    .locals 0

    .line 503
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

.method public XmlToTable(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;",
            ">;"
        }
    .end annotation

    .line 183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 188
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-string v1, "cCM4DAQvClY4b1pcVQ=="

    .line 189
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 190
    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    const/4 v1, 0x1

    const/4 v2, 0x1

    .line 192
    :goto_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "ZBYJSDxffVVNHytDNkJH"

    .line 194
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 195
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 196
    :goto_1
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 197
    new-instance v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;-><init>(Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;)V

    .line 198
    iput v2, v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Index:I

    .line 200
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v5

    const-string v6, "cQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 201
    array-length v6, v5

    if-le v6, v1, :cond_0

    const/4 v6, 0x0

    .line 202
    aget-object v6, v5, v6

    iput-object v6, v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str1:Ljava/lang/String;

    .line 203
    aget-object v5, v5, v1

    iput-object v5, v4, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion$OutPutIntString;->Str2:Ljava/lang/String;

    .line 206
    :cond_0
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public converStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 757
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 758
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    .line 760
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 761
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 763
    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDeviceName()Ljava/lang/String;
    .locals 3

    .line 394
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 395
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 396
    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 397
    invoke-direct {p0, v1}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->capitalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 399
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->capitalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public round(DI)D
    .locals 1

    .line 809
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x4

    .line 810
    invoke-virtual {v0, p3, p1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    .line 811
    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method

.method public useHttpClientPost(Ljava/lang/String;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/NameValuePair;",
            ">;)V"
        }
    .end annotation

    .line 692
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    const-string p1, "DyI5BgQXIAEKKg=="

    .line 693
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "BygyGEw1OAETIQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/apache/http/client/methods/HttpPost;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    :try_start_0
    invoke-direct {p0}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->createHttpClient()Lorg/apache/http/client/HttpClient;

    move-result-object p1

    .line 698
    new-instance v1, Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    invoke-direct {v1, p2}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 699
    invoke-interface {p1, v0}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object p1

    .line 700
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object p2

    .line 701
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object p1

    invoke-interface {p1}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result p1

    if-eqz p2, :cond_0

    .line 703
    invoke-interface {p2}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object p2

    .line 704
    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/script/CScriptThreadOtherFucntion;->converStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Oyw5DxIcIQ=="

    .line 705
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pOLgjtD2s+LTovXijMnvXQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "RqX434fF1o/e15P991Nk"

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 709
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
