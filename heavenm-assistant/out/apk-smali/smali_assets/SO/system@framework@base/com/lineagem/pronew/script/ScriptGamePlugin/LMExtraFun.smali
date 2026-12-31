.class public Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;
.super Ljava/lang/Object;
.source "LMExtraFun.java"


# instance fields
.field public ActivityBossName:Ljava/lang/String;

.field public BeginItem:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field public GainBlueEquipStr:Ljava/lang/String;

.field public GainBookStr:Ljava/lang/String;

.field public GainEquipStr:Ljava/lang/String;

.field public GainItemStr:Ljava/lang/String;

.field public GainPortionStr:Ljava/lang/String;

.field public GainRawStr:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 12
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->ActivityBossName:Ljava/lang/String;

    .line 13
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->GainItemStr:Ljava/lang/String;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->GainEquipStr:Ljava/lang/String;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->GainBlueEquipStr:Ljava/lang/String;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->GainPortionStr:Ljava/lang/String;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->GainBookStr:Ljava/lang/String;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->GainRawStr:Ljava/lang/String;

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->BeginItem:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public CalcItemCount(Ljava/util/List;Ljava/lang/String;)J
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;",
            "Ljava/lang/String;",
            ")J"
        }
    .end annotation

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_1

    .line 51
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    .line 52
    iget-object v3, v2, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 53
    iget-wide v2, v2, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    add-long/2addr v0, v2

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method public InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 92
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-gt p1, v1, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    if-lez p1, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 95
    invoke-virtual {p2, p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public IsEquipType(Ljava/lang/String;)Z
    .locals 5

    const/16 v0, 0x12

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "pe36j/rg"

    .line 33
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "GKvWzA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "q9nl"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "q9bp"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    const-string v1, "qtvAj87D"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v0, v4

    const-string v1, "qsTcjcTj"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v0, v4

    const-string v1, "qsHQjcTj"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    aput-object v1, v0, v4

    const-string v1, "pdDj"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    aput-object v1, v0, v4

    const-string v1, "pOnl"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x8

    aput-object v1, v0, v4

    const-string v1, "qcfa"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x9

    aput-object v1, v0, v4

    const-string v1, "qfHE"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xa

    aput-object v1, v0, v4

    const-string v1, "q9LM"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xb

    aput-object v1, v0, v4

    const-string v1, "qtvw"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xc

    aput-object v1, v0, v4

    const-string v1, "qtDB"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xd

    aput-object v1, v0, v4

    const-string v1, "qcXX"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xe

    aput-object v1, v0, v4

    const-string v1, "q8X9"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xf

    aput-object v1, v0, v4

    const-string v1, "qura"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x10

    aput-object v1, v0, v4

    const-string v1, "qcjcjtXvvMPbouPM"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x11

    aput-object v1, v0, v4

    const/4 v1, 0x0

    .line 36
    :goto_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->UBOUND([Ljava/lang/Object;)I

    move-result v4

    if-gt v2, v4, :cond_1

    .line 37
    aget-object v4, v0, v2

    invoke-virtual {p0, p1, v4}, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->IsStrExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public IsStrExist(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const-string v0, ""

    .line 23
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 25
    invoke-virtual {p0, v1, p1, p2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/LMExtraFun;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public UBOUND([I)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 83
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public UBOUND([Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 65
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public UBOUND([Z)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 74
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method
