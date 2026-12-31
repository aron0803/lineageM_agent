.class public Lcom/framework/starlib/control/EditTextEx;
.super Landroidx/appcompat/widget/AppCompatEditText;
.source "EditTextEx.java"

# interfaces
.implements Lcom/framework/starlib/BotControl;


# instance fields
.field private mDefaultValue:Ljava/lang/String;

.field private mUniqueKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 18
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;)V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mDefaultValue:Ljava/lang/String;

    const/4 v0, 0x0

    .line 19
    check-cast v0, Landroid/util/AttributeSet;

    invoke-direct {p0, p1, v0}, Lcom/framework/starlib/control/EditTextEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x101006e

    .line 23
    invoke-direct {p0, p1, p2, v0}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mDefaultValue:Ljava/lang/String;

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/control/EditTextEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 14
    iput-object p3, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    .line 15
    iput-object p3, p0, Lcom/framework/starlib/control/EditTextEx;->mDefaultValue:Ljava/lang/String;

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/control/EditTextEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 34
    sget-object v0, Lcom/framework/starlib/R$styleable;->EditTextEx:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 35
    sget p2, Lcom/framework/starlib/R$styleable;->EditTextEx_uniqueKey:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    .line 36
    sget p2, Lcom/framework/starlib/R$styleable;->EditTextEx_defaultText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/framework/starlib/control/EditTextEx;->mDefaultValue:Ljava/lang/String;

    .line 37
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 38
    iget-object p1, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    iget-object p2, p0, Lcom/framework/starlib/control/EditTextEx;->mDefaultValue:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/framework/starlib/SettingPreference;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getDefaultText()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mDefaultValue:Ljava/lang/String;

    return-object v0
.end method

.method public getUniqueKey()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    return-object v0
.end method

.method public load()V
    .locals 2

    .line 58
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/framework/starlib/control/EditTextEx;->mDefaultValue:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public save()V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/framework/starlib/control/EditTextEx;->mUniqueKey:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
