.class public final L㺹/㫗$ⰼ;
.super Landroid/graphics/drawable/Drawable$ConstantState;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㺹/㫗;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u2c3c"
.end annotation


# instance fields
.field public Խ:Landroid/graphics/PorterDuff$Mode;

.field public ܓ:F

.field public ฝ:I

.field public ᔫ:F

.field public ᜩ:Landroid/graphics/Rect;

.field public ᠰ:F

.field public ᡋ:L㾙/Ⲩ;

.field public Ṝ:Landroid/graphics/Paint$Style;

.field public ⰼ:Landroid/graphics/ColorFilter;

.field public ⱍ:Landroid/content/res/ColorStateList;

.field public Ⲩ:L㺹/㭈;

.field public わ:I

.field public 㧷:I

.field public 㫗:Landroid/content/res/ColorStateList;

.field public 㬸:Z

.field public 㭈:F

.field public 㷘:Landroid/content/res/ColorStateList;

.field public 㿊:F

.field public 䅗:I

.field public 䅮:F

.field public 䆛:I

.field public 䊌:Landroid/content/res/ColorStateList;


# direct methods
.method public constructor <init>(L㺹/㫗$ⰼ;)V
    .registers 4

    .line 22
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, L㺹/㫗$ⰼ;->㷘:Landroid/content/res/ColorStateList;

    .line 24
    iput-object v0, p0, L㺹/㫗$ⰼ;->䊌:Landroid/content/res/ColorStateList;

    .line 25
    iput-object v0, p0, L㺹/㫗$ⰼ;->ⱍ:Landroid/content/res/ColorStateList;

    .line 26
    iput-object v0, p0, L㺹/㫗$ⰼ;->㫗:Landroid/content/res/ColorStateList;

    .line 27
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    iput-object v1, p0, L㺹/㫗$ⰼ;->Խ:Landroid/graphics/PorterDuff$Mode;

    .line 28
    iput-object v0, p0, L㺹/㫗$ⰼ;->ᜩ:Landroid/graphics/Rect;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 29
    iput v0, p0, L㺹/㫗$ⰼ;->䅮:F

    .line 30
    iput v0, p0, L㺹/㫗$ⰼ;->㭈:F

    const/16 v0, 0xff

    .line 31
    iput v0, p0, L㺹/㫗$ⰼ;->䆛:I

    const/4 v0, 0x0

    .line 32
    iput v0, p0, L㺹/㫗$ⰼ;->ᠰ:F

    .line 33
    iput v0, p0, L㺹/㫗$ⰼ;->ᔫ:F

    .line 34
    iput v0, p0, L㺹/㫗$ⰼ;->ܓ:F

    const/4 v0, 0x0

    .line 35
    iput v0, p0, L㺹/㫗$ⰼ;->䅗:I

    .line 36
    iput v0, p0, L㺹/㫗$ⰼ;->ฝ:I

    .line 37
    iput v0, p0, L㺹/㫗$ⰼ;->わ:I

    .line 38
    iput v0, p0, L㺹/㫗$ⰼ;->㧷:I

    .line 39
    iput-boolean v0, p0, L㺹/㫗$ⰼ;->㬸:Z

    .line 40
    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    iput-object v0, p0, L㺹/㫗$ⰼ;->Ṝ:Landroid/graphics/Paint$Style;

    .line 41
    iget-object v0, p1, L㺹/㫗$ⰼ;->Ⲩ:L㺹/㭈;

    iput-object v0, p0, L㺹/㫗$ⰼ;->Ⲩ:L㺹/㭈;

    .line 42
    iget-object v0, p1, L㺹/㫗$ⰼ;->ᡋ:L㾙/Ⲩ;

    iput-object v0, p0, L㺹/㫗$ⰼ;->ᡋ:L㾙/Ⲩ;

    .line 43
    iget v0, p1, L㺹/㫗$ⰼ;->㿊:F

    iput v0, p0, L㺹/㫗$ⰼ;->㿊:F

    .line 44
    iget-object v0, p1, L㺹/㫗$ⰼ;->ⰼ:Landroid/graphics/ColorFilter;

    iput-object v0, p0, L㺹/㫗$ⰼ;->ⰼ:Landroid/graphics/ColorFilter;

    .line 45
    iget-object v0, p1, L㺹/㫗$ⰼ;->㷘:Landroid/content/res/ColorStateList;

    iput-object v0, p0, L㺹/㫗$ⰼ;->㷘:Landroid/content/res/ColorStateList;

    .line 46
    iget-object v0, p1, L㺹/㫗$ⰼ;->䊌:Landroid/content/res/ColorStateList;

    iput-object v0, p0, L㺹/㫗$ⰼ;->䊌:Landroid/content/res/ColorStateList;

    .line 47
    iget-object v0, p1, L㺹/㫗$ⰼ;->Խ:Landroid/graphics/PorterDuff$Mode;

    iput-object v0, p0, L㺹/㫗$ⰼ;->Խ:Landroid/graphics/PorterDuff$Mode;

    .line 48
    iget-object v0, p1, L㺹/㫗$ⰼ;->㫗:Landroid/content/res/ColorStateList;

    iput-object v0, p0, L㺹/㫗$ⰼ;->㫗:Landroid/content/res/ColorStateList;

    .line 49
    iget v0, p1, L㺹/㫗$ⰼ;->䆛:I

    iput v0, p0, L㺹/㫗$ⰼ;->䆛:I

    .line 50
    iget v0, p1, L㺹/㫗$ⰼ;->䅮:F

    iput v0, p0, L㺹/㫗$ⰼ;->䅮:F

    .line 51
    iget v0, p1, L㺹/㫗$ⰼ;->わ:I

    iput v0, p0, L㺹/㫗$ⰼ;->わ:I

    .line 52
    iget v0, p1, L㺹/㫗$ⰼ;->䅗:I

    iput v0, p0, L㺹/㫗$ⰼ;->䅗:I

    .line 53
    iget-boolean v0, p1, L㺹/㫗$ⰼ;->㬸:Z

    iput-boolean v0, p0, L㺹/㫗$ⰼ;->㬸:Z

    .line 54
    iget v0, p1, L㺹/㫗$ⰼ;->㭈:F

    iput v0, p0, L㺹/㫗$ⰼ;->㭈:F

    .line 55
    iget v0, p1, L㺹/㫗$ⰼ;->ᠰ:F

    iput v0, p0, L㺹/㫗$ⰼ;->ᠰ:F

    .line 56
    iget v0, p1, L㺹/㫗$ⰼ;->ᔫ:F

    iput v0, p0, L㺹/㫗$ⰼ;->ᔫ:F

    .line 57
    iget v0, p1, L㺹/㫗$ⰼ;->ܓ:F

    iput v0, p0, L㺹/㫗$ⰼ;->ܓ:F

    .line 58
    iget v0, p1, L㺹/㫗$ⰼ;->ฝ:I

    iput v0, p0, L㺹/㫗$ⰼ;->ฝ:I

    .line 59
    iget v0, p1, L㺹/㫗$ⰼ;->㧷:I

    iput v0, p0, L㺹/㫗$ⰼ;->㧷:I

    .line 60
    iget-object v0, p1, L㺹/㫗$ⰼ;->ⱍ:Landroid/content/res/ColorStateList;

    iput-object v0, p0, L㺹/㫗$ⰼ;->ⱍ:Landroid/content/res/ColorStateList;

    .line 61
    iget-object v0, p1, L㺹/㫗$ⰼ;->Ṝ:Landroid/graphics/Paint$Style;

    iput-object v0, p0, L㺹/㫗$ⰼ;->Ṝ:Landroid/graphics/Paint$Style;

    .line 62
    iget-object v0, p1, L㺹/㫗$ⰼ;->ᜩ:Landroid/graphics/Rect;

    if-eqz v0, :cond_93

    .line 63
    new-instance v0, Landroid/graphics/Rect;

    iget-object p1, p1, L㺹/㫗$ⰼ;->ᜩ:Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, L㺹/㫗$ⰼ;->ᜩ:Landroid/graphics/Rect;

    :cond_93
    return-void
.end method

.method public constructor <init>(L㺹/㭈;L㾙/Ⲩ;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, L㺹/㫗$ⰼ;->㷘:Landroid/content/res/ColorStateList;

    .line 3
    iput-object v0, p0, L㺹/㫗$ⰼ;->䊌:Landroid/content/res/ColorStateList;

    .line 4
    iput-object v0, p0, L㺹/㫗$ⰼ;->ⱍ:Landroid/content/res/ColorStateList;

    .line 5
    iput-object v0, p0, L㺹/㫗$ⰼ;->㫗:Landroid/content/res/ColorStateList;

    .line 6
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    iput-object v1, p0, L㺹/㫗$ⰼ;->Խ:Landroid/graphics/PorterDuff$Mode;

    .line 7
    iput-object v0, p0, L㺹/㫗$ⰼ;->ᜩ:Landroid/graphics/Rect;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 8
    iput v0, p0, L㺹/㫗$ⰼ;->䅮:F

    .line 9
    iput v0, p0, L㺹/㫗$ⰼ;->㭈:F

    const/16 v0, 0xff

    .line 10
    iput v0, p0, L㺹/㫗$ⰼ;->䆛:I

    const/4 v0, 0x0

    .line 11
    iput v0, p0, L㺹/㫗$ⰼ;->ᠰ:F

    .line 12
    iput v0, p0, L㺹/㫗$ⰼ;->ᔫ:F

    .line 13
    iput v0, p0, L㺹/㫗$ⰼ;->ܓ:F

    const/4 v0, 0x0

    .line 14
    iput v0, p0, L㺹/㫗$ⰼ;->䅗:I

    .line 15
    iput v0, p0, L㺹/㫗$ⰼ;->ฝ:I

    .line 16
    iput v0, p0, L㺹/㫗$ⰼ;->わ:I

    .line 17
    iput v0, p0, L㺹/㫗$ⰼ;->㧷:I

    .line 18
    iput-boolean v0, p0, L㺹/㫗$ⰼ;->㬸:Z

    .line 19
    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    iput-object v0, p0, L㺹/㫗$ⰼ;->Ṝ:Landroid/graphics/Paint$Style;

    .line 20
    iput-object p1, p0, L㺹/㫗$ⰼ;->Ⲩ:L㺹/㭈;

    .line 21
    iput-object p2, p0, L㺹/㫗$ⰼ;->ᡋ:L㾙/Ⲩ;

    return-void
.end method


# virtual methods
.method public getChangingConfigurations()I
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
    .line 3
    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 1
    new-instance v0, L㺹/㫗;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, L㺹/㫗;-><init>(L㺹/㫗$ⰼ;L㺹/㫗$Ⲩ;)V

    .line 5
    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-static {v0, v1}, L㺹/㫗;->䊌(L㺹/㫗;Z)Z

    .line 9
    .line 10
    .line 11
    return-object v0
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method
