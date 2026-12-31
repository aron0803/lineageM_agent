.class public Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;
.super Ljava/lang/Object;
.source "TouchUtilLib.java"


# instance fields
.field public IsVerticalPhone:I

.field public ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    return-void
.end method


# virtual methods
.method public LogD(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public OldtapEx(II)V
    .locals 6

    .line 52
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    rsub-int p2, p2, 0x2d0

    move v5, p2

    move p2, p1

    move p1, v5

    .line 59
    :cond_0
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/4 v1, 0x3

    .line 60
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x0

    .line 61
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x0

    const-string v1, "AyEzHAAEERA="

    .line 62
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YK"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "YA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->OldtapEx(II)V

    return-void
.end method

.method public SetCloudPhone(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 22
    iput v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 24
    iput p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    :goto_0
    return-void
.end method

.method public SlowSwipeEx(IIIII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 69
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    rsub-int p2, p2, 0x2d0

    rsub-int p4, p4, 0x2d0

    move v2, p2

    move p2, p1

    move p1, v2

    move v3, p4

    move p4, p3

    move p3, v3

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TouchDown(II)V

    .line 82
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const/16 p2, 0xc8

    invoke-virtual {p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Delay(I)V

    .line 83
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p1, p3, p4}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TouchMove(II)V

    .line 84
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p1, p5}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Delay(I)V

    .line 85
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TouchUp()V

    return-void
.end method

.method public SwipeEx(IIIII)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 90
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    const/4 v1, 0x1

    .line 101
    iget-object v2, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Swipe(IIIII)V

    return-void
.end method

.method public TapEx(II)V
    .locals 6

    .line 33
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    rsub-int p2, p2, 0x2d0

    move v5, p2

    move p2, p1

    move p1, v5

    .line 40
    :cond_0
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/4 v1, 0x3

    .line 41
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x0

    .line 42
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x0

    const-string v1, "GCwnLRk="

    .line 43
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YK"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "YA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->tapEx(II)V

    return-void
.end method

.method public TouchDownEx(III)V
    .locals 2

    .line 111
    iget p3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    rsub-int p2, p2, 0x2d0

    move v1, p2

    move p2, p1

    move p1, v1

    .line 118
    :cond_0
    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p3, p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TouchDown(II)V

    return-void
.end method

.method public TouchMoveEx(III)V
    .locals 4

    .line 124
    iget p3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    rsub-int p3, p2, 0x2d0

    move v0, p1

    goto :goto_0

    :cond_0
    move p3, p1

    move v0, p2

    .line 131
    :goto_0
    iget-object v1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NHA="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YDRq"

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 132
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p1, p3, v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TouchMove(II)V

    return-void
.end method

.method public TouchMoveEx2(IIII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 137
    iget p3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->IsVerticalPhone:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    rsub-int p2, p2, 0x2d0

    move v1, p2

    move p2, p1

    move p1, v1

    .line 144
    :cond_0
    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p3, p1, p2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TouchMove(II)V

    .line 145
    iget-object p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/TouchUtilLib;->ParentThread:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {p1, p4}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Delay(I)V

    return-void
.end method
