.class public Lㄪ/㿊;
.super Lㄪ/㷘;
.source "SourceFile"


# instance fields
.field private 㷘:J
    .annotation runtime L㠽/ⰼ;
        value = "itemKey"
    .end annotation
.end field

.field private 䊌:J
    .annotation runtime L㠽/ⰼ;
        value = "amount"
    .end annotation
.end field


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Lㄪ/㷘;-><init>(I)V

    .line 2
    iput-wide p2, p0, Lㄪ/㿊;->㷘:J

    const-wide/16 p1, 0x0

    .line 3
    iput-wide p1, p0, Lㄪ/㿊;->䊌:J

    return-void
.end method

.method public constructor <init>(IJJ)V
    .registers 6

    .line 4
    invoke-direct {p0, p1}, Lㄪ/㷘;-><init>(I)V

    .line 5
    iput-wide p2, p0, Lㄪ/㿊;->㷘:J

    .line 6
    iput-wide p4, p0, Lㄪ/㿊;->䊌:J

    return-void
.end method
