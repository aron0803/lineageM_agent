.class public final Landroidx/fragment/app/Ṝ$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/Ṝ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u2ca8"
.end annotation


# instance fields
.field public Խ:Landroidx/lifecycle/ⱍ$ⰼ;

.field public ᡋ:Landroidx/fragment/app/Fragment;

.field public ⰼ:I

.field public ⱍ:I

.field public Ⲩ:I

.field public 㫗:Landroidx/lifecycle/ⱍ$ⰼ;

.field public 㷘:I

.field public 䊌:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILandroidx/fragment/app/Fragment;)V
    .registers 3

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Landroidx/fragment/app/Ṝ$Ⲩ;->Ⲩ:I

    .line 4
    iput-object p2, p0, Landroidx/fragment/app/Ṝ$Ⲩ;->ᡋ:Landroidx/fragment/app/Fragment;

    .line 5
    sget-object p1, Landroidx/lifecycle/ⱍ$ⰼ;->ⱍ:Landroidx/lifecycle/ⱍ$ⰼ;

    iput-object p1, p0, Landroidx/fragment/app/Ṝ$Ⲩ;->㫗:Landroidx/lifecycle/ⱍ$ⰼ;

    .line 6
    iput-object p1, p0, Landroidx/fragment/app/Ṝ$Ⲩ;->Խ:Landroidx/lifecycle/ⱍ$ⰼ;

    return-void
.end method
