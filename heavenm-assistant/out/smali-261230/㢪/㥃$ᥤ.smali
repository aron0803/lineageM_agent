.class public L㢪/㥃$ᥤ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㢪/㥃;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u1964"
.end annotation


# instance fields
.field public ࠀ:I

.field public ᥤ:I

.field public え:I

.field public 㟽:I


# direct methods
.method public constructor <init>(IIII)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, L㢪/㥃$ᥤ;->え:I

    .line 3
    iput p2, p0, L㢪/㥃$ᥤ;->㟽:I

    .line 4
    iput p3, p0, L㢪/㥃$ᥤ;->ࠀ:I

    .line 5
    iput p4, p0, L㢪/㥃$ᥤ;->ᥤ:I

    return-void
.end method

.method public constructor <init>(L㢪/㥃$ᥤ;)V
    .registers 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iget v0, p1, L㢪/㥃$ᥤ;->え:I

    iput v0, p0, L㢪/㥃$ᥤ;->え:I

    .line 8
    iget v0, p1, L㢪/㥃$ᥤ;->㟽:I

    iput v0, p0, L㢪/㥃$ᥤ;->㟽:I

    .line 9
    iget v0, p1, L㢪/㥃$ᥤ;->ࠀ:I

    iput v0, p0, L㢪/㥃$ᥤ;->ࠀ:I

    .line 10
    iget p1, p1, L㢪/㥃$ᥤ;->ᥤ:I

    iput p1, p0, L㢪/㥃$ᥤ;->ᥤ:I

    return-void
.end method
