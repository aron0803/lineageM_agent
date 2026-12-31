.class public final Lᜋ/ॷ$ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᜋ/ॷ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u1760"
.end annotation


# instance fields
.field public final ܟ:I

.field public final ᝠ:[Lᜋ/ॷ$ᝠ;

.field public final ⵢ:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 2
    new-array v0, v0, [Lᜋ/ॷ$ᝠ;

    iput-object v0, p0, Lᜋ/ॷ$ᝠ;->ᝠ:[Lᜋ/ॷ$ᝠ;

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Lᜋ/ॷ$ᝠ;->ܟ:I

    .line 4
    iput v0, p0, Lᜋ/ॷ$ᝠ;->ⵢ:I

    return-void
.end method

.method public constructor <init>(II)V
    .registers 4

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lᜋ/ॷ$ᝠ;->ᝠ:[Lᜋ/ॷ$ᝠ;

    .line 7
    iput p1, p0, Lᜋ/ॷ$ᝠ;->ܟ:I

    and-int/lit8 p1, p2, 0x7

    if-nez p1, :cond_e

    const/16 p1, 0x8

    .line 8
    :cond_e
    iput p1, p0, Lᜋ/ॷ$ᝠ;->ⵢ:I

    return-void
.end method
