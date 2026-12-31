.class public final L㔋/Ⲩ$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㔋/Ⲩ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u2ca8"
.end annotation


# instance fields
.field public ᡋ:I

.field public ⰼ:L㔋/ฝ;

.field public Ⲩ:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-static {v0}, L㔋/Ⲩ;->䊌(Ljava/util/Locale;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0, v0}, L㔋/Ⲩ$Ⲩ;->ⰼ(Z)V

    .line 13
    .line 14
    .line 15
    return-void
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

.method public static ᡋ(Z)L㔋/Ⲩ;
    .registers 1

    .line 1
    if-eqz p0, :cond_5

    .line 2
    .line 3
    sget-object p0, L㔋/Ⲩ;->Խ:L㔋/Ⲩ;

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_5
    sget-object p0, L㔋/Ⲩ;->㫗:L㔋/Ⲩ;

    .line 7
    .line 8
    return-object p0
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
    .line 44
.end method


# virtual methods
.method public final ⰼ(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, L㔋/Ⲩ$Ⲩ;->Ⲩ:Z

    .line 2
    .line 3
    sget-object p1, L㔋/Ⲩ;->㷘:L㔋/ฝ;

    .line 4
    .line 5
    iput-object p1, p0, L㔋/Ⲩ$Ⲩ;->ⰼ:L㔋/ฝ;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    iput p1, p0, L㔋/Ⲩ$Ⲩ;->ᡋ:I

    .line 9
    .line 10
    return-void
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
    .line 44
.end method

.method public Ⲩ()L㔋/Ⲩ;
    .registers 5

    .line 1
    iget v0, p0, L㔋/Ⲩ$Ⲩ;->ᡋ:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    if-ne v0, v1, :cond_12

    .line 5
    .line 6
    iget-object v0, p0, L㔋/Ⲩ$Ⲩ;->ⰼ:L㔋/ฝ;

    .line 7
    .line 8
    sget-object v1, L㔋/Ⲩ;->㷘:L㔋/ฝ;

    .line 9
    .line 10
    if-ne v0, v1, :cond_12

    .line 11
    .line 12
    iget-boolean v0, p0, L㔋/Ⲩ$Ⲩ;->Ⲩ:Z

    .line 13
    .line 14
    invoke-static {v0}, L㔋/Ⲩ$Ⲩ;->ᡋ(Z)L㔋/Ⲩ;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    return-object v0

    .line 19
    :cond_12
    new-instance v0, L㔋/Ⲩ;

    .line 20
    .line 21
    iget-boolean v1, p0, L㔋/Ⲩ$Ⲩ;->Ⲩ:Z

    .line 22
    .line 23
    iget v2, p0, L㔋/Ⲩ$Ⲩ;->ᡋ:I

    .line 24
    .line 25
    iget-object v3, p0, L㔋/Ⲩ$Ⲩ;->ⰼ:L㔋/ฝ;

    .line 26
    .line 27
    invoke-direct {v0, v1, v2, v3}, L㔋/Ⲩ;-><init>(ZIL㔋/ฝ;)V

    .line 28
    .line 29
    .line 30
    return-object v0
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
