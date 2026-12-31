.class public final Landroidx/fragment/app/ᵋ$ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/ᵋ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u1760"
.end annotation


# instance fields
.field public ҝ:I

.field public ܟ:Landroidx/fragment/app/Fragment;

.field public ढ:Landroidx/lifecycle/ҝ$ⵢ;

.field public ᙝ:Landroidx/lifecycle/ҝ$ⵢ;

.field public ᝠ:I

.field public ⵢ:I

.field public 䀂:I

.field public 䊑:I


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
    iput p1, p0, Landroidx/fragment/app/ᵋ$ᝠ;->ᝠ:I

    .line 4
    iput-object p2, p0, Landroidx/fragment/app/ᵋ$ᝠ;->ܟ:Landroidx/fragment/app/Fragment;

    .line 5
    sget-object p1, Landroidx/lifecycle/ҝ$ⵢ;->ҝ:Landroidx/lifecycle/ҝ$ⵢ;

    iput-object p1, p0, Landroidx/fragment/app/ᵋ$ᝠ;->ᙝ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 6
    iput-object p1, p0, Landroidx/fragment/app/ᵋ$ᝠ;->ढ:Landroidx/lifecycle/ҝ$ⵢ;

    return-void
.end method
