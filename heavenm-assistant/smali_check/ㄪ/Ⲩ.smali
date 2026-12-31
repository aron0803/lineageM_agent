.class public Lㄪ/Ⲩ;
.super Lㄪ/㷘;
.source "SourceFile"


# instance fields
.field private ϖ:[Ljava/lang/Integer;
    .annotation runtime L㠽/ⰼ;
        value = "monsterAttackList"
    .end annotation
.end field

.field private Խ:Z
    .annotation runtime L㠽/ⰼ;
        value = "hideSpellSprite"
    .end annotation
.end field

.field private խ:[Lcom/lineagem/botv3/model/Խ;
    .annotation runtime L㠽/ⰼ;
        value = "itemFilterList"
    .end annotation
.end field

.field private ܓ:I
    .annotation runtime L㠽/ⰼ;
        value = "fishingPullSize"
    .end annotation
.end field

.field private ฝ:I
    .annotation runtime L㠽/ⰼ;
        value = "useAutoPotionType"
    .end annotation
.end field

.field private ཝ:[Ljava/lang/String;
    .annotation runtime L㠽/ⰼ;
        value = "worldBossItemFilterList"
    .end annotation
.end field

.field private ᐂ:[Ljava/lang/String;
    .annotation runtime L㠽/ⰼ;
        value = "monsterIgnoreList"
    .end annotation
.end field

.field private ᔫ:Z
    .annotation runtime L㠽/ⰼ;
        value = "fishingPull"
    .end annotation
.end field

.field private ᜩ:Z
    .annotation runtime L㠽/ⰼ;
        value = "hideParticles"
    .end annotation
.end field

.field private ᠰ:I
    .annotation runtime L㠽/ⰼ;
        value = "fishingSize"
    .end annotation
.end field

.field private Ṝ:[Ljava/lang/String;
    .annotation runtime L㠽/ⰼ;
        value = "monsterPriorityList"
    .end annotation
.end field

.field private ⱍ:Z
    .annotation runtime L㠽/ⰼ;
        value = "hideMagicDoll"
    .end annotation
.end field

.field private ⲏ:[Ljava/lang/String;
    .annotation runtime L㠽/ⰼ;
        value = "monsterFilterList"
    .end annotation
.end field

.field private わ:Z
    .annotation runtime L㠽/ⰼ;
        value = "useTargetHPBar"
    .end annotation
.end field

.field private 㧷:Z
    .annotation runtime L㠽/ⰼ;
        value = "useHPEffect"
    .end annotation
.end field

.field private 㫗:Z
    .annotation runtime L㠽/ⰼ;
        value = "hideAppellation"
    .end annotation
.end field

.field private 㬸:Z
    .annotation runtime L㠽/ⰼ;
        value = "disablePickItemInGuildRaid"
    .end annotation
.end field

.field private 㭈:Z
    .annotation runtime L㠽/ⰼ;
        value = "lockDaylight"
    .end annotation
.end field

.field private 㷘:Z
    .annotation runtime L㠽/ⰼ;
        value = "status"
    .end annotation
.end field

.field private 㾾:[Ljava/lang/String;
    .annotation runtime L㠽/ⰼ;
        value = "urgentBlacklist"
    .end annotation
.end field

.field private 㿊:Z
    .annotation runtime L㠽/ⰼ;
        value = "optimizeFishCatching"
    .end annotation
.end field

.field private 䅗:Z
    .annotation runtime L㠽/ⰼ;
        value = "useAutoPotionEx"
    .end annotation
.end field

.field private 䅮:I
    .annotation runtime L㠽/ⰼ;
        value = "hideParticlesOption"
    .end annotation
.end field

.field private 䆛:Z
    .annotation runtime L㠽/ⰼ;
        value = "fishingAutoPull"
    .end annotation
.end field

.field private 䇄:[Ljava/lang/Integer;
    .annotation runtime L㠽/ⰼ;
        value = "monsterAutoList"
    .end annotation
.end field

.field private 䊌:Z
    .annotation runtime L㠽/ⰼ;
        value = "isLiveMode"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IZ)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lㄪ/㷘;-><init>(I)V

    .line 2
    iput-boolean p2, p0, Lㄪ/Ⲩ;->㷘:Z

    return-void
.end method

.method public constructor <init>(IZZZZZZIZZZIZIZIZZZ[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Lcom/lineagem/botv3/model/Խ;[Ljava/lang/Integer;[Ljava/lang/Integer;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 28

    .line 3
    invoke-direct/range {p0 .. p1}, Lㄪ/㷘;-><init>(I)V

    .line 4
    iput-boolean p2, p0, Lㄪ/Ⲩ;->㷘:Z

    .line 5
    iput-boolean p3, p0, Lㄪ/Ⲩ;->䊌:Z

    .line 6
    iput-boolean p4, p0, Lㄪ/Ⲩ;->ⱍ:Z

    .line 7
    iput-boolean p5, p0, Lㄪ/Ⲩ;->㫗:Z

    .line 8
    iput-boolean p6, p0, Lㄪ/Ⲩ;->Խ:Z

    .line 9
    iput-boolean p7, p0, Lㄪ/Ⲩ;->ᜩ:Z

    .line 10
    iput p8, p0, Lㄪ/Ⲩ;->䅮:I

    .line 11
    iput-boolean p9, p0, Lㄪ/Ⲩ;->㭈:Z

    .line 12
    iput-boolean p10, p0, Lㄪ/Ⲩ;->㿊:Z

    .line 13
    iput-boolean p11, p0, Lㄪ/Ⲩ;->䆛:Z

    .line 14
    iput p12, p0, Lㄪ/Ⲩ;->ᠰ:I

    .line 15
    iput-boolean p13, p0, Lㄪ/Ⲩ;->ᔫ:Z

    .line 16
    iput p14, p0, Lㄪ/Ⲩ;->ܓ:I

    .line 17
    iput-boolean p15, p0, Lㄪ/Ⲩ;->䅗:Z

    move/from16 p1, p16

    .line 18
    iput p1, p0, Lㄪ/Ⲩ;->ฝ:I

    move/from16 p1, p17

    .line 19
    iput-boolean p1, p0, Lㄪ/Ⲩ;->わ:Z

    move/from16 p1, p18

    .line 20
    iput-boolean p1, p0, Lㄪ/Ⲩ;->㧷:Z

    move/from16 p1, p19

    .line 21
    iput-boolean p1, p0, Lㄪ/Ⲩ;->㬸:Z

    move-object/from16 p1, p20

    .line 22
    iput-object p1, p0, Lㄪ/Ⲩ;->Ṝ:[Ljava/lang/String;

    move-object/from16 p1, p21

    .line 23
    iput-object p1, p0, Lㄪ/Ⲩ;->ⲏ:[Ljava/lang/String;

    move-object/from16 p1, p22

    .line 24
    iput-object p1, p0, Lㄪ/Ⲩ;->ᐂ:[Ljava/lang/String;

    move-object/from16 p1, p23

    .line 25
    iput-object p1, p0, Lㄪ/Ⲩ;->խ:[Lcom/lineagem/botv3/model/Խ;

    move-object/from16 p1, p24

    .line 26
    iput-object p1, p0, Lㄪ/Ⲩ;->ϖ:[Ljava/lang/Integer;

    move-object/from16 p1, p25

    .line 27
    iput-object p1, p0, Lㄪ/Ⲩ;->䇄:[Ljava/lang/Integer;

    move-object/from16 p1, p26

    .line 28
    iput-object p1, p0, Lㄪ/Ⲩ;->㾾:[Ljava/lang/String;

    move-object/from16 p1, p27

    .line 29
    iput-object p1, p0, Lㄪ/Ⲩ;->ཝ:[Ljava/lang/String;

    return-void
.end method
