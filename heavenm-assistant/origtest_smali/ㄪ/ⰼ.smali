.class public Lㄪ/ⰼ;
.super Lㄪ/ཝ;
.source "SourceFile"


# instance fields
.field private Խ:Z
    .annotation runtime L㠽/ⰼ;
        value = "disableSpellAnimation"
    .end annotation
.end field

.field private ᜩ:Z
    .annotation runtime L㠽/ⰼ;
        value = "disableEffectAnimation"
    .end annotation
.end field

.field private ⱍ:I
    .annotation runtime L㠽/ⰼ;
        value = "magicShieldMode"
    .end annotation
.end field

.field private 㫗:Z
    .annotation runtime L㠽/ⰼ;
        value = "disableAttackAnimation"
    .end annotation
.end field

.field private 䅮:Z
    .annotation runtime L㠽/ⰼ;
        value = "hideGuardian"
    .end annotation
.end field

.field private 䊌:[Z
    .annotation runtime L㠽/ⰼ;
        value = "selectTarget"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IZZZZZIZZZZ)V
    .registers 12

    .line 1
    invoke-direct {p0, p1, p2}, Lㄪ/ཝ;-><init>(IZ)V

    const/4 p1, 0x4

    .line 2
    new-array p1, p1, [Z

    iput-object p1, p0, Lㄪ/ⰼ;->䊌:[Z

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
    iput p7, p0, Lㄪ/ⰼ;->ⱍ:I

    .line 8
    iput-boolean p8, p0, Lㄪ/ⰼ;->㫗:Z

    .line 9
    iput-boolean p9, p0, Lㄪ/ⰼ;->Խ:Z

    .line 10
    iput-boolean p10, p0, Lㄪ/ⰼ;->ᜩ:Z

    .line 11
    iput-boolean p11, p0, Lㄪ/ⰼ;->䅮:Z

    return-void
.end method
