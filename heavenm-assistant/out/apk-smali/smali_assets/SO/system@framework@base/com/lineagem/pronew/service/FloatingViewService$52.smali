.class Lcom/lineagem/pronew/service/FloatingViewService$52;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 8216
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 8223
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0803ac

    if-eq p1, v0, :cond_0

    goto/16 :goto_2

    .line 8230
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v0, 0x7f080582

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 8231
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8234
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8236
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8240
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v2, 0x7f0c0001

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadResFileStr(I)Ljava/lang/String;

    move-result-object v1

    .line 8241
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "bix1UkM="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v2, v5, v1, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v4, "bi91UkM="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v1, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "bi51UkM="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v5, v1, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    .line 8242
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "bgM2BQRWbko="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v1, v3, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8243
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "bhkuGARWbko="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8244
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "bhs2BBQRdlJH"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8246
    :cond_1
    new-instance v2, Lcom/lineagem/pronew/service/FloatingViewService$52$1;

    invoke-direct {v2, p0}, Lcom/lineagem/pronew/service/FloatingViewService$52$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$52;)V

    .line 8247
    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService$52$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    .line 8255
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v3, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 8258
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->GetAllControl()Ljava/util/List;

    move-result-object v2

    .line 8262
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 8263
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 8264
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v6, v4, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->access$100(Lcom/lineagem/pronew/service/FloatingViewService;Landroid/view/View;Ljava/util/List;)V

    goto :goto_0

    .line 8268
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 8269
    iget-object v3, v2, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v4, "AiIgLggTPBwzLRAUIRoBCQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 8270
    iget-object v3, v2, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v4, "Bj44Bg=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 8271
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    iput-object v2, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    .line 8272
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v3, "AiIgLggTPBwzLRAUIRoBCXxfRXclKj8cNx0xHy83Gg0="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    goto :goto_1

    .line 8276
    :cond_5
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "Yyk2HABbOAcGJRlMJyQ+FV12W1YkORoJEScxHBEtGwRFEQML"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "e3pg"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 8277
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v2, "Yyk2HABbOAcGJRlM"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "AAAHGg4yPQ8NMDgCGzoLE0ZZXFZiNToE"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 8279
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 8280
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v2, 0x7f080350

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    .line 8281
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 8283
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v2, 0x7f0802f9

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 8284
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 8287
    invoke-virtual {p1, v0}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 8288
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 8290
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v2, 0x7f0d005d

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "dgMyHw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 8292
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->access$000(Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 8293
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$52;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->RefreshViewPagerView()V

    :goto_2
    return-void
.end method
