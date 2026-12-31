.class public L㟗/䋆;
.super L㟗/ᥤ;
.source "SourceFile"


# instance fields
.field private ᥤ:J
    .annotation runtime Lප/ࠀ;
        value = "itemKey"
    .end annotation
.end field

.field private 䅓:J
    .annotation runtime Lප/ࠀ;
        value = "amount"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, L㟗/ᥤ;-><init>(I)V

    .line 2
    iput-wide p2, p0, L㟗/䋆;->ᥤ:J

    const-wide/16 p1, 0x0

    .line 3
    iput-wide p1, p0, L㟗/䋆;->䅓:J

    return-void
.end method

.method public constructor <init>(IJJ)V
    .registers 6

    .line 4
    invoke-direct {p0, p1}, L㟗/ᥤ;-><init>(I)V

    .line 5
    iput-wide p2, p0, L㟗/䋆;->ᥤ:J

    .line 6
    iput-wide p4, p0, L㟗/䋆;->䅓:J

    return-void
.end method
