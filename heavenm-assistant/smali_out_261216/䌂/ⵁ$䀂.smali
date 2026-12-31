.class public L䌂/ⵁ$䀂;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L䌂/ⵁ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u4002"
.end annotation


# instance fields
.field public ܟ:I

.field public ᝠ:I

.field public ⵢ:I

.field public 䀂:I


# direct methods
.method public constructor <init>(IIII)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, L䌂/ⵁ$䀂;->ᝠ:I

    .line 3
    iput p2, p0, L䌂/ⵁ$䀂;->ܟ:I

    .line 4
    iput p3, p0, L䌂/ⵁ$䀂;->ⵢ:I

    .line 5
    iput p4, p0, L䌂/ⵁ$䀂;->䀂:I

    return-void
.end method

.method public constructor <init>(L䌂/ⵁ$䀂;)V
    .registers 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iget v0, p1, L䌂/ⵁ$䀂;->ᝠ:I

    iput v0, p0, L䌂/ⵁ$䀂;->ᝠ:I

    .line 8
    iget v0, p1, L䌂/ⵁ$䀂;->ܟ:I

    iput v0, p0, L䌂/ⵁ$䀂;->ܟ:I

    .line 9
    iget v0, p1, L䌂/ⵁ$䀂;->ⵢ:I

    iput v0, p0, L䌂/ⵁ$䀂;->ⵢ:I

    .line 10
    iget p1, p1, L䌂/ⵁ$䀂;->䀂:I

    iput p1, p0, L䌂/ⵁ$䀂;->䀂:I

    return-void
.end method
