.class public abstract L㨲/ⵢ$ҝ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㨲/ㅌ;
.implements L㨲/ॷ;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㨲/ⵢ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "\u049d"
.end annotation


# instance fields
.field public final ܟ:L䋾/䀂;

.field public final ⵢ:I

.field public final 䀂:Z


# direct methods
.method public constructor <init>(L䋾/䀂;IZ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, L㨲/ⵢ$ҝ;->ܟ:L䋾/䀂;

    .line 5
    .line 6
    iput p2, p0, L㨲/ⵢ$ҝ;->ⵢ:I

    .line 7
    .line 8
    iput-boolean p3, p0, L㨲/ⵢ$ҝ;->䀂:Z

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
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
.end method


# virtual methods
.method public ҝ(L㨲/䊑;Ljava/lang/CharSequence;I)I
    .registers 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move/from16 v2, p3

    .line 6
    .line 7
    iget v3, v0, L㨲/ⵢ$ҝ;->ⵢ:I

    .line 8
    .line 9
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    sub-int/2addr v4, v2

    .line 14
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    const/4 v4, 0x0

    .line 19
    move v5, v4

    .line 20
    move v6, v5

    .line 21
    move v7, v6

    .line 22
    :goto_15
    const/16 v8, 0x30

    .line 23
    .line 24
    if-ge v5, v3, :cond_64

    .line 25
    .line 26
    add-int v9, v2, v5

    .line 27
    .line 28
    invoke-interface {v1, v9}, Ljava/lang/CharSequence;->charAt(I)C

    .line 29
    .line 30
    .line 31
    move-result v10

    .line 32
    const/16 v11, 0x39

    .line 33
    .line 34
    if-nez v5, :cond_5c

    .line 35
    .line 36
    const/16 v12, 0x2b

    .line 37
    .line 38
    const/16 v13, 0x2d

    .line 39
    .line 40
    if-eq v10, v13, :cond_2b

    .line 41
    .line 42
    if-ne v10, v12, :cond_5c

    .line 43
    .line 44
    :cond_2b
    iget-boolean v14, v0, L㨲/ⵢ$ҝ;->䀂:Z

    .line 45
    .line 46
    if-eqz v14, :cond_5c

    .line 47
    .line 48
    const/4 v6, 0x1

    .line 49
    if-ne v10, v13, :cond_34

    .line 50
    .line 51
    move v7, v6

    .line 52
    goto :goto_35

    .line 53
    :cond_34
    move v7, v4

    .line 54
    :goto_35
    if-ne v10, v12, :cond_38

    .line 55
    .line 56
    goto :goto_39

    .line 57
    :cond_38
    move v6, v4

    .line 58
    :goto_39
    add-int/lit8 v10, v5, 0x1

    .line 59
    .line 60
    if-ge v10, v3, :cond_58

    .line 61
    .line 62
    add-int/lit8 v9, v9, 0x1

    .line 63
    .line 64
    invoke-interface {v1, v9}, Ljava/lang/CharSequence;->charAt(I)C

    .line 65
    .line 66
    .line 67
    move-result v9

    .line 68
    if-lt v9, v8, :cond_58

    .line 69
    .line 70
    if-le v9, v11, :cond_48

    .line 71
    .line 72
    goto :goto_58

    .line 73
    :cond_48
    add-int/lit8 v3, v3, 0x1

    .line 74
    .line 75
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    sub-int/2addr v5, v2

    .line 80
    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    .line 81
    .line 82
    .line 83
    move-result v3

    .line 84
    move v5, v7

    .line 85
    move v7, v6

    .line 86
    move v6, v5

    .line 87
    move v5, v10

    .line 88
    goto :goto_15

    .line 89
    :cond_58
    :goto_58
    move v15, v7

    .line 90
    move v7, v6

    .line 91
    move v6, v15

    .line 92
    goto :goto_64

    .line 93
    :cond_5c
    if-lt v10, v8, :cond_64

    .line 94
    .line 95
    if-le v10, v11, :cond_61

    .line 96
    .line 97
    goto :goto_64

    .line 98
    :cond_61
    add-int/lit8 v5, v5, 0x1

    .line 99
    .line 100
    goto :goto_15

    .line 101
    :cond_64
    :goto_64
    if-nez v5, :cond_68

    .line 102
    .line 103
    not-int v1, v2

    .line 104
    return v1

    .line 105
    :cond_68
    const/16 v3, 0x9

    .line 106
    .line 107
    if-lt v5, v3, :cond_8e

    .line 108
    .line 109
    if-eqz v7, :cond_7e

    .line 110
    .line 111
    add-int/lit8 v3, v2, 0x1

    .line 112
    .line 113
    add-int/2addr v2, v5

    .line 114
    invoke-interface {v1, v3, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 123
    .line 124
    .line 125
    move-result v1

    .line 126
    goto :goto_b8

    .line 127
    :cond_7e
    add-int v3, v2, v5

    .line 128
    .line 129
    invoke-interface {v1, v2, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v1

    .line 137
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 138
    .line 139
    .line 140
    move-result v1

    .line 141
    move v2, v3

    .line 142
    goto :goto_b8

    .line 143
    :cond_8e
    if-nez v6, :cond_95

    .line 144
    .line 145
    if-eqz v7, :cond_93

    .line 146
    .line 147
    goto :goto_95

    .line 148
    :cond_93
    move v3, v2

    .line 149
    goto :goto_97

    .line 150
    :cond_95
    :goto_95
    add-int/lit8 v3, v2, 0x1

    .line 151
    .line 152
    :goto_97
    add-int/lit8 v4, v3, 0x1

    .line 153
    .line 154
    :try_start_99
    invoke-interface {v1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    .line 155
    .line 156
    .line 157
    move-result v3
    :try_end_9d
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_99 .. :try_end_9d} :catch_c0

    .line 158
    sub-int/2addr v3, v8

    .line 159
    add-int/2addr v2, v5

    .line 160
    :goto_9f
    if-ge v4, v2, :cond_b3

    .line 161
    .line 162
    shl-int/lit8 v5, v3, 0x3

    .line 163
    .line 164
    shl-int/lit8 v3, v3, 0x1

    .line 165
    .line 166
    add-int/2addr v5, v3

    .line 167
    add-int/lit8 v3, v4, 0x1

    .line 168
    .line 169
    invoke-interface {v1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    .line 170
    .line 171
    .line 172
    move-result v4

    .line 173
    add-int/2addr v5, v4

    .line 174
    add-int/lit8 v4, v5, -0x30

    .line 175
    .line 176
    move v15, v4

    .line 177
    move v4, v3

    .line 178
    move v3, v15

    .line 179
    goto :goto_9f

    .line 180
    :cond_b3
    if-eqz v6, :cond_b7

    .line 181
    .line 182
    neg-int v1, v3

    .line 183
    goto :goto_b8

    .line 184
    :cond_b7
    move v1, v3

    .line 185
    :goto_b8
    iget-object v3, v0, L㨲/ⵢ$ҝ;->ܟ:L䋾/䀂;

    .line 186
    .line 187
    move-object/from16 v4, p1

    .line 188
    .line 189
    invoke-virtual {v4, v3, v1}, L㨲/䊑;->㳰(L䋾/䀂;I)V

    .line 190
    .line 191
    .line 192
    return v2

    .line 193
    :catch_c0
    not-int v1, v2

    .line 194
    return v1
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
.end method

.method public ܟ()I
    .registers 2

    .line 1
    iget v0, p0, L㨲/ⵢ$ҝ;->ⵢ:I

    .line 2
    .line 3
    return v0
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
