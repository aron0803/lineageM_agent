.class public L㟗/え;
.super L㟗/ᥤ;
.source "SourceFile"


# instance fields
.field private ԋ:Z
    .annotation runtime Lප/ࠀ;
        value = "disablePickItemInGuildRaid"
    .end annotation
.end field

.field private ࠂ:Z
    .annotation runtime Lප/ࠀ;
        value = "useHPEffect"
    .end annotation
.end field

.field private ಏ:Z
    .annotation runtime Lප/ࠀ;
        value = "fishingAutoPull"
    .end annotation
.end field

.field private ಯ:[Ljava/lang/String;
    .annotation runtime Lප/ࠀ;
        value = "monsterIgnoreList"
    .end annotation
.end field

.field private ഋ:[Ljava/lang/Integer;
    .annotation runtime Lප/ࠀ;
        value = "monsterAutoList"
    .end annotation
.end field

.field private ჴ:[Lcom/lineagem/botv3/model/䋟;
    .annotation runtime Lප/ࠀ;
        value = "itemFilterList"
    .end annotation
.end field

.field private ኑ:I
    .annotation runtime Lප/ࠀ;
        value = "fishingPullSize"
    .end annotation
.end field

.field private ᓤ:Z
    .annotation runtime Lප/ࠀ;
        value = "hideAppellation"
    .end annotation
.end field

.field private ᡨ:[Ljava/lang/String;
    .annotation runtime Lප/ࠀ;
        value = "urgentBlacklist"
    .end annotation
.end field

.field private ᥤ:Z
    .annotation runtime Lප/ࠀ;
        value = "status"
    .end annotation
.end field

.field private 〇:Z
    .annotation runtime Lප/ࠀ;
        value = "useTargetHPBar"
    .end annotation
.end field

.field private 㒄:[Ljava/lang/String;
    .annotation runtime Lප/ࠀ;
        value = "monsterFilterList"
    .end annotation
.end field

.field private 㔕:[Ljava/lang/Integer;
    .annotation runtime Lප/ࠀ;
        value = "monsterAttackList"
    .end annotation
.end field

.field private 㔜:Z
    .annotation runtime Lප/ࠀ;
        value = "hideMagicDoll"
    .end annotation
.end field

.field private 㛲:I
    .annotation runtime Lප/ࠀ;
        value = "fishingSize"
    .end annotation
.end field

.field private 㥃:I
    .annotation runtime Lප/ࠀ;
        value = "hideParticlesOption"
    .end annotation
.end field

.field private 㥎:[Ljava/lang/String;
    .annotation runtime Lප/ࠀ;
        value = "worldBossItemFilterList"
    .end annotation
.end field

.field private 㪷:Z
    .annotation runtime Lප/ࠀ;
        value = "hideParticles"
    .end annotation
.end field

.field private 㭋:Z
    .annotation runtime Lප/ࠀ;
        value = "fishingPull"
    .end annotation
.end field

.field private 㵡:I
    .annotation runtime Lප/ࠀ;
        value = "useAutoPotionType"
    .end annotation
.end field

.field private 㾪:[Ljava/lang/String;
    .annotation runtime Lප/ࠀ;
        value = "monsterPriorityList"
    .end annotation
.end field

.field private 䀿:Z
    .annotation runtime Lප/ࠀ;
        value = "useAutoPotionEx"
    .end annotation
.end field

.field private 䄪:Z
    .annotation runtime Lප/ࠀ;
        value = "lockDaylight"
    .end annotation
.end field

.field private 䅓:Z
    .annotation runtime Lප/ࠀ;
        value = "isLiveMode"
    .end annotation
.end field

.field private 䋆:Z
    .annotation runtime Lප/ࠀ;
        value = "optimizeFishCatching"
    .end annotation
.end field

.field private 䋟:Z
    .annotation runtime Lප/ࠀ;
        value = "hideSpellSprite"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IZ)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, L㟗/ᥤ;-><init>(I)V

    .line 2
    iput-boolean p2, p0, L㟗/え;->ᥤ:Z

    return-void
.end method

.method public constructor <init>(IZZZZZZIZZZIZIZIZZZ[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/lineagem/botv3/model/䋟;[Ljava/lang/Integer;[Ljava/lang/Integer;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 28

    .line 3
    invoke-direct/range {p0 .. p1}, L㟗/ᥤ;-><init>(I)V

    .line 4
    iput-boolean p2, p0, L㟗/え;->ᥤ:Z

    .line 5
    iput-boolean p3, p0, L㟗/え;->䅓:Z

    .line 6
    iput-boolean p4, p0, L㟗/え;->㔜:Z

    .line 7
    iput-boolean p5, p0, L㟗/え;->ᓤ:Z

    .line 8
    iput-boolean p6, p0, L㟗/え;->䋟:Z

    .line 9
    iput-boolean p7, p0, L㟗/え;->㪷:Z

    .line 10
    iput p8, p0, L㟗/え;->㥃:I

    .line 11
    iput-boolean p9, p0, L㟗/え;->䄪:Z

    .line 12
    iput-boolean p10, p0, L㟗/え;->䋆:Z

    .line 13
    iput-boolean p11, p0, L㟗/え;->ಏ:Z

    .line 14
    iput p12, p0, L㟗/え;->㛲:I

    .line 15
    iput-boolean p13, p0, L㟗/え;->㭋:Z

    .line 16
    iput p14, p0, L㟗/え;->ኑ:I

    .line 17
    iput-boolean p15, p0, L㟗/え;->䀿:Z

    move/from16 p1, p16

    .line 18
    iput p1, p0, L㟗/え;->㵡:I

    move/from16 p1, p17

    .line 19
    iput-boolean p1, p0, L㟗/え;->〇:Z

    move/from16 p1, p18

    .line 20
    iput-boolean p1, p0, L㟗/え;->ࠂ:Z

    move/from16 p1, p19

    .line 21
    iput-boolean p1, p0, L㟗/え;->ԋ:Z

    move-object/from16 p1, p20

    .line 22
    iput-object p1, p0, L㟗/え;->㾪:[Ljava/lang/String;

    move-object/from16 p1, p21

    .line 23
    iput-object p1, p0, L㟗/え;->㒄:[Ljava/lang/String;

    move-object/from16 p1, p22

    .line 24
    iput-object p1, p0, L㟗/え;->ಯ:[Ljava/lang/String;

    move-object/from16 p1, p23

    .line 25
    iput-object p1, p0, L㟗/え;->ჴ:[Lcom/lineagem/botv3/model/䋟;

    move-object/from16 p1, p24

    .line 26
    iput-object p1, p0, L㟗/え;->㔕:[Ljava/lang/Integer;

    move-object/from16 p1, p25

    .line 27
    iput-object p1, p0, L㟗/え;->ഋ:[Ljava/lang/Integer;

    move-object/from16 p1, p26

    .line 28
    iput-object p1, p0, L㟗/え;->ᡨ:[Ljava/lang/String;

    move-object/from16 p1, p27

    .line 29
    iput-object p1, p0, L㟗/え;->㥎:[Ljava/lang/String;

    return-void
.end method
