.class public Lൺ/ᝠ;
.super Lൺ/䀂;
.source "SourceFile"


# instance fields
.field private ҝ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "hideMagicDoll"
    .end annotation
.end field

.field private ү:I
    .annotation runtime Lㄉ/ⵢ;
        value = "fishingSize"
    .end annotation
.end field

.field private ي:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "useHPEffect"
    .end annotation
.end field

.field private ڃ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "optimizeFishCatching"
    .end annotation
.end field

.field private ܥ:[Ljava/lang/Integer;
    .annotation runtime Lㄉ/ⵢ;
        value = "monsterAutoList"
    .end annotation
.end field

.field private ढ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "hideSpellSprite"
    .end annotation
.end field

.field private ॷ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "lockDaylight"
    .end annotation
.end field

.field private ძ:[Lcom/lineagem/botv3/model/ढ;
    .annotation runtime Lㄉ/ⵢ;
        value = "itemFilterList"
    .end annotation
.end field

.field private ቸ:[Ljava/lang/String;
    .annotation runtime Lㄉ/ⵢ;
        value = "urgentBlacklist"
    .end annotation
.end field

.field private ᙝ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "hideAppellation"
    .end annotation
.end field

.field private ᢟ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "useAutoPotionEx"
    .end annotation
.end field

.field private ᬈ:I
    .annotation runtime Lㄉ/ⵢ;
        value = "useAutoPotionType"
    .end annotation
.end field

.field private ᮄ:[Ljava/lang/String;
    .annotation runtime Lㄉ/ⵢ;
        value = "monsterIgnoreList"
    .end annotation
.end field

.field private ᵋ:[Ljava/lang/String;
    .annotation runtime Lㄉ/ⵢ;
        value = "monsterPriorityList"
    .end annotation
.end field

.field private ₼:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "disablePickItemInGuildRaid"
    .end annotation
.end field

.field private Ȿ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "hideParticles"
    .end annotation
.end field

.field private ⵁ:I
    .annotation runtime Lㄉ/ⵢ;
        value = "hideParticlesOption"
    .end annotation
.end field

.field private ㅌ:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "fishingAutoPull"
    .end annotation
.end field

.field private 㚎:[Ljava/lang/String;
    .annotation runtime Lㄉ/ⵢ;
        value = "worldBossItemFilterList"
    .end annotation
.end field

.field private 㣕:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "fishingPull"
    .end annotation
.end field

.field private 㣛:[Ljava/lang/Integer;
    .annotation runtime Lㄉ/ⵢ;
        value = "monsterAttackList"
    .end annotation
.end field

.field private 㰚:I
    .annotation runtime Lㄉ/ⵢ;
        value = "fishingPullSize"
    .end annotation
.end field

.field private 㳰:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "useTargetHPBar"
    .end annotation
.end field

.field private 䀂:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "status"
    .end annotation
.end field

.field private 䈕:[Ljava/lang/String;
    .annotation runtime Lㄉ/ⵢ;
        value = "monsterFilterList"
    .end annotation
.end field

.field private 䊑:Z
    .annotation runtime Lㄉ/ⵢ;
        value = "isLiveMode"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IZ)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lൺ/䀂;-><init>(I)V

    .line 2
    iput-boolean p2, p0, Lൺ/ᝠ;->䀂:Z

    return-void
.end method

.method public constructor <init>(IZZZZZZIZZZIZIZIZZZ[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/lineagem/botv3/model/ढ;[Ljava/lang/Integer;[Ljava/lang/Integer;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 28

    .line 3
    invoke-direct/range {p0 .. p1}, Lൺ/䀂;-><init>(I)V

    .line 4
    iput-boolean p2, p0, Lൺ/ᝠ;->䀂:Z

    .line 5
    iput-boolean p3, p0, Lൺ/ᝠ;->䊑:Z

    .line 6
    iput-boolean p4, p0, Lൺ/ᝠ;->ҝ:Z

    .line 7
    iput-boolean p5, p0, Lൺ/ᝠ;->ᙝ:Z

    .line 8
    iput-boolean p6, p0, Lൺ/ᝠ;->ढ:Z

    .line 9
    iput-boolean p7, p0, Lൺ/ᝠ;->Ȿ:Z

    .line 10
    iput p8, p0, Lൺ/ᝠ;->ⵁ:I

    .line 11
    iput-boolean p9, p0, Lൺ/ᝠ;->ॷ:Z

    .line 12
    iput-boolean p10, p0, Lൺ/ᝠ;->ڃ:Z

    .line 13
    iput-boolean p11, p0, Lൺ/ᝠ;->ㅌ:Z

    .line 14
    iput p12, p0, Lൺ/ᝠ;->ү:I

    .line 15
    iput-boolean p13, p0, Lൺ/ᝠ;->㣕:Z

    .line 16
    iput p14, p0, Lൺ/ᝠ;->㰚:I

    .line 17
    iput-boolean p15, p0, Lൺ/ᝠ;->ᢟ:Z

    move/from16 p1, p16

    .line 18
    iput p1, p0, Lൺ/ᝠ;->ᬈ:I

    move/from16 p1, p17

    .line 19
    iput-boolean p1, p0, Lൺ/ᝠ;->㳰:Z

    move/from16 p1, p18

    .line 20
    iput-boolean p1, p0, Lൺ/ᝠ;->ي:Z

    move/from16 p1, p19

    .line 21
    iput-boolean p1, p0, Lൺ/ᝠ;->₼:Z

    move-object/from16 p1, p20

    .line 22
    iput-object p1, p0, Lൺ/ᝠ;->ᵋ:[Ljava/lang/String;

    move-object/from16 p1, p21

    .line 23
    iput-object p1, p0, Lൺ/ᝠ;->䈕:[Ljava/lang/String;

    move-object/from16 p1, p22

    .line 24
    iput-object p1, p0, Lൺ/ᝠ;->ᮄ:[Ljava/lang/String;

    move-object/from16 p1, p23

    .line 25
    iput-object p1, p0, Lൺ/ᝠ;->ძ:[Lcom/lineagem/botv3/model/ढ;

    move-object/from16 p1, p24

    .line 26
    iput-object p1, p0, Lൺ/ᝠ;->㣛:[Ljava/lang/Integer;

    move-object/from16 p1, p25

    .line 27
    iput-object p1, p0, Lൺ/ᝠ;->ܥ:[Ljava/lang/Integer;

    move-object/from16 p1, p26

    .line 28
    iput-object p1, p0, Lൺ/ᝠ;->ቸ:[Ljava/lang/String;

    move-object/from16 p1, p27

    .line 29
    iput-object p1, p0, Lൺ/ᝠ;->㚎:[Ljava/lang/String;

    return-void
.end method
