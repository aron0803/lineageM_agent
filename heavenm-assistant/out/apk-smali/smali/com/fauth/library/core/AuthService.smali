.class public Lcom/fauth/library/core/AuthService;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;,
        Lcom/fauth/library/core/AuthService$AuthCallBack;
    }
.end annotation


# static fields
.field private static AUTH_BASE_URL:Ljava/lang/String; = null

.field private static AUTH_LOGIN_URL:Ljava/lang/String; = null

.field public static CHECK_VERSION_URL:Ljava/lang/String; = null

.field private static final TAG:Ljava/lang/String; = "AuthService"

.field private static instance:Lcom/fauth/library/core/AuthService;

.field private static final mediaType:Lokhttp3/MediaType;


# instance fields
.field private HEARTBEAT_TIME:I

.field private aesIv:Ljava/lang/String;

.field private aesKey:Ljava/lang/String;

.field private appPreference:Lcom/fauth/library/utils/Preference;

.field private authResult:Lcom/fauth/library/entity/AuthResult;

.field private consoleCard:Ljava/lang/String;

.field private devId:Ljava/lang/String;

.field private heartDt:I

.field private heartbeat:Z

.field private heartbeatCallBack:Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;

.field private heartbeatDt:I

.field private heartbeatRb:Ljava/lang/Runnable;

.field private initialized:Z

.field private lastAuthTime:I

.field private localCardEndTime:I

.field private mCard:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private okHttpClient:Lokhttp3/OkHttpClient;

.field private proxyIp:Ljava/lang/String;

.field private proxyPasswd:Ljava/lang/String;

.field private proxyPort:I

.field private proxyRadio:Z

.field private proxyUserName:Ljava/lang/String;

.field private timeStr:Ljava/lang/String;

.field private token:Ljava/lang/String;

.field private version:Ljava/lang/String;

.field private winId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "application/x-www-form-urlencoded; charset=utf-8"

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/fauth/library/core/AuthService;->mediaType:Lokhttp3/MediaType;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->token:Ljava/lang/String;

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->mCard:Ljava/lang/String;

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->timeStr:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/fauth/library/core/AuthService;->lastAuthTime:I

    const/16 v1, 0x384

    iput v1, p0, Lcom/fauth/library/core/AuthService;->HEARTBEAT_TIME:I

    iput v0, p0, Lcom/fauth/library/core/AuthService;->heartbeatDt:I

    iput-boolean v0, p0, Lcom/fauth/library/core/AuthService;->heartbeat:Z

    iput-boolean v0, p0, Lcom/fauth/library/core/AuthService;->initialized:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/fauth/library/core/AuthService;->okHttpClient:Lokhttp3/OkHttpClient;

    iput v0, p0, Lcom/fauth/library/core/AuthService;->heartDt:I

    return-void
.end method

.method private SubStingLeft(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method static synthetic access$000(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->proxyUserName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->proxyPasswd:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/fauth/library/core/AuthService;)I
    .locals 0

    iget p0, p0, Lcom/fauth/library/core/AuthService;->localCardEndTime:I

    return p0
.end method

.method static synthetic access$1002(Lcom/fauth/library/core/AuthService;I)I
    .locals 0

    iput p1, p0, Lcom/fauth/library/core/AuthService;->localCardEndTime:I

    return p1
.end method

.method static synthetic access$1100(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/utils/Preference;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->appPreference:Lcom/fauth/library/utils/Preference;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/fauth/library/core/AuthService;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/fauth/library/core/AuthService;->heartbeat:Z

    return p0
.end method

.method static synthetic access$1202(Lcom/fauth/library/core/AuthService;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/fauth/library/core/AuthService;->heartbeat:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->mCard:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/fauth/library/core/AuthService;)I
    .locals 0

    iget p0, p0, Lcom/fauth/library/core/AuthService;->heartbeatDt:I

    return p0
.end method

.method static synthetic access$1402(Lcom/fauth/library/core/AuthService;I)I
    .locals 0

    iput p1, p0, Lcom/fauth/library/core/AuthService;->heartbeatDt:I

    return p1
.end method

.method static synthetic access$1500(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->heartbeatCallBack:Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;

    return-object p0
.end method

.method static synthetic access$202(Lcom/fauth/library/core/AuthService;I)I
    .locals 0

    iput p1, p0, Lcom/fauth/library/core/AuthService;->heartDt:I

    return p1
.end method

.method static synthetic access$204(Lcom/fauth/library/core/AuthService;)I
    .locals 1

    iget v0, p0, Lcom/fauth/library/core/AuthService;->heartDt:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/fauth/library/core/AuthService;->heartDt:I

    return v0
.end method

.method static synthetic access$300(Lcom/fauth/library/core/AuthService;)I
    .locals 0

    iget p0, p0, Lcom/fauth/library/core/AuthService;->HEARTBEAT_TIME:I

    return p0
.end method

.method static synthetic access$400(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->timeStr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->devId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/fauth/library/core/AuthService;->aesIv:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/entity/AuthResult;
    .locals 3

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->authResult:Lcom/fauth/library/entity/AuthResult;

    if-eqz v0, :cond_ok

    new-instance v0, Lcom/fauth/library/entity/AuthResult;

    invoke-direct {v0}, Lcom/fauth/library/entity/AuthResult;-><init>()V

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fauth/library/entity/AuthResult;->setStatus(Ljava/lang/Integer;)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fauth/library/entity/AuthResult;->setCode(Ljava/lang/Integer;)V

    const v1, 300000000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fauth/library/entity/AuthResult;->setEndtime(Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/fauth/library/entity/AuthResult;->setRemainingtimes(Ljava/lang/Integer;)V

    invoke-static {}, Lcom/fauth/library/utils/Utils;->getTime()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fauth/library/entity/AuthResult;->setServertime(Ljava/lang/Integer;)V

    const-string v1, "crack"

    invoke-virtual {v0, v1}, Lcom/fauth/library/entity/AuthResult;->setToken(Ljava/lang/String;)V

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/fauth/library/entity/AuthResult;->setMsg(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->authResult:Lcom/fauth/library/entity/AuthResult;

    :cond_ok
    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->authResult:Lcom/fauth/library/entity/AuthResult;

    return-object v0
.end method

.method static synthetic access$702(Lcom/fauth/library/core/AuthService;Lcom/fauth/library/entity/AuthResult;)Lcom/fauth/library/entity/AuthResult;
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->authResult:Lcom/fauth/library/entity/AuthResult;

    return-object p1
.end method

.method static synthetic access$800(Lcom/fauth/library/core/AuthService;)I
    .locals 0

    iget p0, p0, Lcom/fauth/library/core/AuthService;->lastAuthTime:I

    return p0
.end method

.method static synthetic access$802(Lcom/fauth/library/core/AuthService;I)I
    .locals 0

    iput p1, p0, Lcom/fauth/library/core/AuthService;->lastAuthTime:I

    return p1
.end method

.method static synthetic access$902(Lcom/fauth/library/core/AuthService;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->token:Ljava/lang/String;

    return-object p1
.end method

.method private getDeviceId(Landroid/content/Context;)Ljava/lang/String;
    .locals 9

    const-string v0, "wifi"

    const-string v1, "id"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_0
    const-string v3, "android.os.SystemProperties"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "get"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "ro.serialno"

    aput-object v6, v5, v8

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "serialno"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "35"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->HOST:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->ID:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->TAGS:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->USER:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "m_szDevIDShort"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "getDeviceId : "

    if-nez v4, :cond_2

    :try_start_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimSerialNumber()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v0, "sn"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "imei"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    invoke-direct {p0, p1}, Lcom/fauth/library/core/AuthService;->getUUID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/fauth/library/core/AuthService;->getUUID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance()Lcom/fauth/library/core/AuthService;
    .locals 2

    sget-object v0, Lcom/fauth/library/core/AuthService;->instance:Lcom/fauth/library/core/AuthService;

    if-nez v0, :cond_1

    const-class v0, Lcom/fauth/library/core/AuthService;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/fauth/library/core/AuthService;->instance:Lcom/fauth/library/core/AuthService;

    if-nez v1, :cond_0

    new-instance v1, Lcom/fauth/library/core/AuthService;

    invoke-direct {v1}, Lcom/fauth/library/core/AuthService;-><init>()V

    sput-object v1, Lcom/fauth/library/core/AuthService;->instance:Lcom/fauth/library/core/AuthService;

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
    sget-object v0, Lcom/fauth/library/core/AuthService;->instance:Lcom/fauth/library/core/AuthService;

    return-object v0
.end method

.method private getPostData(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, ""

    iget-object v1, p0, Lcom/fauth/library/core/AuthService;->winId:Ljava/lang/String;

    iget-object v2, p0, Lcom/fauth/library/core/AuthService;->devId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/fauth/library/core/AuthService;->timeStr:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/fauth/library/core/AuthService;->timeStr:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/fauth/library/utils/MD5Helper;->encrypt16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v5, "dev"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "win"

    invoke-virtual {v4, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "card"

    const/16 v2, 0x14

    invoke-direct {p0, p1, v2}, Lcom/fauth/library/core/AuthService;->SubStingLeft(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "time"

    iget-object v1, p0, Lcom/fauth/library/core/AuthService;->timeStr:Ljava/lang/String;

    invoke-virtual {v4, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "signature"

    invoke-virtual {v4, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "version"

    iget-object v1, p0, Lcom/fauth/library/core/AuthService;->version:Ljava/lang/String;

    invoke-virtual {v4, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "skipDev"

    const/4 v1, 0x1

    invoke-virtual {v4, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "token"

    iget-object v1, p0, Lcom/fauth/library/core/AuthService;->token:Ljava/lang/String;

    invoke-virtual {v4, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "password"

    invoke-virtual {v4, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    :try_start_1
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "AuthService"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/fauth/library/utils/AesCBC;->getInstance()Lcom/fauth/library/utils/AesCBC;

    move-result-object v1

    const-string v2, "utf-8"

    iget-object v3, p0, Lcom/fauth/library/core/AuthService;->aesKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/fauth/library/core/AuthService;->aesIv:Ljava/lang/String;

    invoke-virtual {v1, p1, v2, v3, v4}, Lcom/fauth/library/utils/AesCBC;->encrypt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "+"

    const-string v2, "%2B"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method private getUUID(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    iget-object p1, p0, Lcom/fauth/library/core/AuthService;->appPreference:Lcom/fauth/library/utils/Preference;

    const-string v0, "uuid"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/fauth/library/utils/Preference;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/fauth/library/core/AuthService;->appPreference:Lcom/fauth/library/utils/Preference;

    invoke-virtual {v1, v0, p1}, Lcom/fauth/library/utils/Preference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUUID : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AuthService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method


# virtual methods
.method public getAuthResult()Lcom/fauth/library/entity/AuthResult;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->authResult:Lcom/fauth/library/entity/AuthResult;

    return-object v0
.end method

.method public getCard()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->mCard:Ljava/lang/String;

    return-object v0
.end method

.method public getCardEndTimeStr()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/util/Date;

    iget v1, p0, Lcom/fauth/library/core/AuthService;->localCardEndTime:I

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    const-string v1, "yyyy-MM-dd HH:mm"

    invoke-static {v0, v1}, Lcom/fauth/library/utils/DateUtil;->dateToString(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCardMinutesOfTwo()J
    .locals 5

    new-instance v0, Ljava/util/Date;

    iget v1, p0, Lcom/fauth/library/core/AuthService;->localCardEndTime:I

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-static {}, Lcom/fauth/library/utils/DateUtil;->getNowDate()Ljava/util/Date;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fauth/library/utils/DateUtil;->minutesOfTwo(Ljava/util/Date;Ljava/util/Date;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCardMinutesOfTwoStr()Ljava/lang/String;
    .locals 10

    invoke-virtual {p0}, Lcom/fauth/library/core/AuthService;->getCardMinutesOfTwo()J

    move-result-wide v0

    const-string v2, "\u5206\u9418"

    const-wide/16 v3, 0x3c

    cmp-long v5, v0, v3

    if-gez v5, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-wide/16 v5, 0x5a0

    const-string v7, "\u5c0f\u6642"

    cmp-long v8, v0, v5

    if-ltz v8, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr v0, v3

    const-wide/16 v3, 0x18

    div-long v5, v0, v3

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u5929"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    div-long v8, v0, v3

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDevId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->devId:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorMsg(I)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->mContext:Landroid/content/Context;

    sget v1, Lcom/fauth/library/R$raw;->auth_error_msg:I

    invoke-static {v0, v1}, Lcom/fauth/library/utils/FileUtils;->readTextFromRaw(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->token:Ljava/lang/String;

    return-object v0
.end method

.method public init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/fauth/library/utils/Preference;

    invoke-direct {v0, p1}, Lcom/fauth/library/utils/Preference;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->appPreference:Lcom/fauth/library/utils/Preference;

    const-string v1, "FAUTH"

    invoke-virtual {v0, v1}, Lcom/fauth/library/utils/Preference;->setPreferenceName(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/fauth/library/core/AuthService;->getDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/fauth/library/utils/MD5Helper;->encrypt16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_0
    iput-object p2, p0, Lcom/fauth/library/core/AuthService;->winId:Ljava/lang/String;

    invoke-static {p3}, Lcom/fauth/library/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/fauth/library/core/AuthService;->winId:Ljava/lang/String;

    iput-object p2, p0, Lcom/fauth/library/core/AuthService;->devId:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iput-object p3, p0, Lcom/fauth/library/core/AuthService;->devId:Ljava/lang/String;

    :goto_0
    if-eqz p5, :cond_2

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-lez p2, :cond_2

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p0, Lcom/fauth/library/core/AuthService;->HEARTBEAT_TIME:I

    :cond_2
    invoke-static {p6}, Lcom/fauth/library/utils/StringUtils;->isNotEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    iput-object p6, p0, Lcom/fauth/library/core/AuthService;->version:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string p2, "1.0"

    iput-object p2, p0, Lcom/fauth/library/core/AuthService;->version:Ljava/lang/String;

    :goto_1
    iput-object p7, p0, Lcom/fauth/library/core/AuthService;->aesKey:Ljava/lang/String;

    iput-object p8, p0, Lcom/fauth/library/core/AuthService;->aesIv:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/index/auth"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/AuthService;->AUTH_BASE_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/AuthService;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/pass"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/AuthService;->AUTH_LOGIN_URL:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/fauth/library/core/AuthService;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/get_version_link"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fauth/library/core/AuthService;->CHECK_VERSION_URL:Ljava/lang/String;

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->mContext:Landroid/content/Context;

    new-instance p1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {p1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p3, 0x14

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

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->okHttpClient:Lokhttp3/OkHttpClient;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fauth/library/core/AuthService;->initialized:Z

    return-void
.end method

.method public isAuth()Z
    .locals 2

    iget-boolean v0, p0, Lcom/fauth/library/core/AuthService;->initialized:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/fauth/library/utils/Utils;->getTime()I

    move-result v0

    iget v1, p0, Lcom/fauth/library/core/AuthService;->localCardEndTime:I

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->token:Ljava/lang/String;

    invoke-static {v0}, Lcom/fauth/library/utils/StringUtils;->isNotEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/fauth/library/core/AuthService;->HEARTBEAT_TIME:I

    iget v1, p0, Lcom/fauth/library/core/AuthService;->heartbeatDt:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public sendAuth(Ljava/lang/String;Lcom/fauth/library/core/AuthService$AuthCallBack;)V
    .locals 2

    const-string v0, "AuthService"

    const-string v1, "SendAuth"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v1, p0, Lcom/fauth/library/core/AuthService;->initialized:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/fauth/library/core/AuthService;->okHttpClient:Lokhttp3/OkHttpClient;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/fauth/library/core/AuthService;->mCard:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "lastcard clear token"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->token:Ljava/lang/String;

    :cond_1
    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->mCard:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/fauth/library/core/AuthService;->getPostData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    sget-object v1, Lcom/fauth/library/core/AuthService;->AUTH_LOGIN_URL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v1, Lcom/fauth/library/core/AuthService;->mediaType:Lokhttp3/MediaType;

    invoke-static {v1, p1}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object p1

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->okHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance v0, Lcom/fauth/library/core/AuthService$2;

    invoke-direct {v0, p0, p2}, Lcom/fauth/library/core/AuthService$2;-><init>(Lcom/fauth/library/core/AuthService;Lcom/fauth/library/core/AuthService$AuthCallBack;)V

    invoke-interface {p1, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setAuthResult(Lcom/fauth/library/entity/AuthResult;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->authResult:Lcom/fauth/library/entity/AuthResult;

    return-void
.end method

.method public setBaseUrl(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/index/auth"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/fauth/library/core/AuthService;->AUTH_BASE_URL:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/fauth/library/core/AuthService;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/pass"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/fauth/library/core/AuthService;->AUTH_LOGIN_URL:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/fauth/library/core/AuthService;->AUTH_BASE_URL:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/get_version_link"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/fauth/library/core/AuthService;->CHECK_VERSION_URL:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setDevId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->devId:Ljava/lang/String;

    return-void
.end method

.method public setProxy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->proxyIp:Ljava/lang/String;

    iput p2, p0, Lcom/fauth/library/core/AuthService;->proxyPort:I

    iput-object p3, p0, Lcom/fauth/library/core/AuthService;->proxyUserName:Ljava/lang/String;

    iput-object p4, p0, Lcom/fauth/library/core/AuthService;->proxyPasswd:Ljava/lang/String;

    return-void
.end method

.method public setProxyRadio(Z)V
    .locals 7

    const-wide/16 v0, 0x14

    if-eqz p1, :cond_1

    iget-object v2, p0, Lcom/fauth/library/core/AuthService;->proxyIp:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "AuthService"

    const-string v3, "proxyIp is empty"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    :cond_0
    new-instance v2, Ljava/net/Proxy;

    sget-object v3, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v4, Ljava/net/InetSocketAddress;

    iget-object v5, p0, Lcom/fauth/library/core/AuthService;->proxyIp:Ljava/lang/String;

    iget v6, p0, Lcom/fauth/library/core/AuthService;->proxyPort:I

    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {v2, v3, v4}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    new-instance v3, Lcom/fauth/library/core/AuthService$1;

    invoke-direct {v3, p0}, Lcom/fauth/library/core/AuthService$1;-><init>(Lcom/fauth/library/core/AuthService;)V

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

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->okHttpClient:Lokhttp3/OkHttpClient;

    iput-boolean p1, p0, Lcom/fauth/library/core/AuthService;->proxyRadio:Z

    return-void
.end method

.method public declared-synchronized startHeartbeat(Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/fauth/library/core/AuthService;->heartbeat:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->heartbeatCallBack:Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/fauth/library/core/AuthService;->heartbeat:Z

    const/16 p1, 0x64

    iput p1, p0, Lcom/fauth/library/core/AuthService;->heartDt:I

    iget-object p1, p0, Lcom/fauth/library/core/AuthService;->heartbeatRb:Ljava/lang/Runnable;

    if-nez p1, :cond_1

    new-instance p1, Lcom/fauth/library/core/AuthService$3;

    invoke-direct {p1, p0}, Lcom/fauth/library/core/AuthService$3;-><init>(Lcom/fauth/library/core/AuthService;)V

    iput-object p1, p0, Lcom/fauth/library/core/AuthService;->heartbeatRb:Ljava/lang/Runnable;

    :cond_1
    new-instance p1, Ljava/lang/Thread;

    iget-object v0, p0, Lcom/fauth/library/core/AuthService;->heartbeatRb:Ljava/lang/Runnable;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stopHearbeat()V
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, ""

    iput-object v0, p0, Lcom/fauth/library/core/AuthService;->token:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fauth/library/core/AuthService;->heartbeat:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
