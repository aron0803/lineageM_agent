.class public final Lⰱ/㫗;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㠇/䇄;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lⰱ/㫗$Ⲩ;
    }
.end annotation


# instance fields
.field public final ᡋ:Lᮋ/ⰼ;

.field public final ⰼ:Z


# direct methods
.method public constructor <init>(Lᮋ/ⰼ;Z)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lⰱ/㫗;->ᡋ:Lᮋ/ⰼ;

    .line 5
    .line 6
    iput-boolean p2, p0, Lⰱ/㫗;->ⰼ:Z

    .line 7
    .line 8
    return-void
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
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method


# virtual methods
.method public final ᡋ(L㠇/ⱍ;Ljava/lang/reflect/Type;)L㠇/ϖ;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "L\u3807/\u2c4d;",
            "Ljava/lang/reflect/Type;",
            ")",
            "L\u3807/\u03d6<",
            "*>;"
        }
    .end annotation

    .line 1
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 2
    .line 3
    if-eq p2, v0, :cond_12

    .line 4
    .line 5
    const-class v0, Ljava/lang/Boolean;

    .line 6
    .line 7
    if-ne p2, v0, :cond_9

    .line 8
    .line 9
    goto :goto_12

    .line 10
    :cond_9
    invoke-static {p2}, LⳢ/Ⲩ;->ᡋ(Ljava/lang/reflect/Type;)LⳢ/Ⲩ;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    invoke-virtual {p1, p2}, L㠇/ⱍ;->䆛(LⳢ/Ⲩ;)L㠇/ϖ;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    return-object p1

    .line 19
    :cond_12
    :goto_12
    sget-object p1, Lⰱ/ᠰ;->ⱍ:L㠇/ϖ;

    .line 20
    .line 21
    return-object p1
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
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public Ⲩ(L㠇/ⱍ;LⳢ/Ⲩ;)L㠇/ϖ;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "L\u3807/\u2c4d;",
            "L\u2ce2/\u2ca8<",
            "TT;>;)",
            "L\u3807/\u03d6<",
            "TT;>;"
        }
    .end annotation

    .line 1
    invoke-virtual {p2}, LⳢ/Ⲩ;->㷘()Ljava/lang/reflect/Type;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p2}, LⳢ/Ⲩ;->ⰼ()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const-class v2, Ljava/util/Map;

    .line 10
    .line 11
    invoke-virtual {v2, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-nez v2, :cond_12

    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    return-object p1

    .line 19
    :cond_12
    invoke-static {v0, v1}, Lᮋ/ᡋ;->䅮(Ljava/lang/reflect/Type;Ljava/lang/Class;)[Ljava/lang/reflect/Type;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const/4 v1, 0x0

    .line 24
    aget-object v2, v0, v1

    .line 25
    .line 26
    invoke-virtual {p0, p1, v2}, Lⰱ/㫗;->ᡋ(L㠇/ⱍ;Ljava/lang/reflect/Type;)L㠇/ϖ;

    .line 27
    .line 28
    .line 29
    move-result-object v7

    .line 30
    const/4 v2, 0x1

    .line 31
    aget-object v3, v0, v2

    .line 32
    .line 33
    invoke-static {v3}, LⳢ/Ⲩ;->ᡋ(Ljava/lang/reflect/Type;)LⳢ/Ⲩ;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-virtual {p1, v3}, L㠇/ⱍ;->䆛(LⳢ/Ⲩ;)L㠇/ϖ;

    .line 38
    .line 39
    .line 40
    move-result-object v9

    .line 41
    iget-object v3, p0, Lⰱ/㫗;->ᡋ:Lᮋ/ⰼ;

    .line 42
    .line 43
    invoke-virtual {v3, p2}, Lᮋ/ⰼ;->ᡋ(LⳢ/Ⲩ;)Lᮋ/䅮;

    .line 44
    .line 45
    .line 46
    move-result-object v10

    .line 47
    new-instance v3, Lⰱ/㫗$Ⲩ;

    .line 48
    .line 49
    aget-object v6, v0, v1

    .line 50
    .line 51
    aget-object v8, v0, v2

    .line 52
    .line 53
    move-object v4, p0

    .line 54
    move-object v5, p1

    .line 55
    invoke-direct/range {v3 .. v10}, Lⰱ/㫗$Ⲩ;-><init>(Lⰱ/㫗;L㠇/ⱍ;Ljava/lang/reflect/Type;L㠇/ϖ;Ljava/lang/reflect/Type;L㠇/ϖ;Lᮋ/䅮;)V

    .line 56
    .line 57
    .line 58
    return-object v3
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method
