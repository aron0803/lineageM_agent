.class public Lൺ/ⵢ;
.super Lൺ/ቸ;
.source "SourceFile"


# instance fields
.field private ҝ:I
    .annotation runtime Lㄉ/ⵢ;
        value = "magicShieldMode"
    .end annotation
.end field

.field private ढ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "disableSpellAnimation"
    .end annotation
.end field

.field private ᙝ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "disableAttackAnimation"
    .end annotation
.end field

.field private Ȿ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "disableEffectAnimation"
    .end annotation
.end field

.field private ⵁ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "hideGuardian"
    .end annotation
.end field

.field private 䊑:[Z
    .annotation runtime Lㄉ/ⵢ;
        value = "selectTarget"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IZZZZZIZZZZ)V
    .registers 12

    .line 1
    invoke-direct {p0, p1, p2}, Lൺ/ቸ;-><init>(IZ)V

    const/4 p1, 0x4

    .line 2
    new-array p1, p1, [Z

    iput-object p1, p0, Lൺ/ⵢ;->䊑:[Z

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
    iput p7, p0, Lൺ/ⵢ;->ҝ:I

    .line 8
    iput-boolean p8, p0, Lൺ/ⵢ;->ᙝ:Z

    .line 9
    iput-boolean p9, p0, Lൺ/ⵢ;->ढ:Z

    .line 10
    iput-boolean p10, p0, Lൺ/ⵢ;->Ȿ:Z

    .line 11
    iput-boolean p11, p0, Lൺ/ⵢ;->ⵁ:Z

    return-void
.end method
