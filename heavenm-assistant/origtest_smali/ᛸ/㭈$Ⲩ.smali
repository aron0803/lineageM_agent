.class public final Lᛸ/㭈$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᛸ/㭈;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u2ca8"
.end annotation


# instance fields
.field public final ᡋ:I

.field public final ⰼ:I

.field public final Ⲩ:[Lᛸ/㭈$Ⲩ;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 2
    new-array v0, v0, [Lᛸ/㭈$Ⲩ;

    iput-object v0, p0, Lᛸ/㭈$Ⲩ;->Ⲩ:[Lᛸ/㭈$Ⲩ;

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Lᛸ/㭈$Ⲩ;->ᡋ:I

    .line 4
    iput v0, p0, Lᛸ/㭈$Ⲩ;->ⰼ:I

    return-void
.end method

.method public constructor <init>(II)V
    .registers 4

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lᛸ/㭈$Ⲩ;->Ⲩ:[Lᛸ/㭈$Ⲩ;

    .line 7
    iput p1, p0, Lᛸ/㭈$Ⲩ;->ᡋ:I

    and-int/lit8 p1, p2, 0x7

    if-nez p1, :cond_e

    const/16 p1, 0x8

    .line 8
    :cond_e
    iput p1, p0, Lᛸ/㭈$Ⲩ;->ⰼ:I

    return-void
.end method
