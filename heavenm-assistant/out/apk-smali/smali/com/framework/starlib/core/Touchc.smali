.class public Lcom/framework/starlib/core/Touchc;
.super Lcom/framework/starlib/core/a;
.source "Touchc.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/core/Touchc$euma;,
        Lcom/framework/starlib/core/Touchc$eumb;
    }
.end annotation


# static fields
.field private static a:Landroid/app/Instrumentation;

.field private static b:[Lcom/framework/starlib/core/Touchc$eumb;

.field private static c:[Landroid/view/MotionEvent$PointerProperties;

.field private static d:[Landroid/view/MotionEvent$PointerCoords;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/framework/starlib/core/a;-><init>()V

    return-void
.end method

.method private static a(ILcom/framework/starlib/core/Touchc$euma;)I
    .locals 4

    .line 29
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->d()I

    move-result v0

    .line 30
    invoke-static {p0}, Lcom/framework/starlib/core/Touchc;->f(I)I

    move-result p0

    invoke-static {p0}, Lcom/framework/starlib/core/Touchc;->g(I)I

    move-result p0

    .line 32
    sget-object v1, Lcom/framework/starlib/core/Touchc$1;->$SwitchMap$com$framework$starlib$core$Touchc$euma:[I

    invoke-virtual {p1}, Lcom/framework/starlib/core/Touchc$euma;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq p1, v3, :cond_4

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    goto :goto_0

    :cond_0
    if-ne v0, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    shl-int/lit8 p0, p0, 0x8

    add-int/lit8 v1, p0, 0x6

    goto :goto_0

    :cond_2
    if-ne v0, v3, :cond_3

    const/4 v1, 0x2

    goto :goto_0

    :cond_3
    shl-int/lit8 p0, p0, 0x8

    add-int/lit8 v1, p0, 0x2

    goto :goto_0

    :cond_4
    if-ne v0, v3, :cond_5

    goto :goto_0

    :cond_5
    shl-int/lit8 p0, p0, 0x8

    add-int/lit8 v1, p0, 0x5

    :goto_0
    return v1
.end method

.method private static a()Landroid/app/Instrumentation;
    .locals 1

    .line 21
    sget-object v0, Lcom/framework/starlib/core/Touchc;->a:Landroid/app/Instrumentation;

    if-nez v0, :cond_0

    .line 22
    new-instance v0, Landroid/app/Instrumentation;

    invoke-direct {v0}, Landroid/app/Instrumentation;-><init>()V

    sput-object v0, Lcom/framework/starlib/core/Touchc;->a:Landroid/app/Instrumentation;

    .line 25
    :cond_0
    sget-object v0, Lcom/framework/starlib/core/Touchc;->a:Landroid/app/Instrumentation;

    return-object v0
.end method

.method public static a(III)V
    .locals 1

    const/4 v0, 0x0

    .line 189
    invoke-static {p0, p1, v0}, Lcom/framework/starlib/core/Touchc;->b(III)V

    .line 190
    invoke-static {p2}, Lcom/framework/starlib/core/Touchc;->a(I)V

    .line 191
    invoke-static {v0}, Lcom/framework/starlib/core/Touchc;->e(I)V

    return-void
.end method

.method public static a(IIII)V
    .locals 7

    .line 219
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->b()V

    const/16 v0, 0xc8

    if-ge p3, v0, :cond_0

    const/16 p3, 0xc8

    .line 224
    :cond_0
    invoke-static {p2}, Lcom/framework/starlib/core/Touchc;->h(I)Lcom/framework/starlib/core/Touchc$eumb;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0xb

    .line 226
    div-int/2addr p3, v1

    .line 227
    iget v2, v0, Lcom/framework/starlib/core/Touchc$eumb;->c:I

    .line 228
    iget v0, v0, Lcom/framework/starlib/core/Touchc$eumb;->d:I

    sub-int/2addr p0, v2

    int-to-float p0, p0

    const/high16 v3, 0x41300000    # 11.0f

    div-float/2addr p0, v3

    sub-int/2addr p1, v0

    int-to-float p1, p1

    div-float/2addr p1, v3

    const/4 v3, 0x1

    :goto_0
    if-gt v3, v1, :cond_1

    int-to-float v4, v2

    int-to-float v5, v3

    mul-float v6, p0, v5

    add-float/2addr v4, v6

    float-to-int v4, v4

    int-to-float v6, v0

    mul-float v5, v5, p1

    add-float/2addr v6, v5

    float-to-int v5, v6

    .line 233
    invoke-static {v4, v5, p2}, Lcom/framework/starlib/core/Touchc;->c(III)V

    .line 234
    invoke-static {p3}, Lcom/framework/starlib/core/Touchc;->a(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static a(IIIII)V
    .locals 6

    const/16 v0, 0xb

    .line 287
    div-int/2addr p4, v0

    sub-int/2addr p2, p0

    int-to-float p2, p2

    const/high16 v1, 0x41300000    # 11.0f

    div-float/2addr p2, v1

    sub-int/2addr p3, p1

    int-to-float p3, p3

    div-float/2addr p3, v1

    const/4 v1, 0x1

    .line 290
    invoke-static {p0, p1, v1}, Lcom/framework/starlib/core/Touchc;->b(III)V

    const/4 v2, 0x1

    :goto_0
    if-gt v2, v0, :cond_0

    int-to-float v3, p0

    int-to-float v4, v2

    mul-float v5, v4, p2

    add-float/2addr v3, v5

    float-to-int v3, v3

    int-to-float v5, p1

    mul-float v4, v4, p3

    add-float/2addr v5, v4

    float-to-int v4, v5

    .line 293
    invoke-static {v3, v4, v1}, Lcom/framework/starlib/core/Touchc;->c(III)V

    .line 294
    invoke-static {p4}, Lcom/framework/starlib/core/Touchc;->a(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 297
    :cond_0
    invoke-static {v1}, Lcom/framework/starlib/core/Touchc;->e(I)V

    return-void
.end method

.method private static b()V
    .locals 4

    .line 81
    sget-object v0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    if-nez v0, :cond_0

    const/16 v0, 0xa

    new-array v0, v0, [Lcom/framework/starlib/core/Touchc$eumb;

    .line 82
    sput-object v0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 84
    :goto_0
    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 85
    new-instance v2, Lcom/framework/starlib/core/Touchc$eumb;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/framework/starlib/core/Touchc$eumb;-><init>(Lcom/framework/starlib/core/Touchc$1;)V

    .line 86
    iput-boolean v0, v2, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    .line 87
    iput v0, v2, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    .line 88
    iput v0, v2, Lcom/framework/starlib/core/Touchc$eumb;->c:I

    .line 89
    iput v0, v2, Lcom/framework/starlib/core/Touchc$eumb;->d:I

    .line 90
    sget-object v3, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aput-object v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static b(I)V
    .locals 1

    .line 177
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->a()Landroid/app/Instrumentation;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    return-void
.end method

.method public static b(III)V
    .locals 18

    move/from16 v0, p2

    .line 195
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->b()V

    move/from16 v1, p0

    move/from16 v2, p1

    .line 196
    invoke-static {v0, v1, v2}, Lcom/framework/starlib/core/Touchc;->d(III)V

    .line 197
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 198
    sget-object v1, Lcom/framework/starlib/core/Touchc$euma;->a:Lcom/framework/starlib/core/Touchc$euma;

    invoke-static {v0, v1}, Lcom/framework/starlib/core/Touchc;->a(ILcom/framework/starlib/core/Touchc$euma;)I

    move-result v4

    .line 199
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->d()I

    move-result v5

    .line 200
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->c()V

    .line 201
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->a()Landroid/app/Instrumentation;

    move-result-object v15

    sget-object v6, Lcom/framework/starlib/core/Touchc;->c:[Landroid/view/MotionEvent$PointerProperties;

    sget-object v7, Lcom/framework/starlib/core/Touchc;->d:[Landroid/view/MotionEvent$PointerCoords;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-wide v0, v2

    move-object/from16 v17, v15

    move/from16 v15, v16

    invoke-static/range {v0 .. v15}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v0

    move-object/from16 v1, v17

    invoke-virtual {v1, v0}, Landroid/app/Instrumentation;->sendPointerSync(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public static b(IIII)V
    .locals 6

    const/4 v0, 0x1

    .line 254
    invoke-static {p0, p1, v0}, Lcom/framework/starlib/core/Touchc;->b(III)V

    const/16 v1, -0x14

    const/16 v2, 0x14

    if-le p0, p2, :cond_0

    const/16 v3, -0x14

    goto :goto_0

    :cond_0
    const/16 v3, 0x14

    :goto_0
    if-le p1, p3, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x14

    :goto_1
    sub-int v4, p0, p2

    .line 268
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v2, :cond_3

    sub-int v5, p1, p3

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-lt v5, v2, :cond_2

    goto :goto_2

    .line 281
    :cond_2
    invoke-static {p2, p3, v0}, Lcom/framework/starlib/core/Touchc;->c(III)V

    const/16 p0, 0x1e

    .line 282
    invoke-static {p0}, Lcom/framework/starlib/core/Touchc;->a(I)V

    .line 283
    invoke-static {v0}, Lcom/framework/starlib/core/Touchc;->e(I)V

    return-void

    .line 269
    :cond_3
    :goto_2
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-lt v4, v2, :cond_4

    add-int/2addr p0, v3

    :cond_4
    sub-int v4, p1, p3

    .line 273
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-lt v4, v2, :cond_5

    add-int/2addr p1, v1

    .line 277
    :cond_5
    invoke-static {p0, p1, v0}, Lcom/framework/starlib/core/Touchc;->c(III)V

    .line 278
    invoke-static {v2}, Lcom/framework/starlib/core/Touchc;->a(I)V

    goto :goto_1
.end method

.method private static c()V
    .locals 5

    .line 142
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->d()I

    move-result v0

    if-lez v0, :cond_1

    .line 144
    new-array v1, v0, [Landroid/view/MotionEvent$PointerProperties;

    sput-object v1, Lcom/framework/starlib/core/Touchc;->c:[Landroid/view/MotionEvent$PointerProperties;

    .line 145
    new-array v0, v0, [Landroid/view/MotionEvent$PointerCoords;

    sput-object v0, Lcom/framework/starlib/core/Touchc;->d:[Landroid/view/MotionEvent$PointerCoords;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 148
    :goto_0
    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v3, v2

    if-ge v0, v3, :cond_1

    .line 149
    aget-object v2, v2, v0

    iget-boolean v2, v2, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-eqz v2, :cond_0

    .line 150
    new-instance v2, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v2}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 151
    sget-object v3, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v3, v3, v0

    iget v3, v3, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    iput v3, v2, Landroid/view/MotionEvent$PointerProperties;->id:I

    .line 152
    new-instance v3, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v3}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 153
    sget-object v4, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v4, v4, v0

    iget v4, v4, Lcom/framework/starlib/core/Touchc$eumb;->c:I

    int-to-float v4, v4

    iput v4, v3, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 154
    sget-object v4, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v4, v4, v0

    iget v4, v4, Lcom/framework/starlib/core/Touchc$eumb;->d:I

    int-to-float v4, v4

    iput v4, v3, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 155
    sget-object v4, Lcom/framework/starlib/core/Touchc;->c:[Landroid/view/MotionEvent$PointerProperties;

    aput-object v2, v4, v1

    .line 156
    sget-object v2, Lcom/framework/starlib/core/Touchc;->d:[Landroid/view/MotionEvent$PointerCoords;

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static c(I)V
    .locals 3

    .line 181
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->a()Landroid/app/Instrumentation;

    move-result-object v0

    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/app/Instrumentation;->sendKeySync(Landroid/view/KeyEvent;)V

    return-void
.end method

.method public static c(III)V
    .locals 18

    move/from16 v0, p2

    .line 205
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->b()V

    .line 206
    invoke-static/range {p2 .. p2}, Lcom/framework/starlib/core/Touchc;->h(I)Lcom/framework/starlib/core/Touchc$eumb;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 208
    sget-object v1, Lcom/framework/starlib/core/Touchc$euma;->b:Lcom/framework/starlib/core/Touchc$euma;

    invoke-static {v0, v1}, Lcom/framework/starlib/core/Touchc;->a(ILcom/framework/starlib/core/Touchc$euma;)I

    move-result v6

    .line 209
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->d()I

    move-result v7

    .line 210
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->c()V

    move/from16 v1, p0

    move/from16 v2, p1

    .line 211
    invoke-static {v0, v1, v2}, Lcom/framework/starlib/core/Touchc;->d(III)V

    .line 212
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 213
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->a()Landroid/app/Instrumentation;

    move-result-object v0

    sget-object v8, Lcom/framework/starlib/core/Touchc;->c:[Landroid/view/MotionEvent$PointerProperties;

    sget-object v9, Lcom/framework/starlib/core/Touchc;->d:[Landroid/view/MotionEvent$PointerCoords;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-wide v2, v4

    invoke-static/range {v2 .. v17}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Instrumentation;->sendPointerSync(Landroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method private static d()I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 167
    :goto_0
    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v3, v2

    if-ge v0, v3, :cond_1

    .line 168
    aget-object v2, v2, v0

    iget-boolean v2, v2, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static d(I)V
    .locals 3

    .line 185
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->a()Landroid/app/Instrumentation;

    move-result-object v0

    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/app/Instrumentation;->sendKeySync(Landroid/view/KeyEvent;)V

    return-void
.end method

.method private static d(III)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 108
    :goto_0
    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 109
    aget-object v2, v2, v1

    iget-boolean v2, v2, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v2, v2, v1

    iget v2, v2, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    if-ne v2, p0, :cond_0

    .line 110
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v1

    iput p1, p0, Lcom/framework/starlib/core/Touchc$eumb;->c:I

    .line 111
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v1

    iput p2, p0, Lcom/framework/starlib/core/Touchc$eumb;->d:I

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 116
    :cond_1
    :goto_1
    sget-object v1, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 117
    aget-object v1, v1, v0

    iget-boolean v1, v1, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-nez v1, :cond_2

    .line 118
    sget-object v1, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    .line 119
    sget-object v1, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v1, v1, v0

    iput p0, v1, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    .line 120
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v0

    iput p1, p0, Lcom/framework/starlib/core/Touchc$eumb;->c:I

    .line 121
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v0

    iput p2, p0, Lcom/framework/starlib/core/Touchc$eumb;->d:I

    return-void

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static e(I)V
    .locals 19

    .line 241
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->b()V

    .line 242
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 243
    invoke-static/range {p0 .. p0}, Lcom/framework/starlib/core/Touchc;->h(I)Lcom/framework/starlib/core/Touchc$eumb;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 244
    sget-object v0, Lcom/framework/starlib/core/Touchc$euma;->c:Lcom/framework/starlib/core/Touchc$euma;

    move/from16 v15, p0

    invoke-static {v15, v0}, Lcom/framework/starlib/core/Touchc;->a(ILcom/framework/starlib/core/Touchc$euma;)I

    move-result v4

    .line 245
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->d()I

    move-result v5

    .line 246
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->c()V

    .line 247
    invoke-static {}, Lcom/framework/starlib/core/Touchc;->a()Landroid/app/Instrumentation;

    move-result-object v14

    sget-object v6, Lcom/framework/starlib/core/Touchc;->c:[Landroid/view/MotionEvent$PointerProperties;

    sget-object v7, Lcom/framework/starlib/core/Touchc;->d:[Landroid/view/MotionEvent$PointerCoords;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-wide v0, v2

    move-object/from16 v18, v14

    move/from16 v14, v16

    move/from16 v15, v17

    invoke-static/range {v0 .. v15}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-virtual {v1, v0}, Landroid/app/Instrumentation;->sendPointerSync(Landroid/view/MotionEvent;)V

    .line 248
    invoke-static/range {p0 .. p0}, Lcom/framework/starlib/core/Touchc;->i(I)V

    :cond_0
    return-void
.end method

.method private static f(I)I
    .locals 3

    const/4 v0, 0x0

    .line 59
    :goto_0
    sget-object v1, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 60
    aget-object v1, v1, v0

    iget-boolean v1, v1, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v1, v1, v0

    iget v1, v1, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    if-ne v1, p0, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static g(I)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p0, :cond_1

    .line 72
    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v2, v2, v0

    iget-boolean v2, v2, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static h(I)Lcom/framework/starlib/core/Touchc$eumb;
    .locals 3

    const/4 v0, 0x0

    .line 97
    :goto_0
    sget-object v1, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 98
    aget-object v1, v1, v0

    iget-boolean v1, v1, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v1, v1, v0

    iget v1, v1, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    if-ne v1, p0, :cond_0

    .line 99
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static i(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 129
    :goto_0
    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 130
    aget-object v2, v2, v1

    iget-boolean v2, v2, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object v2, v2, v1

    iget v2, v2, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    if-ne v2, p0, :cond_0

    .line 131
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v1

    iput-boolean v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    .line 132
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v1

    iput v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    .line 133
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v1

    iput v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->c:I

    .line 134
    sget-object p0, Lcom/framework/starlib/core/Touchc;->b:[Lcom/framework/starlib/core/Touchc$eumb;

    aget-object p0, p0, v1

    iput v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->d:I

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
