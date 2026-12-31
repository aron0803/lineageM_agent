.class public L㟗/ࠀ;
.super L㟗/ᡨ;
.source "SourceFile"


# instance fields
.field private ᓤ:Z
    .annotation runtime Lප/ࠀ;
        value = "disableAttackAnimation"
    .end annotation
.end field

.field private 㔜:I
    .annotation runtime Lප/ࠀ;
        value = "magicShieldMode"
    .end annotation
.end field

.field private 㥃:Z
    .annotation runtime Lප/ࠀ;
        value = "hideGuardian"
    .end annotation
.end field

.field private 㪷:Z
    .annotation runtime Lප/ࠀ;
        value = "disableEffectAnimation"
    .end annotation
.end field

.field private 䅓:[Z
    .annotation runtime Lප/ࠀ;
        value = "selectTarget"
    .end annotation
.end field

.field private 䋟:Z
    .annotation runtime Lප/ࠀ;
        value = "disableSpellAnimation"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IZZZZZIZZZZ)V
    .registers 12

    .line 1
    invoke-direct {p0, p1, p2}, L㟗/ᡨ;-><init>(IZ)V

    const/4 p1, 0x4

    .line 2
    new-array p1, p1, [Z

    iput-object p1, p0, L㟗/ࠀ;->䅓:[Z

    const/4 p2, 0x0

    .line 3
    aput-boolean p3, p1, p2

    const/4 p2, 0x1

    .line 4
    aput-boolean p4, p1, p2

    const/4 p2, 0x2

    .line 5
    aput-boolean p5, p1, p2

    const/4 p2, 0x3

    .line 6
    aput-boolean p6, p1, p2

    .line 7
    iput p7, p0, L㟗/ࠀ;->㔜:I

    .line 8
    iput-boolean p8, p0, L㟗/ࠀ;->ᓤ:Z

    .line 9
    iput-boolean p9, p0, L㟗/ࠀ;->䋟:Z

    .line 10
    iput-boolean p10, p0, L㟗/ࠀ;->㪷:Z

    .line 11
    iput-boolean p11, p0, L㟗/ࠀ;->㥃:Z

    return-void
.end method
