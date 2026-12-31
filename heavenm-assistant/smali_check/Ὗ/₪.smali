.class public LὟ/₪;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static ᡋ:Z

.field public static Ⲩ:Ljava/lang/reflect/Field;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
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


# virtual methods
.method public Խ(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 3

    const/4 p0, 0x0

    throw p0
.end method

.method public ᡋ(Landroid/view/View;)F
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public ⰼ(Landroid/view/View;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public ⱍ(Landroid/view/View;I)V
    .registers 6

    .line 1
    sget-boolean v0, LὟ/₪;->ᡋ:Z

    .line 2
    .line 3
    if-nez v0, :cond_14

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    :try_start_5
    const-class v1, Landroid/view/View;

    .line 7
    .line 8
    const-string v2, "mViewFlags"

    .line 9
    .line 10
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    sput-object v1, LὟ/₪;->Ⲩ:Ljava/lang/reflect/Field;

    .line 15
    .line 16
    invoke-virtual {v1, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_12
    .catch Ljava/lang/NoSuchFieldException; {:try_start_5 .. :try_end_12} :catch_12

    .line 17
    .line 18
    .line 19
    :catch_12
    sput-boolean v0, LὟ/₪;->ᡋ:Z

    .line 20
    .line 21
    :cond_14
    sget-object v0, LὟ/₪;->Ⲩ:Ljava/lang/reflect/Field;

    .line 22
    .line 23
    if-eqz v0, :cond_24

    .line 24
    .line 25
    :try_start_18
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    sget-object v1, LὟ/₪;->Ⲩ:Ljava/lang/reflect/Field;

    .line 30
    .line 31
    and-int/lit8 v0, v0, -0xd

    .line 32
    .line 33
    or-int/2addr p2, v0

    .line 34
    invoke-virtual {v1, p1, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_24
    .catch Ljava/lang/IllegalAccessException; {:try_start_18 .. :try_end_24} :catch_24

    .line 35
    .line 36
    .line 37
    :catch_24
    :cond_24
    return-void
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public Ⲩ(Landroid/view/View;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public 㫗(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 3

    const/4 p0, 0x0

    throw p0
.end method

.method public 㷘(Landroid/view/View;IIII)V
    .registers 6

    const/4 p0, 0x0

    throw p0
.end method

.method public 䊌(Landroid/view/View;F)V
    .registers 3

    const/4 p0, 0x0

    throw p0
.end method
