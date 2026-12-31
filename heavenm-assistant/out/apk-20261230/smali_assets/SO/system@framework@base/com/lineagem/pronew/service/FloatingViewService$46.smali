.class Lcom/lineagem/pronew/service/FloatingViewService$46;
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
.field ControlList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 6850
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6853
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->ControlList:Ljava/util/List;

    return-void
.end method

.method private ReadSetting(Landroid/view/View;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;",
            ">;)V"
        }
    .end annotation

    .line 6953
    instance-of v0, p1, Lcom/framework/starlib/control/CheckBoxEx;

    if-eqz v0, :cond_1

    .line 6954
    check-cast p1, Lcom/framework/starlib/control/CheckBoxEx;

    .line 6956
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 6957
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 6958
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6959
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "DyUyCwo2OxA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6961
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 6962
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_0

    .line 6970
    :cond_1
    instance-of v0, p1, Lcom/framework/starlib/control/OptionBoxEx;

    if-eqz v0, :cond_3

    .line 6971
    check-cast p1, Lcom/framework/starlib/control/OptionBoxEx;

    .line 6973
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 6974
    invoke-virtual {p1}, Lcom/framework/starlib/control/OptionBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 6975
    invoke-virtual {p1}, Lcom/framework/starlib/control/OptionBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6976
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "Az0jAQ4aFgcd"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6977
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/framework/starlib/control/OptionBoxEx;->setChecked(Z)V

    .line 6978
    invoke-virtual {p1}, Lcom/framework/starlib/control/OptionBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_1

    .line 6985
    :cond_3
    instance-of v0, p1, Lcom/framework/starlib/control/EditTextEx;

    if-eqz v0, :cond_5

    .line 6986
    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 6989
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 6990
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "qenQjNrJvMbbodv5jvnjgJWA"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 6991
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 6992
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 6993
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "CSk+HDURLBw="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 6994
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 6995
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 7004
    :cond_5
    instance-of v0, p1, Lcom/framework/starlib/control/SpinnerEx;

    if-eqz v0, :cond_7

    .line 7005
    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 7007
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_6
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 7009
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "qsz1jcX5sczioM7ej9TjgI+e"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "pMr9jerhseDiovr4js3pg4mN16HB"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 7010
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 7011
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 7012
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "DyI6Cg42OxA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 7014
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$46;->CLng(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/framework/starlib/control/SpinnerEx;->setSelection(I)V

    .line 7015
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService$46;->CLng(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putInt(Ljava/lang/String;I)V

    goto :goto_3

    :cond_7
    return-void
.end method

.method private getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 7026
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 7027
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7028
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 7031
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7033
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    .line 7034
    :goto_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 7036
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 7038
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 7039
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7040
    invoke-direct {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService$46;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 7042
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public CLng(Ljava/lang/String;)I
    .locals 0

    .line 7050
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

.method public onClick(Landroid/view/View;)V
    .locals 12

    .line 6856
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 6858
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->ControlList:Ljava/util/List;

    .line 6859
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 6864
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v0, 0x7f080356

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/CheckBoxEx;

    .line 6865
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result p1

    const/4 v0, 0x0

    const v1, 0x7f080588

    const/4 v2, 0x1

    if-nez p1, :cond_0

    .line 6866
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 6867
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const-string p1, ""

    const/4 v3, 0x1

    .line 6872
    :goto_0
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v5, 0x7f080353

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/SpinnerEx;

    .line 6873
    invoke-virtual {v4}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    return-void

    .line 6876
    :cond_1
    invoke-virtual {v4}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 6877
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "GCww"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "F2YK"

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 6878
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "F2YKOgQVMDsAMAEKBQ4oDl5VCB4/KTQJExB7OAwnARYZDB1Ifn1hVDg5PgYGWwcNETAcDQxE"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "YjU6BA=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 6880
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Yz4zCwAGMEc1LRYXHhsLFB18f2IpOSMBDxN7OwAwAQoFDkM="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v9, "e3pg"

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 6883
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 6884
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v7, "bix1UkM="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v2, v5, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_2

    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v8, "bi91UkM="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v2, v5, v10}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_2

    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v10, "bi51UkM="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v2, v5, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_2

    .line 6885
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v11, "bgM2BQRWbko="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v5, v7, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 6886
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "bhkuGARWbko="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v5, v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 6887
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "bhs2BBQRdlJH"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v5, v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 6889
    :cond_2
    new-instance v6, Lcom/lineagem/pronew/service/FloatingViewService$46$1;

    invoke-direct {v6, p0}, Lcom/lineagem/pronew/service/FloatingViewService$46$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$46;)V

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService$46$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v6

    .line 6894
    :try_start_0
    new-instance v7, Lcom/google/gson/Gson;

    invoke-direct {v7}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v7, v5, v6}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 6896
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v7, 0x7f08035c

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/framework/starlib/control/CheckBoxEx;

    .line 6897
    invoke-virtual {v6, v0}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 6899
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetAllControl()Ljava/util/List;

    move-result-object v0

    .line 6902
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 6903
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 6904
    invoke-direct {p0, v7, v5}, Lcom/lineagem/pronew/service/FloatingViewService$46;->ReadSetting(Landroid/view/View;Ljava/util/List;)V

    goto :goto_1

    .line 6908
    :cond_4
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 6909
    iget-object v6, v5, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v7, "AiIgLggTPBwzLRAUIRoBCQ=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 6910
    iget-object v6, v5, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v7, "Bj44Bg=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 6911
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    iput-object v5, v6, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    .line 6912
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "AiIgLggTPBwzLRAUIRoBCXxfRXclKj8cNx0xHy83Gg0="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    goto :goto_2

    .line 6916
    :cond_6
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v5, "Yyk2HABbOAcGJRlMJyQ+FV12W1YkORoJEScxHBEtGwRFEQML"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 6917
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v5, "Yyk2HABbOAcGJRlM"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "AAAHGg4yPQ8NMDgCGzoLE0ZZXFZiNToE"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    invoke-virtual {v0, v5, v6, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6919
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v5, 0x7f0802fc

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 6920
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 6921
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    if-nez v3, :cond_7

    .line 6924
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/EditTextEx;

    .line 6925
    invoke-virtual {v0, p1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 6926
    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6929
    :cond_7
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0d005d

    invoke-virtual {v1, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "dg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 6931
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->access$000(Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 6933
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->TransferOldSetting()V

    .line 6935
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->RefreshViewPagerView()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 6939
    :catch_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$46;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "qsz1jd/dvMDIodv5js3fgaenCA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "YKX844jz2Y7z9JDn2YzD/9eyq9X38L/AzJH68g=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_3
    return-void
.end method
