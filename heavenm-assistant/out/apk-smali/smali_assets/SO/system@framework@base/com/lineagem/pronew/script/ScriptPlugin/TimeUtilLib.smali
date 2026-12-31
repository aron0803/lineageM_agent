.class public Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;
.super Ljava/lang/Object;
.source "TimeUtilLib.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public AddDay(JJ)J
    .locals 2

    const-wide/16 v0, 0x18

    mul-long p3, p3, v0

    const-wide/16 v0, 0x3c

    mul-long p3, p3, v0

    mul-long p3, p3, v0

    add-long/2addr p1, p3

    return-wide p1
.end method

.method public AddHour(JJ)J
    .locals 2

    const-wide/16 v0, 0x3c

    mul-long p3, p3, v0

    mul-long p3, p3, v0

    add-long/2addr p1, p3

    return-wide p1
.end method

.method public AddMinute(JJ)J
    .locals 2

    const-wide/16 v0, 0x3c

    mul-long p3, p3, v0

    add-long/2addr p1, p3

    return-wide p1
.end method

.method public AddSecond(JJ)J
    .locals 0

    add-long/2addr p1, p3

    return-wide p1
.end method

.method public GetCurrentTime()J
    .locals 4

    .line 30
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;->Time()J

    move-result-wide v0

    const-wide/16 v2, 0x7080

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public GetTodayTime()J
    .locals 7

    .line 15
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "NTQuEU45GUcBIA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 16
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 18
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "bH1nUlFEblhV"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 20
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "NTQuEU45GUcBIFULA1MDCghDQQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-wide/16 v3, 0x3e8

    .line 22
    :try_start_0
    invoke-virtual {v2, v0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 23
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    div-long/2addr v5, v3
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v5

    .line 25
    :catch_0
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    div-long/2addr v0, v3

    return-wide v0
.end method

.method public GetTodayTime2()J
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;->GetCurrentTime()J

    move-result-wide v0

    const-wide/32 v2, 0x15180

    .line 41
    rem-long v2, v0, v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public IsBetweenTime(JJ)Z
    .locals 6

    .line 51
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;->GetTodayTime()J

    move-result-wide v0

    .line 52
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;->Time()J

    move-result-wide v2

    add-long/2addr v0, p1

    add-long/2addr p3, v0

    const/4 p1, 0x1

    cmp-long p2, v2, v0

    if-ltz p2, :cond_0

    cmp-long p2, v2, p3

    if-gez p2, :cond_0

    return p1

    :cond_0
    const-wide/16 v4, -0x1

    .line 62
    invoke-virtual {p0, v0, v1, v4, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;->AddDay(JJ)J

    move-result-wide v0

    cmp-long p2, v2, v0

    if-ltz p2, :cond_1

    invoke-virtual {p0, p3, p4, v4, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;->AddDay(JJ)J

    move-result-wide p2

    cmp-long p4, v2, p2

    if-gez p4, :cond_1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public Time()J
    .locals 4

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public TodayTime()J
    .locals 2

    .line 36
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/TimeUtilLib;->GetTodayTime()J

    move-result-wide v0

    return-wide v0
.end method
