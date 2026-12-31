.class public Lcom/framework/starlib/core/CoreService;
.super Ljava/lang/Object;
.source "CoreService.java"


# static fields
.field public static final CLASS_NAME:Ljava/lang/String;

.field private static _key:Ljava/lang/String;

.field private static _pid:I

.field private static _port:I

.field private static _secret:Ljava/lang/String;

.field private static _token:Ljava/lang/String;

.field private static mServer:Ljava/net/ServerSocket;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    const-class v0, Lcom/framework/starlib/core/CoreService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/framework/starlib/core/CoreService;->CLASS_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static TickCount()J
    .locals 2

    .line 202
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static TracePrint(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private createSocket(I)V
    .locals 2

    .line 92
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 93
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 94
    new-instance v1, Lcom/framework/starlib/core/-$$Lambda$CoreService$5EZk7WsMSwXxvbU80pS0RzpSCCw;

    invoke-direct {v1, p0, p1}, Lcom/framework/starlib/core/-$$Lambda$CoreService$5EZk7WsMSwXxvbU80pS0RzpSCCw;-><init>(Lcom/framework/starlib/core/CoreService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 129
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method

.method public static largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 214
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "[+]"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/framework/starlib/core/CoreService;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 218
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    .line 56
    aget-object v0, p0, v0

    const/4 v1, 0x1

    .line 57
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/framework/starlib/core/CoreService;->_pid:I

    const/4 v2, 0x2

    .line 58
    aget-object v3, p0, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/framework/starlib/core/CoreService;->_port:I

    .line 60
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "var332="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",_pid="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, p0, v1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",_port="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p0, p0, v2

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/framework/starlib/core/CoreService;->TracePrint(Ljava/lang/String;)V

    .line 74
    invoke-static {}, Lcom/framework/starlib/core/CoreService;->TickCount()J

    .line 81
    new-instance p0, Lcom/framework/starlib/core/CoreService;

    invoke-direct {p0}, Lcom/framework/starlib/core/CoreService;-><init>()V

    sget v0, Lcom/framework/starlib/core/CoreService;->_port:I

    invoke-direct {p0, v0}, Lcom/framework/starlib/core/CoreService;->createSocket(I)V

    return-void
.end method

.method private processRequest(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 137
    const-class v0, Lcom/framework/starlib/core/Request/BaseRequest;

    invoke-static {p1, v0}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/core/Request/BaseRequest;

    const-string v1, "failed"

    if-eqz v0, :cond_7

    .line 145
    :try_start_0
    invoke-virtual {v0}, Lcom/framework/starlib/core/Request/BaseRequest;->getType()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    const-string v3, "success"

    if-eq v0, v2, :cond_6

    const/4 v4, 0x2

    if-eq v0, v4, :cond_5

    const/4 v4, 0x4

    if-eq v0, v4, :cond_4

    const/4 v4, 0x5

    if-eq v0, v4, :cond_3

    const/16 v4, 0xf

    if-eq v0, v4, :cond_2

    const/16 v4, 0x65

    if-eq v0, v4, :cond_1

    const/16 v4, 0xc8

    if-eq v0, v4, :cond_0

    .line 188
    :try_start_1
    new-instance p1, Lcom/framework/starlib/core/response/BaseResponse;

    invoke-direct {p1, v1}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 181
    :cond_0
    const-class v0, Lcom/framework/starlib/core/Request/SetResolutionRequest;

    invoke-static {p1, v0}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/Request/SetResolutionRequest;

    .line 182
    sput-boolean v2, Lcom/framework/starlib/core/ScreenService;->IsCloudPhone:Z

    .line 183
    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/SetResolutionRequest;->getX()I

    move-result v0

    sput v0, Lcom/framework/starlib/core/ScreenService;->PreSetResolutionX:I

    .line 184
    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/SetResolutionRequest;->getY()I

    move-result p1

    sput p1, Lcom/framework/starlib/core/ScreenService;->PreSetResolutionY:I

    .line 185
    new-instance p1, Lcom/framework/starlib/core/response/BaseResponse;

    invoke-direct {p1, v3}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 176
    :cond_1
    const-class v0, Lcom/framework/starlib/core/Request/TouchRequest;

    invoke-static {p1, v0}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/Request/TouchRequest;

    .line 177
    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/TouchRequest;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/TouchRequest;->getY()I

    move-result v2

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/TouchRequest;->getTime()I

    move-result p1

    invoke-static {v0, v2, p1}, Lcom/framework/starlib/core/Touchc;->a(III)V

    .line 178
    new-instance p1, Lcom/framework/starlib/core/response/BaseResponse;

    invoke-direct {p1, v3}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 171
    :cond_2
    const-class v0, Lcom/framework/starlib/core/Request/GetPixelColorRequest;

    invoke-static {p1, v0}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/Request/GetPixelColorRequest;

    .line 172
    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetPixelColorRequest;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetPixelColorRequest;->getY()I

    move-result p1

    invoke-static {v0, p1}, Lcom/framework/starlib/core/ScreenService;->getColor(II)Ljava/lang/String;

    move-result-object p1

    .line 173
    new-instance v0, Lcom/framework/starlib/core/response/StringResponse;

    invoke-direct {v0, v3, p1}, Lcom/framework/starlib/core/response/StringResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 165
    :cond_3
    const-class v0, Lcom/framework/starlib/core/Request/GetColorNumRequest;

    invoke-static {p1, v0}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/Request/GetColorNumRequest;

    .line 166
    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetColorNumRequest;->getX1()I

    move-result v4

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetColorNumRequest;->getY1()I

    move-result v5

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetColorNumRequest;->getX2()I

    move-result v6

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetColorNumRequest;->getY2()I

    move-result v7

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetColorNumRequest;->getColorStr()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/GetColorNumRequest;->getSimilarity()F

    move-result v9

    invoke-static/range {v4 .. v9}, Lcom/framework/starlib/core/ScreenService;->getColorNum(IIIILjava/lang/String;F)I

    move-result p1

    .line 167
    new-instance v0, Lcom/framework/starlib/core/response/IntegerResponse;

    invoke-direct {v0, v3, p1}, Lcom/framework/starlib/core/response/IntegerResponse;-><init>(Ljava/lang/String;I)V

    goto :goto_0

    .line 160
    :cond_4
    const-class v0, Lcom/framework/starlib/core/Request/CmpColorExRequest;

    invoke-static {p1, v0}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/Request/CmpColorExRequest;

    .line 161
    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/CmpColorExRequest;->getColorStr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/framework/starlib/core/Request/CmpColorExRequest;->getSimilarity()F

    move-result p1

    invoke-static {v0, p1}, Lcom/framework/starlib/core/ScreenService;->cmpColorEx(Ljava/lang/String;F)Z

    move-result p1

    .line 162
    new-instance v0, Lcom/framework/starlib/core/response/BooleanResponse;

    invoke-direct {v0, v3, p1}, Lcom/framework/starlib/core/response/BooleanResponse;-><init>(Ljava/lang/String;Z)V

    goto :goto_0

    .line 151
    :cond_5
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->RecycleBitmap()V

    .line 152
    new-instance p1, Lcom/framework/starlib/core/response/BaseResponse;

    invoke-direct {p1, v3}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    goto :goto_1

    .line 147
    :cond_6
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->captureScreen()Landroid/graphics/Bitmap;

    .line 148
    new-instance p1, Lcom/framework/starlib/core/response/BaseResponse;

    invoke-direct {p1, v3}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 191
    new-instance v0, Lcom/framework/starlib/core/response/BaseResponse;

    invoke-direct {v0, v1}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    .line 192
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    move-object p1, v0

    goto :goto_1

    .line 195
    :cond_7
    new-instance p1, Lcom/framework/starlib/core/response/BaseResponse;

    invoke-direct {p1, v1}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    .line 198
    :goto_1
    invoke-static {p1}, Lcom/framework/starlib/util/JsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public synthetic lambda$createSocket$0$CoreService(I)V
    .locals 8

    const-string v0, "--end--"

    .line 96
    :try_start_0
    new-instance v1, Ljava/net/ServerSocket;

    invoke-direct {v1, p1}, Ljava/net/ServerSocket;-><init>(I)V

    sput-object v1, Lcom/framework/starlib/core/CoreService;->mServer:Ljava/net/ServerSocket;

    .line 99
    :goto_0
    sget-object p1, Lcom/framework/starlib/core/CoreService;->mServer:Ljava/net/ServerSocket;

    invoke-virtual {p1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object p1

    .line 100
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 101
    new-instance v2, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 102
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v4, 0x400

    new-array v4, v4, [C

    .line 106
    :cond_0
    :goto_1
    invoke-virtual {v1, v4}, Ljava/io/BufferedReader;->read([C)I

    move-result v5

    if-gez v5, :cond_1

    .line 108
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V

    .line 109
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 110
    invoke-virtual {p1}, Ljava/net/Socket;->close()V

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    .line 114
    invoke-virtual {v3, v4, v6, v5}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 115
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_0

    .line 116
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 117
    invoke-virtual {v5, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 118
    invoke-direct {p0, v5}, Lcom/framework/starlib/core/CoreService;->processRequest(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 119
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 120
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    .line 121
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 126
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method
