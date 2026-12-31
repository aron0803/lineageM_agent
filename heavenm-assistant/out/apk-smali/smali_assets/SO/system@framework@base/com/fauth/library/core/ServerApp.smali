.class public Lcom/fauth/library/core/ServerApp;
.super Ljava/lang/Object;


# static fields
.field private static AUTH_BASE_URL:Ljava/lang/String; = null

.field public static CHECK_VERSION_URL:Ljava/lang/String; = null

.field private static GET_ANNOUNXEMENT_URL:Ljava/lang/String; = null

.field public static GET_DEFUALT_CONFIG_URL:Ljava/lang/String; = null

.field private static GET_ONLINE_DATA_URL:Ljava/lang/String; = null

.field public static GET_USER_CONFIG_LIST_URL:Ljava/lang/String; = null

.field public static GET_USER_CONFIG_URL:Ljava/lang/String; = null

.field public static SET_USER_CONFIG_URL:Ljava/lang/String; = null

.field private static final TAG:Ljava/lang/String; = "ServerApp"

.field private static instance:Lcom/fauth/library/core/ServerApp;

.field private static final mediaType:Lokhttp3/MediaType;


# instance fields
.field private aesIv:Ljava/lang/String;

.field private aesKey:Ljava/lang/String;

.field private appPreference:Lcom/fauth/library/utils/Preference;

.field private config_alias:Ljava/lang/String;

.field private config_user_code:Ljava/lang/String;

.field private config_value:Ljava/lang/String;

.field private initialized:Z

.field private mContext:Landroid/content/Context;

.field private okHttpClient:Lokhttp3/OkHttpClient;

.field private proxyIp:Ljava/lang/String;

.field private proxyPasswd:Ljava/lang/String;

.field private proxyPort:I

.field private proxyRadio:Z

.field private proxyUserName:Ljava/lang/String;

.field private token:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "application/x-www-form-urlencoded; charset=utf-8"

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/fauth/library/core/ServerApp;->mediaType:Lokhttp3/MediaType;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fauth/library/core/ServerApp;->initialized:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->token:Ljava/lang/String;

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->config_alias:Ljava/lang/String;

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->config_value:Ljava/lang/String;

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->config_user_code:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/fauth/library/core/ServerApp;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/ServerApp;->proxyUserName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/fauth/library/core/ServerApp;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/ServerApp;->proxyPasswd:Ljava/lang/String;

    return-object p0
.end method

.method public static getInstance()Lcom/fauth/library/core/ServerApp;
    .locals 2

    sget-object v0, Lcom/fauth/library/core/ServerApp;->instance:Lcom/fauth/library/core/ServerApp;

    if-nez v0, :cond_1

    const-class v0, Lcom/fauth/library/core/ServerApp;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/fauth/library/core/ServerApp;->instance:Lcom/fauth/library/core/ServerApp;

    if-nez v1, :cond_0

    new-instance v1, Lcom/fauth/library/core/ServerApp;

    invoke-direct {v1}, Lcom/fauth/library/core/ServerApp;-><init>()V

    sput-object v1, Lcom/fauth/library/core/ServerApp;->instance:Lcom/fauth/library/core/ServerApp;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/fauth/library/core/ServerApp;->instance:Lcom/fauth/library/core/ServerApp;

    return-object v0
.end method

.method private getPostData(Z)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "user_code"

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->config_user_code:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "alias"

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->config_alias:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "value"

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->config_value:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "token"

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->token:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    :try_start_1
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/fauth/library/utils/AesCBC;->getInstance()Lcom/fauth/library/utils/AesCBC;

    move-result-object p1

    const-string v2, "utf-8"

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->aesKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/fauth/library/core/ServerApp;->aesIv:Ljava/lang/String;

    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/fauth/library/utils/AesCBC;->encrypt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "+"

    const-string v2, "%2B"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "data="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method private sendGetDataNoCryptRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-boolean p2, p0, Lcom/fauth/library/core/ServerApp;->initialized:Z

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, Lokhttp3/Request$Builder;

    invoke-direct {p2}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {p2, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    iget-object p2, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    :try_start_0
    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_0
    return-object v0
.end method

.method private sendPostDataNoCryptRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lcom/fauth/library/core/ServerApp;->initialized:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    sget-object v0, Lcom/fauth/library/core/ServerApp;->mediaType:Lokhttp3/MediaType;

    invoke-static {v0, p2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    iget-object p2, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    :try_start_0
    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_0
    return-object v1
.end method

.method private sendRequest(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7

    const-string v0, "data"

    const-string v1, "}"

    const-string v2, "ServerApp"

    const-string v3, "SendRequest"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v3, p0, Lcom/fauth/library/core/ServerApp;->initialized:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    if-nez v3, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-direct {p0, p2}, Lcom/fauth/library/core/ServerApp;->getPostData(Z)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v5, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    sget-object v5, Lcom/fauth/library/core/ServerApp;->mediaType:Lokhttp3/MediaType;

    invoke-static {v5, v3}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v3

    invoke-virtual {p1, v3}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v3, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    :try_start_0
    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/fauth/library/utils/StringUtils;->isNotEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "{"

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    if-lez v3, :cond_5

    const/4 v3, 0x0

    :try_start_1
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/google/gson/Gson;

    invoke-direct {v5}, Lcom/google/gson/Gson;-><init>()V

    const-class v6, Ljava/util/Map;

    invoke-virtual {v5, v3, v6}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    :try_start_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/String;->length()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    move-object v3, v4

    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    if-eqz v3, :cond_4

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    if-nez p1, :cond_1

    goto :goto_3

    :cond_1
    if-eqz p2, :cond_2

    :try_start_4
    invoke-static {}, Lcom/fauth/library/utils/AesCBC;->getInstance()Lcom/fauth/library/utils/AesCBC;

    move-result-object p1

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "utf-8"

    iget-object v1, p0, Lcom/fauth/library/core/ServerApp;->aesKey:Ljava/lang/String;

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->aesIv:Ljava/lang/String;

    invoke-virtual {p1, p2, v0, v1, v3}, Lcom/fauth/library/utils/AesCBC;->decrypt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_2
    move-exception p1

    :try_start_5
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    move-object p1, v4

    :goto_2
    if-nez p1, :cond_3

    const-string p1, "\u6578\u64da\u683c\u5f0f\u5316\u5931\u65572\uff01"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4

    :cond_3
    return-object p1

    :cond_4
    :goto_3
    const-string p1, "\u6578\u64da\u683c\u5f0f\u5316\u5931\u6557\uff01"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4

    :cond_5
    const-string p1, "\u8fd4\u56de\u6578\u64da\u7121\u6548\uff01"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    return-object v4

    :catch_3
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_6
    :goto_4
    return-object v4
.end method


# virtual methods
.method public getAnnouncement()Ljava/lang/String;
    .locals 4

    const-string v0, "announcement_link"

    sget-object v1, Lcom/fauth/library/core/ServerApp;->GET_ANNOUNXEMENT_URL:Ljava/lang/String;

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/fauth/library/core/ServerApp;->sendGetDataNoCryptRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/fauth/library/core/ServerApp;->sendGetDataNoCryptRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v0

    :catch_0
    :cond_0
    return-object v2
.end method

.method public getDefualtConfig()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/fauth/library/core/ServerApp;->GET_DEFUALT_CONFIG_URL:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/fauth/library/core/ServerApp;->sendRequest(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOnlineData()Ljava/lang/String;
    .locals 6

    const-string v0, "onlinedata_link"

    const-string v1, ""

    invoke-static {}, Lcom/fauth/library/core/AuthService;->getInstance()Lcom/fauth/library/core/AuthService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fauth/library/core/AuthService;->getToken()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/fauth/library/core/ServerApp;->token:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v0, "ServerApp"

    const-string v1, "\u8acb\u5148\u7372\u53d6\u670d\u52d9\u7aefToken\uff01"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "token="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/fauth/library/core/ServerApp;->token:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/fauth/library/core/ServerApp;->GET_ONLINE_DATA_URL:Ljava/lang/String;

    invoke-direct {p0, v3, v2}, Lcom/fauth/library/core/ServerApp;->sendPostDataNoCryptRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/fauth/library/core/ServerApp;->sendGetDataNoCryptRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {}, Lcom/fauth/library/utils/AesCBC;->getInstance()Lcom/fauth/library/utils/AesCBC;

    move-result-object v2

    const-string v3, "utf-8"

    iget-object v4, p0, Lcom/fauth/library/core/ServerApp;->aesKey:Ljava/lang/String;

    iget-object v5, p0, Lcom/fauth/library/core/ServerApp;->aesIv:Ljava/lang/String;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/fauth/library/utils/AesCBC;->decrypt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_1
    :goto_0
    return-object v1
.end method

.method public getUserCode()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/fauth/library/core/ServerApp;->appPreference:Lcom/fauth/library/utils/Preference;

    const-string v1, "config_user_code"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/fauth/library/utils/Preference;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fauth/library/utils/MD5Helper;->encrypt16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/fauth/library/core/ServerApp;->appPreference:Lcom/fauth/library/utils/Preference;

    invoke-virtual {v2, v1, v0}, Lcom/fauth/library/utils/Preference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public getUserConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lcom/fauth/library/core/ServerApp;->config_user_code:Ljava/lang/String;

    iput-object p2, p0, Lcom/fauth/library/core/ServerApp;->config_alias:Ljava/lang/String;

    sget-object p1, Lcom/fauth/library/core/ServerApp;->GET_USER_CONFIG_URL:Ljava/lang/String;

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/fauth/library/core/ServerApp;->sendRequest(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const-string p1, "ServerApp"

    const-string p2, "\u53c3\u6578\u4e0d\u80fd\u70ba\u7a7a\uff01"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public getUserConfigList(Ljava/lang/String;)Ljava/util/List;
    .locals 3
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

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/fauth/library/core/ServerApp;->getUserCode()Ljava/lang/String;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/fauth/library/core/ServerApp;->config_user_code:Ljava/lang/String;

    sget-object p1, Lcom/fauth/library/core/ServerApp;->GET_USER_CONFIG_LIST_URL:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/fauth/library/core/ServerApp;->sendRequest(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "status"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v0, :cond_1

    const-string p1, "list"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    return-object v1
.end method

.method public init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/fauth/library/utils/Preference;

    invoke-direct {v0, p1}, Lcom/fauth/library/utils/Preference;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->appPreference:Lcom/fauth/library/utils/Preference;

    const-string v1, "FAPP"

    invoke-virtual {v0, v1}, Lcom/fauth/library/utils/Preference;->setPreferenceName(Ljava/lang/String;)V

    iput-object p3, p0, Lcom/fauth/library/core/ServerApp;->aesKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/fauth/library/core/ServerApp;->aesIv:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/index/auth"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/onlinedata"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->GET_ONLINE_DATA_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/announcement"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->GET_ANNOUNXEMENT_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/get_version_link"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->CHECK_VERSION_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/set_user_config"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->SET_USER_CONFIG_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/get_user_config"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->GET_USER_CONFIG_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/get_user_config_list"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->GET_USER_CONFIG_LIST_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/ServerApp;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/get_defualt_config"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/ServerApp;->GET_DEFUALT_CONFIG_URL:Ljava/lang/String;

    iput-object p1, p0, Lcom/fauth/library/core/ServerApp;->mContext:Landroid/content/Context;

    new-instance p1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {p1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p3, 0x1e

    invoke-virtual {p1, p3, p4, p2}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, p3, p4, p2}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, p3, p4, p2}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fauth/library/core/ServerApp;->initialized:Z

    return-void
.end method

.method public setProxy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/ServerApp;->proxyIp:Ljava/lang/String;

    iput p2, p0, Lcom/fauth/library/core/ServerApp;->proxyPort:I

    iput-object p3, p0, Lcom/fauth/library/core/ServerApp;->proxyUserName:Ljava/lang/String;

    iput-object p4, p0, Lcom/fauth/library/core/ServerApp;->proxyPasswd:Ljava/lang/String;

    return-void
.end method

.method public setProxyRadio(Z)V
    .locals 7

    const-wide/16 v0, 0x1e

    if-eqz p1, :cond_1

    iget-object v2, p0, Lcom/fauth/library/core/ServerApp;->proxyIp:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "ServerApp"

    const-string v3, "proxyIp is empty"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    :cond_0
    new-instance v2, Ljava/net/Proxy;

    sget-object v3, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v4, Ljava/net/InetSocketAddress;

    iget-object v5, p0, Lcom/fauth/library/core/ServerApp;->proxyIp:Ljava/lang/String;

    iget v6, p0, Lcom/fauth/library/core/ServerApp;->proxyPort:I

    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {v2, v3, v4}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    new-instance v3, Lcom/fauth/library/core/ServerApp$1;

    invoke-direct {v3, p0}, Lcom/fauth/library/core/ServerApp$1;-><init>(Lcom/fauth/library/core/ServerApp;)V

    new-instance v4, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v4}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v0, v1, v5}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v4

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v0, v1, v5}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v4

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v0, v1, v5}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->proxy(Ljava/net/Proxy;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Lokhttp3/OkHttpClient$Builder;->proxyAuthenticator(Lokhttp3/Authenticator;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    goto :goto_0

    :cond_1
    new-instance v2, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v2}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v2

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1, v3}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v2

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->okHttpClient:Lokhttp3/OkHttpClient;

    iput-boolean p1, p0, Lcom/fauth/library/core/ServerApp;->proxyRadio:Z

    return-void
.end method

.method public setUserConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->config_user_code:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/fauth/library/core/ServerApp;->getUserCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fauth/library/core/ServerApp;->config_user_code:Ljava/lang/String;

    iput-object p2, p0, Lcom/fauth/library/core/ServerApp;->config_value:Ljava/lang/String;

    iput-object p1, p0, Lcom/fauth/library/core/ServerApp;->config_alias:Ljava/lang/String;

    sget-object p1, Lcom/fauth/library/core/ServerApp;->SET_USER_CONFIG_URL:Ljava/lang/String;

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/fauth/library/core/ServerApp;->sendRequest(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
