.class public Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;
.super Ljava/lang/Object;
.source "MonitorUtil.java"


# instance fields
.field private AppName:Ljava/lang/String;

.field IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

.field private IsWritePermission:Z

.field public LastFightRunTime:J

.field public LastSaveRunningTime:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 14
    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->LastSaveRunningTime:J

    .line 15
    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->LastFightRunTime:J

    const-string v0, "AAAHOi4="

    .line 16
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->AppName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->IsWritePermission:Z

    .line 19
    new-instance v0, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    return-void
.end method

.method private Time()J
    .locals 4

    .line 35
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public ChmodEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LyU6BwVU"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public Execute(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 66
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public SaveNowRunning(ZLjava/lang/String;Z)V
    .locals 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 23
    invoke-direct {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->Time()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->LastFightRunTime:J

    .line 26
    :cond_0
    invoke-direct {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->Time()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->LastSaveRunningTime:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x78

    cmp-long p1, v1, v3

    if-gez p1, :cond_1

    if-ne p3, v0, :cond_2

    .line 28
    :cond_1
    invoke-direct {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->Time()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->LastSaveRunningTime:J

    .line 29
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->Time()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\r\n"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->LastFightRunTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->SaveRunningTime(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public SaveRunningTime(Ljava/lang/String;)V
    .locals 4

    .line 44
    iget-boolean v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->IsWritePermission:Z

    const-string v1, "Yw=="

    const-string v2, "Yz4zCwAGMEc="

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->AppName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "e3pg"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->IsWritePermission:Z

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptPlugin/MonitorUtil;->AppName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ACwkHDMBOjwMKRBNHxEa"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
