.class public Lൺ/ڃ;
.super Lൺ/䀂;
.source "SourceFile"


# instance fields
.field private 䀂:J
    .annotation runtime Lㄉ/ⵢ;
        value = "itemKey"
    .end annotation
.end field

.field private 䊑:J
    .annotation runtime Lㄉ/ⵢ;
        value = "amount"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Lൺ/䀂;-><init>(I)V

    .line 2
    iput-wide p2, p0, Lൺ/ڃ;->䀂:J

    const-wide/16 p1, 0x0

    .line 3
    iput-wide p1, p0, Lൺ/ڃ;->䊑:J

    return-void
.end method

.method public constructor <init>(IJJ)V
    .registers 6

    .line 4
    invoke-direct {p0, p1}, Lൺ/䀂;-><init>(I)V

    .line 5
    iput-wide p2, p0, Lൺ/ڃ;->䀂:J

    .line 6
    iput-wide p4, p0, Lൺ/ڃ;->䊑:J

    return-void
.end method
