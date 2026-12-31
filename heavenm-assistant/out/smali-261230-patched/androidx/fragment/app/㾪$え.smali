.class public final Landroidx/fragment/app/㾪$え;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/㾪;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u3048"
.end annotation


# instance fields
.field public ࠀ:I

.field public ᓤ:Landroidx/lifecycle/㔜$ࠀ;

.field public ᥤ:I

.field public え:I

.field public 㔜:I

.field public 㟽:Landroidx/fragment/app/Fragment;

.field public 䅓:I

.field public 䋟:Landroidx/lifecycle/㔜$ࠀ;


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
    iput p1, p0, Landroidx/fragment/app/㾪$え;->え:I

    .line 4
    iput-object p2, p0, Landroidx/fragment/app/㾪$え;->㟽:Landroidx/fragment/app/Fragment;

    .line 5
    sget-object p1, Landroidx/lifecycle/㔜$ࠀ;->㔜:Landroidx/lifecycle/㔜$ࠀ;

    iput-object p1, p0, Landroidx/fragment/app/㾪$え;->ᓤ:Landroidx/lifecycle/㔜$ࠀ;

    .line 6
    iput-object p1, p0, Landroidx/fragment/app/㾪$え;->䋟:Landroidx/lifecycle/㔜$ࠀ;

    return-void
.end method
