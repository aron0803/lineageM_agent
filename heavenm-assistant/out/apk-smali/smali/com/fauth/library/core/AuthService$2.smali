.class Lcom/fauth/library/core/AuthService$2;
.super Ljava/lang/Object;

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fauth/library/core/AuthService;->sendAuth(Ljava/lang/String;Lcom/fauth/library/core/AuthService$AuthCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fauth/library/core/AuthService;

.field final synthetic val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;


# direct methods
.method constructor <init>(Lcom/fauth/library/core/AuthService;Lcom/fauth/library/core/AuthService$AuthCallBack;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    iput-object p2, p0, Lcom/fauth/library/core/AuthService$2;->val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 0

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1}, Lcom/fauth/library/core/AuthService;->access$300(Lcom/fauth/library/core/AuthService;)I

    move-result p2

    div-int/lit8 p2, p2, 0x3

    add-int/lit8 p2, p2, -0x1e

    invoke-static {p1, p2}, Lcom/fauth/library/core/AuthService;->access$202(Lcom/fauth/library/core/AuthService;I)I

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;

    const-string p2, "\u9a57\u8b49\u9023\u63a5\u8d85\u6642\uff01"

    invoke-interface {p1, p2}, Lcom/fauth/library/core/AuthService$AuthCallBack;->onFailure(Ljava/lang/Object;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 6

    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AuthService"

    const-string v0, "resultStr"

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/fauth/library/utils/StringUtils;->isNotEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "{"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_7

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    const-class v5, Ljava/util/Map;

    invoke-virtual {v4, v3, v5}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/String;->length()I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    move-object v3, v2

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    if-eqz v3, :cond_6

    const-string p1, "data"

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v4}, Lcom/fauth/library/core/AuthService;->access$400(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v4}, Lcom/fauth/library/core/AuthService;->access$500(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fauth/library/utils/MD5Helper;->encrypt16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/fauth/library/utils/AesCBC;->getInstance()Lcom/fauth/library/utils/AesCBC;

    move-result-object v4

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "utf-8"

    iget-object v5, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v5}, Lcom/fauth/library/core/AuthService;->access$600(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, p1, v3, v0, v5}, Lcom/fauth/library/utils/AesCBC;->decrypt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    const-class v0, Lcom/fauth/library/entity/AuthResult;

    invoke-virtual {p2, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fauth/library/entity/AuthResult;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object v2, p1

    goto :goto_2

    :catch_2
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    if-nez v2, :cond_1

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;

    const-string p2, "\u9a57\u8b49\u6578\u64da\u683c\u5f0f\u5316\u5931\u65572\uff01"

    :goto_3
    invoke-interface {p1, p2}, Lcom/fauth/library/core/AuthService$AuthCallBack;->onFailure(Ljava/lang/Object;)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1, v2}, Lcom/fauth/library/core/AuthService;->access$702(Lcom/fauth/library/core/AuthService;Lcom/fauth/library/entity/AuthResult;)Lcom/fauth/library/entity/AuthResult;

    invoke-virtual {v2}, Lcom/fauth/library/entity/AuthResult;->getCode()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 p2, 0xc8

    if-eq p1, p2, :cond_3

    const/16 p2, 0x193

    const-string v0, ""

    if-eq p1, p2, :cond_2

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1, v0}, Lcom/fauth/library/core/AuthService;->access$902(Lcom/fauth/library/core/AuthService;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_4

    :cond_2
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1, v0}, Lcom/fauth/library/core/AuthService;->access$902(Lcom/fauth/library/core/AuthService;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1, v1}, Lcom/fauth/library/core/AuthService;->access$1002(Lcom/fauth/library/core/AuthService;I)I

    :goto_4
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;

    invoke-interface {p1, v2}, Lcom/fauth/library/core/AuthService$AuthCallBack;->onFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_3
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {}, Lcom/fauth/library/utils/Utils;->getTime()I

    move-result p2

    invoke-static {p1, p2}, Lcom/fauth/library/core/AuthService;->access$802(Lcom/fauth/library/core/AuthService;I)I

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-virtual {v2}, Lcom/fauth/library/entity/AuthResult;->getToken()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/fauth/library/core/AuthService;->access$902(Lcom/fauth/library/core/AuthService;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1}, Lcom/fauth/library/core/AuthService;->access$700(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/entity/AuthResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/fauth/library/entity/AuthResult;->getEndtime()Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "localCardEndTime"

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1}, Lcom/fauth/library/core/AuthService;->access$700(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/entity/AuthResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/fauth/library/entity/AuthResult;->getServertime()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1}, Lcom/fauth/library/core/AuthService;->access$800(Lcom/fauth/library/core/AuthService;)I

    move-result p1

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0}, Lcom/fauth/library/core/AuthService;->access$700(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/entity/AuthResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fauth/library/entity/AuthResult;->getServertime()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0}, Lcom/fauth/library/core/AuthService;->access$700(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/entity/AuthResult;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fauth/library/entity/AuthResult;->getEndtime()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, p1

    invoke-static {v0, v1}, Lcom/fauth/library/core/AuthService;->access$1002(Lcom/fauth/library/core/AuthService;I)I

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1}, Lcom/fauth/library/core/AuthService;->access$1100(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/utils/Preference;

    move-result-object p1

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0}, Lcom/fauth/library/core/AuthService;->access$1000(Lcom/fauth/library/core/AuthService;)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/fauth/library/utils/Preference;->putInt(Ljava/lang/String;I)V

    goto :goto_5

    :cond_4
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1}, Lcom/fauth/library/core/AuthService;->access$1000(Lcom/fauth/library/core/AuthService;)I

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {p1}, Lcom/fauth/library/core/AuthService;->access$1100(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/utils/Preference;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, p2, v1}, Lcom/fauth/library/utils/Preference;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p1, p2}, Lcom/fauth/library/core/AuthService;->access$1002(Lcom/fauth/library/core/AuthService;I)I

    :cond_5
    :goto_5
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;

    invoke-interface {p1, v2}, Lcom/fauth/library/core/AuthService$AuthCallBack;->onResponse(Lcom/fauth/library/entity/AuthResult;)V

    goto :goto_7

    :cond_6
    :goto_6
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;

    const-string p2, "\u9a57\u8b49\u6578\u64da\u683c\u5f0f\u5316\u5931\u6557\uff01"

    goto/16 :goto_3

    :cond_7
    iget-object p1, p0, Lcom/fauth/library/core/AuthService$2;->val$callBack:Lcom/fauth/library/core/AuthService$AuthCallBack;

    const-string p2, "\u9a57\u8b49\u8fd4\u56de\u6578\u64da\u7121\u6548\uff01"

    invoke-interface {p1, p2}, Lcom/fauth/library/core/AuthService$AuthCallBack;->onFailure(Ljava/lang/Object;)V

    :goto_7
    return-void
.end method
