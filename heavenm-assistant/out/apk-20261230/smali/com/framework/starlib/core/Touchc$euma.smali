.class final enum Lcom/framework/starlib/core/Touchc$euma;
.super Ljava/lang/Enum;
.source "Touchc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/core/Touchc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "euma"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/framework/starlib/core/Touchc$euma;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/framework/starlib/core/Touchc$euma;

.field public static final enum a:Lcom/framework/starlib/core/Touchc$euma;

.field public static final enum b:Lcom/framework/starlib/core/Touchc$euma;

.field public static final enum c:Lcom/framework/starlib/core/Touchc$euma;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 315
    new-instance v0, Lcom/framework/starlib/core/Touchc$euma;

    const-string v1, "a"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/framework/starlib/core/Touchc$euma;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/framework/starlib/core/Touchc$euma;->a:Lcom/framework/starlib/core/Touchc$euma;

    .line 316
    new-instance v0, Lcom/framework/starlib/core/Touchc$euma;

    const-string v1, "b"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/framework/starlib/core/Touchc$euma;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/framework/starlib/core/Touchc$euma;->b:Lcom/framework/starlib/core/Touchc$euma;

    .line 317
    new-instance v0, Lcom/framework/starlib/core/Touchc$euma;

    const-string v1, "c"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/framework/starlib/core/Touchc$euma;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/framework/starlib/core/Touchc$euma;->c:Lcom/framework/starlib/core/Touchc$euma;

    const/4 v1, 0x3

    new-array v1, v1, [Lcom/framework/starlib/core/Touchc$euma;

    .line 314
    sget-object v5, Lcom/framework/starlib/core/Touchc$euma;->a:Lcom/framework/starlib/core/Touchc$euma;

    aput-object v5, v1, v2

    sget-object v2, Lcom/framework/starlib/core/Touchc$euma;->b:Lcom/framework/starlib/core/Touchc$euma;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lcom/framework/starlib/core/Touchc$euma;->$VALUES:[Lcom/framework/starlib/core/Touchc$euma;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 319
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/framework/starlib/core/Touchc$euma;
    .locals 1

    .line 314
    const-class v0, Lcom/framework/starlib/core/Touchc$euma;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/framework/starlib/core/Touchc$euma;

    return-object p0
.end method

.method public static values()[Lcom/framework/starlib/core/Touchc$euma;
    .locals 1

    .line 314
    sget-object v0, Lcom/framework/starlib/core/Touchc$euma;->$VALUES:[Lcom/framework/starlib/core/Touchc$euma;

    invoke-virtual {v0}, [Lcom/framework/starlib/core/Touchc$euma;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/framework/starlib/core/Touchc$euma;

    return-object v0
.end method
