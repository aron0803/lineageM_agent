.class public Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReadFileThread"
.end annotation


# instance fields
.field BotService:Lcom/lineagem/pronew/service/FloatingViewService;

.field ExecuteLib:Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 2247
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2244
    new-instance p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

    invoke-direct {p1}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->ExecuteLib:Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

    .line 2248
    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 2249
    iput-object p2, p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 2255
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "Hig2DDUVNgQA"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2256
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IsReadDataFinish:Z

    .line 2258
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "CCwjCQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIKhQSMisJJQYQRQMdCFw="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsBuffData(Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    .line 2261
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIPSg5NRgyKwcPD0cEFF1e"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsUIMapWorldData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->大陆数据:Ljava/util/List;

    .line 2262
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIPSg5NRgkNhACRQMdCFw="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsUIMapAreaData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->地图数据:Ljava/util/List;

    .line 2263
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIPAQGJgERKwcKDhpADUFfXA=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsTerritoriesData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Territories:Ljava/util/List;

    .line 2264
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIORQRJxxLLgYMBQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadQuestData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->QuestData:Ljava/util/List;

    .line 2265
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIIRUROSsJJQYQRQMdCFw="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadssItemData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->sItemData:Ljava/util/List;

    .line 2266
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIKhQSMisENhFNARoBCQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsBuffCardData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    .line 2267
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIKhQSMioKKgAQRQMdCFw="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsBuffBonusData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->BuffBonusData:Ljava/util/List;

    .line 2268
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIOwQGIg0XChQODkcEFF1e"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsServerNameData(Lorg/json/JSONArray;)Ljava/util/List;

    .line 2271
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ODoIORQRJxwkJwEKBAdADUFfXA=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadQuestActionData(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->主线数据:Ljava/util/List;

    .line 2273
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ASw+BjABMRsRDQEGBkcaH0Y="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->主线道具数据Str:Ljava/lang/String;

    .line 2274
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ASw8DS0dJxxLMA0X"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadMakeItemData(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->MakeItemData:Ljava/util/List;

    .line 2276
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ODoILAQHNywEMBQ8PwgHEFNeV0IpYz0bDho="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Str:Ljava/lang/String;

    .line 2282
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ODoIBgQDEA0WJzECHwgxM1NZRVAiKCQNTx4nBws="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadsNewDescData(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据:Lorg/json/JSONObject;

    .line 2287
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecodeArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->QuestActionData:Lorg/json/JSONArray;

    .line 2289
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "Hig2DDUVNgQAZDMKBQAdDw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2290
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IsReadDataFinish:Z

    return-void
.end method
