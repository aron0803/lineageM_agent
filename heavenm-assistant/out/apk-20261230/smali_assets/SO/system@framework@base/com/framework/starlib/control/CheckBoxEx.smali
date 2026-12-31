.class public Lcom/framework/starlib/control/CheckBoxEx;
.super Landroidx/appcompat/widget/AppCompatCheckBox;
.source "CheckBoxEx.java"

# interfaces
.implements Lcom/framework/starlib/BotControl;


# instance fields
.field private mDefaultValue:Z

.field private mUniqueKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 20
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;)V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mDefaultValue:Z

    const/4 v0, 0x0

    .line 21
    check-cast v0, Landroid/util/AttributeSet;

    invoke-direct {p0, p1, v0}, Lcom/framework/starlib/control/CheckBoxEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x101006c

    .line 25
    invoke-direct {p0, p1, p2, v0}, Landroidx/appcompat/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mDefaultValue:Z

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/control/CheckBoxEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 16
    iput-object p3, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    const/4 p3, 0x0

    .line 17
    iput-boolean p3, p0, Lcom/framework/starlib/control/CheckBoxEx;->mDefaultValue:Z

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/control/CheckBoxEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 36
    sget-object v0, Lcom/framework/starlib/R$styleable;->CheckBoxEx:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 37
    sget p2, Lcom/framework/starlib/R$styleable;->CheckBoxEx_uniqueKey:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    .line 38
    sget p2, Lcom/framework/starlib/R$styleable;->CheckBoxEx_defaultValue:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/framework/starlib/control/CheckBoxEx;->mDefaultValue:Z

    .line 39
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 40
    iget-object p1, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    iget-boolean p2, p0, Lcom/framework/starlib/control/CheckBoxEx;->mDefaultValue:Z

    invoke-static {p1, p2}, Lcom/framework/starlib/SettingPreference;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getDefaultValue()Z
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mDefaultValue:Z

    return v0
.end method

.method public getUniqueKey()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    return-object v0
.end method

.method public load()V
    .locals 2

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/framework/starlib/control/CheckBoxEx;->mDefaultValue:Z

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public save()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/framework/starlib/control/CheckBoxEx;->mUniqueKey:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
