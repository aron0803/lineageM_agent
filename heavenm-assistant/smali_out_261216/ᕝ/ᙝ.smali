.class public Lᕝ/ᙝ;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static ᝠ(Landroid/graphics/Point;Ljava/util/List;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Point;",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;)Z"
        }
    .end annotation

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    add-int/lit8 v1, v0, -0x1

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    move v3, v1

    .line 9
    move v1, v2

    .line 10
    move v4, v1

    .line 11
    :goto_a
    if-ge v1, v0, :cond_54

    .line 12
    .line 13
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    check-cast v5, Landroid/graphics/Point;

    .line 18
    .line 19
    iget v5, v5, Landroid/graphics/Point;->x:I

    .line 20
    .line 21
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v6

    .line 25
    check-cast v6, Landroid/graphics/Point;

    .line 26
    .line 27
    iget v6, v6, Landroid/graphics/Point;->y:I

    .line 28
    .line 29
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v7

    .line 33
    check-cast v7, Landroid/graphics/Point;

    .line 34
    .line 35
    iget v7, v7, Landroid/graphics/Point;->x:I

    .line 36
    .line 37
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    check-cast v3, Landroid/graphics/Point;

    .line 42
    .line 43
    iget v3, v3, Landroid/graphics/Point;->y:I

    .line 44
    .line 45
    sub-int/2addr v7, v5

    .line 46
    iget v8, p0, Landroid/graphics/Point;->y:I

    .line 47
    .line 48
    sub-int v9, v8, v6

    .line 49
    .line 50
    mul-int/2addr v7, v9

    .line 51
    int-to-double v9, v7

    .line 52
    sub-int v7, v3, v6

    .line 53
    .line 54
    int-to-double v11, v7

    .line 55
    div-double/2addr v9, v11

    .line 56
    int-to-double v11, v5

    .line 57
    add-double/2addr v9, v11

    .line 58
    const/4 v5, 0x1

    .line 59
    if-le v6, v8, :cond_3e

    .line 60
    .line 61
    move v6, v5

    .line 62
    goto :goto_3f

    .line 63
    :cond_3e
    move v6, v2

    .line 64
    :goto_3f
    if-le v3, v8, :cond_42

    .line 65
    .line 66
    goto :goto_43

    .line 67
    :cond_42
    move v5, v2

    .line 68
    :goto_43
    if-eq v6, v5, :cond_4e

    .line 69
    .line 70
    iget v3, p0, Landroid/graphics/Point;->x:I

    .line 71
    .line 72
    int-to-double v5, v3

    .line 73
    cmpg-double v3, v5, v9

    .line 74
    .line 75
    if-gez v3, :cond_4e

    .line 76
    .line 77
    xor-int/lit8 v4, v4, 0x1

    .line 78
    .line 79
    :cond_4e
    add-int/lit8 v3, v1, 0x1

    .line 80
    .line 81
    move v13, v3

    .line 82
    move v3, v1

    .line 83
    move v1, v13

    .line 84
    goto :goto_a

    .line 85
    :cond_54
    return v4
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method
