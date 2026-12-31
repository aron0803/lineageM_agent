.class public final Lᖙ/え;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lᝰ/㒄;


# instance fields
.field public final え:Lᝰ/ჴ;


# direct methods
.method public constructor <init>(Lᝰ/ჴ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lᖙ/え;->え:Lᝰ/ჴ;

    .line 5
    .line 6
    return-void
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
    .line 44
.end method


# virtual methods
.method public え(Lᝰ/㒄$え;)Lᝰ/ম;
    .registers 7

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, L㬟/ᓤ;

    .line 3
    .line 4
    invoke-virtual {v0}, L㬟/ᓤ;->䅓()Lᝰ/ᡨ;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v0}, L㬟/ᓤ;->䋟()Lᖙ/䄪;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    invoke-virtual {v1}, Lᝰ/ᡨ;->㔜()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    const-string v4, "GET"

    .line 17
    .line 18
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    xor-int/lit8 v3, v3, 0x1

    .line 23
    .line 24
    invoke-virtual {v2, p1, v3}, Lᖙ/䄪;->䄪(Lᝰ/㒄$え;Z)Lᖙ/ࠀ;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-virtual {v0, v1, v2, p1}, L㬟/ᓤ;->ᓤ(Lᝰ/ᡨ;Lᖙ/䄪;Lᖙ/ࠀ;)Lᝰ/ম;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    return-object p1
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
