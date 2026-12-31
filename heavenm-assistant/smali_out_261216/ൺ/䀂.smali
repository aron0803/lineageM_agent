.class public Lൺ/䀂;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ܟ:I
    .annotation runtime Lㄉ/ⵢ;
        value = "timestamp"
    .end annotation
.end field

.field private ᝠ:I
    .annotation runtime Lㄉ/ⵢ;
        value = "cmd"
    .end annotation
.end field

.field private ⵢ:Ljava/lang/String;
    .annotation runtime Lㄉ/ⵢ;
        value = "sign"
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lൺ/䀂;->ᝠ:I

    .line 5
    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    const-wide/16 v2, 0x3e8

    .line 11
    .line 12
    div-long/2addr v0, v2

    .line 13
    long-to-int p1, v0

    .line 14
    iput p1, p0, Lൺ/䀂;->ܟ:I

    .line 15
    .line 16
    return-void
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method
