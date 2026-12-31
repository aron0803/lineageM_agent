.class public final Lℬ/Ⲩ$ᡋ;
.super Landroid/graphics/drawable/Drawable$ConstantState;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lℬ/Ⲩ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u184b"
.end annotation


# instance fields
.field public ᡋ:Z

.field public Ⲩ:L㺹/㫗;


# direct methods
.method public constructor <init>(Lℬ/Ⲩ$ᡋ;)V
    .registers 3

    .line 4
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    .line 5
    iget-object v0, p1, Lℬ/Ⲩ$ᡋ;->Ⲩ:L㺹/㫗;

    invoke-virtual {v0}, L㺹/㫗;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, L㺹/㫗;

    iput-object v0, p0, Lℬ/Ⲩ$ᡋ;->Ⲩ:L㺹/㫗;

    .line 6
    iget-boolean p1, p1, Lℬ/Ⲩ$ᡋ;->ᡋ:Z

    iput-boolean p1, p0, Lℬ/Ⲩ$ᡋ;->ᡋ:Z

    return-void
.end method

.method public constructor <init>(L㺹/㫗;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    .line 2
    iput-object p1, p0, Lℬ/Ⲩ$ᡋ;->Ⲩ:L㺹/㫗;

    const/4 p1, 0x0

    .line 3
    iput-boolean p1, p0, Lℬ/Ⲩ$ᡋ;->ᡋ:Z

    return-void
.end method


# virtual methods
.method public getChangingConfigurations()I
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
    .line 3
    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public bridge synthetic newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lℬ/Ⲩ$ᡋ;->Ⲩ()Lℬ/Ⲩ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public Ⲩ()Lℬ/Ⲩ;
    .registers 4

    .line 1
    new-instance v0, Lℬ/Ⲩ;

    .line 2
    .line 3
    new-instance v1, Lℬ/Ⲩ$ᡋ;

    .line 4
    .line 5
    invoke-direct {v1, p0}, Lℬ/Ⲩ$ᡋ;-><init>(Lℬ/Ⲩ$ᡋ;)V

    .line 6
    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    invoke-direct {v0, v1, v2}, Lℬ/Ⲩ;-><init>(Lℬ/Ⲩ$ᡋ;Lℬ/Ⲩ$Ⲩ;)V

    .line 10
    .line 11
    .line 12
    return-object v0
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method
