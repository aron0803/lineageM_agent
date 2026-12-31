.class public L㐈/䅓$㟽;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㐈/䅓;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "\u37fd"
.end annotation


# instance fields
.field public final ࠀ:[L㐈/䅓$え;

.field public final ᥤ:I

.field public final え:Lṙ/ᓤ;

.field public final 㟽:Ljava/lang/Integer;

.field public final synthetic 䅓:L㐈/䅓;


# direct methods
.method public constructor <init>(L㐈/䅓;)V
    .registers 3

    .line 1
    iput-object p1, p0, L㐈/䅓$㟽;->䅓:L㐈/䅓;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, L㐈/䅓;->え(L㐈/䅓;)Lṙ/ᓤ;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, L㐈/䅓$㟽;->え:Lṙ/ᓤ;

    .line 11
    .line 12
    invoke-static {p1}, L㐈/䅓;->ࠀ(L㐈/䅓;)Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iput-object v0, p0, L㐈/䅓$㟽;->㟽:Ljava/lang/Integer;

    .line 17
    .line 18
    invoke-static {p1}, L㐈/䅓;->䅓(L㐈/䅓;)[L㐈/䅓$え;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iput-object v0, p0, L㐈/䅓$㟽;->ࠀ:[L㐈/䅓$え;

    .line 23
    .line 24
    invoke-static {p1}, L㐈/䅓;->ᓤ(L㐈/䅓;)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    iput p1, p0, L㐈/䅓$㟽;->ᥤ:I

    .line 29
    .line 30
    return-void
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
.method public え(L㐈/䅓;)Z
    .registers 5

    .line 1
    iget-object v0, p0, L㐈/䅓$㟽;->䅓:L㐈/䅓;

    .line 2
    .line 3
    if-eq p1, v0, :cond_6

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    return p1

    .line 7
    :cond_6
    iget-object v0, p0, L㐈/䅓$㟽;->え:Lṙ/ᓤ;

    .line 8
    .line 9
    invoke-static {p1, v0}, L㐈/䅓;->㟽(L㐈/䅓;Lṙ/ᓤ;)Lṙ/ᓤ;

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, L㐈/䅓$㟽;->㟽:Ljava/lang/Integer;

    .line 13
    .line 14
    invoke-static {p1, v0}, L㐈/䅓;->ᥤ(L㐈/䅓;Ljava/lang/Integer;)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, L㐈/䅓$㟽;->ࠀ:[L㐈/䅓$え;

    .line 18
    .line 19
    invoke-static {p1, v0}, L㐈/䅓;->㔜(L㐈/䅓;[L㐈/䅓$え;)[L㐈/䅓$え;

    .line 20
    .line 21
    .line 22
    iget v0, p0, L㐈/䅓$㟽;->ᥤ:I

    .line 23
    .line 24
    invoke-static {p1}, L㐈/䅓;->ᓤ(L㐈/䅓;)I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/4 v2, 0x1

    .line 29
    if-ge v0, v1, :cond_21

    .line 30
    .line 31
    invoke-static {p1, v2}, L㐈/䅓;->㪷(L㐈/䅓;Z)Z

    .line 32
    .line 33
    .line 34
    :cond_21
    iget v0, p0, L㐈/䅓$㟽;->ᥤ:I

    .line 35
    .line 36
    invoke-static {p1, v0}, L㐈/䅓;->䋟(L㐈/䅓;I)I

    .line 37
    .line 38
    .line 39
    return v2
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method
