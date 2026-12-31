.class public Lcom/framework/starlib/control/SpinnerEx;
.super Landroidx/appcompat/widget/AppCompatSpinner;
.source "SpinnerEx.java"

# interfaces
.implements Lcom/framework/starlib/BotControl;


# instance fields
.field private initialized:Z

.field private isConstructed:Z

.field private isDialogMode:Z

.field private mDefaultIndex:I

.field private mUniqueKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;)V

    const-string p1, ""

    .line 22
    iput-object p1, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    const/4 p1, 0x0

    .line 23
    iput p1, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    .line 24
    iput-boolean p1, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z

    .line 25
    iput-boolean p1, p0, Lcom/framework/starlib/control/SpinnerEx;->isConstructed:Z

    .line 26
    iput-boolean p1, p0, Lcom/framework/starlib/control/SpinnerEx;->isDialogMode:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 33
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;I)V

    const-string v0, ""

    .line 22
    iput-object v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    .line 24
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z

    .line 25
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->isConstructed:Z

    .line 26
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->isDialogMode:Z

    if-nez p2, :cond_0

    const/4 p2, 0x1

    .line 35
    iput-boolean p2, p0, Lcom/framework/starlib/control/SpinnerEx;->isDialogMode:Z

    :cond_0
    const/4 p2, 0x0

    .line 38
    check-cast p2, Landroid/util/AttributeSet;

    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/control/SpinnerEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x1010081

    .line 42
    invoke-direct {p0, p1, p2, v0}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v0, ""

    .line 22
    iput-object v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    .line 24
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z

    .line 25
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->isConstructed:Z

    .line 26
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->isDialogMode:Z

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/control/SpinnerEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 22
    iput-object p3, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    const/4 p3, 0x0

    .line 23
    iput p3, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    .line 24
    iput-boolean p3, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z

    .line 25
    iput-boolean p3, p0, Lcom/framework/starlib/control/SpinnerEx;->isConstructed:Z

    .line 26
    iput-boolean p3, p0, Lcom/framework/starlib/control/SpinnerEx;->isDialogMode:Z

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/control/SpinnerEx;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    .line 53
    sget-object v1, Lcom/framework/starlib/R$styleable;->SpinnerEx:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 54
    sget p2, Lcom/framework/starlib/R$styleable;->SpinnerEx_uniqueKey:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    .line 55
    sget p2, Lcom/framework/starlib/R$styleable;->SpinnerEx_defaultIndex:I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    .line 56
    sget p2, Lcom/framework/starlib/R$styleable;->SpinnerEx_dialogMode:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/framework/starlib/control/SpinnerEx;->isDialogMode:Z

    .line 57
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 58
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 59
    iget-object p1, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    iget p2, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    invoke-static {p1, p2}, Lcom/framework/starlib/SettingPreference;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 60
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object p2

    invoke-interface {p2}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result p2

    if-ge p1, p2, :cond_0

    .line 61
    iget-object p1, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    iget p2, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    invoke-static {p1, p2}, Lcom/framework/starlib/SettingPreference;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/control/SpinnerEx;->setSelection(I)V

    .line 64
    :cond_0
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z

    .line 68
    :cond_1
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->isConstructed:Z

    return-void
.end method


# virtual methods
.method public getDefaultIndex()I
    .locals 1

    .line 129
    iget v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    return v0
.end method

.method public getUniqueKey()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic lambda$performClick$0$SpinnerEx(Landroid/content/DialogInterface;I)V
    .locals 6

    if-ltz p2, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result p1

    .line 100
    invoke-virtual {p0, p2}, Lcom/framework/starlib/control/SpinnerEx;->setSelection(I)V

    if-ne p2, p1, :cond_0

    .line 101
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getOnItemSelectedListener()Landroid/widget/AdapterView$OnItemSelectedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 102
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getOnItemSelectedListener()Landroid/widget/AdapterView$OnItemSelectedListener;

    move-result-object v0

    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, p2}, Lcom/framework/starlib/control/SpinnerEx;->getItemIdAtPosition(I)J

    move-result-wide v4

    move-object v1, p0

    move v3, p2

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemSelectedListener;->onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_0
    return-void
.end method

.method public load()V
    .locals 2

    .line 138
    :try_start_0
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 139
    iget-object v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    iget v1, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 140
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v1

    invoke-interface {v1}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 141
    iget-object v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    iget v1, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/framework/starlib/control/SpinnerEx;->setSelection(I)V

    :cond_0
    const/4 v0, 0x1

    .line 144
    iput-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public performClick()Z
    .locals 4

    .line 84
    iget-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->isDialogMode:Z

    if-nez v0, :cond_0

    .line 85
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatSpinner;->performClick()Z

    move-result v0

    return v0

    .line 87
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 89
    :goto_0
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v2

    invoke-interface {v2}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 90
    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/widget/SpinnerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/CharSequence;

    .line 96
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 97
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/framework/starlib/R$style;->AlertDialogTheme:I

    invoke-direct {v0, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v2, Lcom/framework/starlib/control/-$$Lambda$SpinnerEx$AkMhdKMJEwT_RzqcR-41rA8wuLc;

    invoke-direct {v2, p0}, Lcom/framework/starlib/control/-$$Lambda$SpinnerEx$AkMhdKMJEwT_RzqcR-41rA8wuLc;-><init>(Lcom/framework/starlib/control/SpinnerEx;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 105
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 106
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_2

    .line 107
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x7f6

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    goto :goto_1

    .line 108
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_3

    .line 109
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x7d3

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    goto :goto_1

    .line 111
    :cond_3
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x7d5

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 114
    :goto_1
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 115
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const/16 v3, 0x50

    .line 116
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 117
    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v3, v3, -0x3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 118
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 119
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    const/4 v0, 0x1

    return v0
.end method

.method public save()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v1

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .locals 0

    .line 21
    check-cast p1, Landroid/widget/SpinnerAdapter;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/control/SpinnerEx;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/SpinnerAdapter;)V
    .locals 2

    .line 72
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSpinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 73
    iget-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/framework/starlib/control/SpinnerEx;->isConstructed:Z

    if-eqz v0, :cond_1

    .line 74
    iget-object v0, p0, Lcom/framework/starlib/control/SpinnerEx;->mUniqueKey:Ljava/lang/String;

    iget v1, p0, Lcom/framework/starlib/control/SpinnerEx;->mDefaultIndex:I

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz p1, :cond_0

    if-ltz v0, :cond_0

    .line 75
    invoke-interface {p1}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result p1

    if-ge v0, p1, :cond_0

    .line 76
    invoke-virtual {p0, v0}, Lcom/framework/starlib/control/SpinnerEx;->setSelection(I)V

    :cond_0
    const/4 p1, 0x1

    .line 78
    iput-boolean p1, p0, Lcom/framework/starlib/control/SpinnerEx;->initialized:Z

    :cond_1
    return-void
.end method
