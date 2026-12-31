.class public abstract Lᮋ/䆛$ᡋ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᮋ/䆛;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "\u184b"
.end annotation


# static fields
.field public static final Ⲩ:Lᮋ/䆛$ᡋ;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    invoke-static {}, Lᮋ/䊌;->ⰼ()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1a

    .line 6
    .line 7
    :try_start_6
    const-class v0, Ljava/lang/reflect/AccessibleObject;

    .line 8
    .line 9
    const-string v1, "canAccess"

    .line 10
    .line 11
    const-class v2, Ljava/lang/Object;

    .line 12
    .line 13
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    new-instance v1, Lᮋ/䆛$ᡋ$Ⲩ;

    .line 22
    .line 23
    invoke-direct {v1, v0}, Lᮋ/䆛$ᡋ$Ⲩ;-><init>(Ljava/lang/reflect/Method;)V
    :try_end_19
    .catch Ljava/lang/NoSuchMethodException; {:try_start_6 .. :try_end_19} :catch_1a

    .line 24
    .line 25
    .line 26
    goto :goto_1b

    .line 27
    :catch_1a
    :cond_1a
    const/4 v1, 0x0

    .line 28
    :goto_1b
    if-nez v1, :cond_22

    .line 29
    .line 30
    new-instance v1, Lᮋ/䆛$ᡋ$ᡋ;

    .line 31
    .line 32
    invoke-direct {v1}, Lᮋ/䆛$ᡋ$ᡋ;-><init>()V

    .line 33
    .line 34
    .line 35
    :cond_22
    sput-object v1, Lᮋ/䆛$ᡋ;->Ⲩ:Lᮋ/䆛$ᡋ;

    .line 36
    .line 37
    return-void
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lᮋ/䆛$Ⲩ;)V
    .registers 2

    .line 2
    invoke-direct {p0}, Lᮋ/䆛$ᡋ;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract Ⲩ(Ljava/lang/reflect/AccessibleObject;Ljava/lang/Object;)Z
.end method
