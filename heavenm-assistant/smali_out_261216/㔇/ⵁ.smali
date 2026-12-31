.class public final L㔇/ⵁ;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final ᝠ:L㝛/ᙝ;


# direct methods
.method public constructor <init>()V
    .registers 5

    const-wide/16 v0, 0x5

    .line 1
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const/4 v3, 0x5

    invoke-direct {p0, v3, v0, v1, v2}, L㔇/ⵁ;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    return-void
.end method

.method public constructor <init>(IJLjava/util/concurrent/TimeUnit;)V
    .registers 6

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, L㝛/ᙝ;

    invoke-direct {v0, p1, p2, p3, p4}, L㝛/ᙝ;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    iput-object v0, p0, L㔇/ⵁ;->ᝠ:L㝛/ᙝ;

    return-void
.end method
