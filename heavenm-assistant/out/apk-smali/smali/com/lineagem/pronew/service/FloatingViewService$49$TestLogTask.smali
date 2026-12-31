.class Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$49;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TestLogTask"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field Result:Lorg/json/JSONObject;

.field ResultArray:Lorg/json/JSONArray;

.field ResultStr:Ljava/lang/String;

.field TmpObjectList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field UINode:Lorg/json/JSONObject;

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$49;I)V
    .locals 0

    .line 7213
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 7207
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultStr:Ljava/lang/String;

    const/4 p1, 0x0

    .line 7208
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->Result:Lorg/json/JSONObject;

    .line 7209
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->UINode:Lorg/json/JSONObject;

    .line 7210
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultArray:Lorg/json/JSONArray;

    .line 7214
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$49$TestLogTask()V
    .locals 2

    .line 7256
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_testpage:Landroid/view/View;

    const v1, 0x7f08006c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/EditTextEx;

    const-string v1, ""

    .line 7257
    invoke-virtual {v0, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public synthetic lambda$run$1$FloatingViewService$49$TestLogTask()V
    .locals 4

    .line 7298
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->CalledElementID:I

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_1

    .line 7306
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "pOPXje7ivOvpofnmjeH+grivCA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_1

    .line 7313
    :sswitch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_testpage:Landroid/view/View;

    const v1, 0x7f08005c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/EditTextEx;

    .line 7314
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 7300
    :sswitch_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "Az0yBkEhHY7t1JDp9FM="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 7318
    :sswitch_3
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultArray:Lorg/json/JSONArray;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 7319
    :goto_0
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultArray:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 7320
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultArray:Lorg/json/JSONArray;

    invoke-virtual {v1, v2, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->UINode:Lorg/json/JSONObject;

    .line 7321
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->UINode:Lorg/json/JSONObject;

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->Encode(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 7309
    :sswitch_4
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "CDg6GEEnG47t1JDp9FM="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 7303
    :sswitch_5
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "DyE4GwRUASGDzOWG4fZU"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f080013 -> :sswitch_5
        0x7f080018 -> :sswitch_4
        0x7f08002c -> :sswitch_3
        0x7f08005a -> :sswitch_2
        0x7f080065 -> :sswitch_1
        0x7f08006b -> :sswitch_0
    .end sparse-switch
.end method

.method public run()V
    .locals 4

    .line 7218
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->GamePID:I

    .line 7222
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 7223
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->GamePID:I

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 7227
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_1

    .line 7283
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBagFromUI()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->TmpObjectList:Ljava/util/List;

    .line 7285
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 7286
    :goto_0
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->TmpObjectList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 7287
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->TmpObjectList:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 7272
    :sswitch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_testpage:Landroid/view/View;

    const v1, 0x7f080066

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/EditTextEx;

    .line 7273
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 7275
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SendRequestStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultStr:Ljava/lang/String;

    goto/16 :goto_1

    .line 7229
    :sswitch_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->OpenUILog()V

    goto/16 :goto_1

    .line 7262
    :sswitch_3
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_testpage:Landroid/view/View;

    const v1, 0x7f08006c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/EditTextEx;

    .line 7263
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 7264
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FindUITreeNode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->Result:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 7266
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->Result:Lorg/json/JSONObject;

    const-string v3, "Iy89"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetUIChild(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->ResultArray:Lorg/json/JSONArray;

    goto :goto_1

    .line 7233
    :sswitch_4
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GetAllUITextLog()V

    goto :goto_1

    .line 7248
    :sswitch_5
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "KCwjCU4YOwsEKA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "e3pg"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 7249
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->DumpGameSO()V

    goto :goto_1

    .line 7237
    :sswitch_6
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CopyContentFile()V

    goto :goto_1

    .line 7243
    :sswitch_7
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$49;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$49;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->CloseUILog()V

    goto :goto_1

    .line 7254
    :sswitch_8
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 7255
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$49$TestLogTask$ztqI6R9fCHydNUaYNM3j9J4mbqg;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$49$TestLogTask$ztqI6R9fCHydNUaYNM3j9J4mbqg;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 7295
    :cond_0
    :goto_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 7296
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$49$TestLogTask$X_pzyPkOHvJYgO2Ho6vgUG-vFoo;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$49$TestLogTask$X_pzyPkOHvJYgO2Ho6vgUG-vFoo;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$49$TestLogTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f080012 -> :sswitch_8
        0x7f080013 -> :sswitch_7
        0x7f080014 -> :sswitch_6
        0x7f080018 -> :sswitch_5
        0x7f08002a -> :sswitch_4
        0x7f08002c -> :sswitch_3
        0x7f08005a -> :sswitch_2
        0x7f080065 -> :sswitch_1
        0x7f08006b -> :sswitch_0
    .end sparse-switch
.end method
