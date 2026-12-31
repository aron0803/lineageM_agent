.class public L㨲/ⵢ$䊑;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㨲/ॷ;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㨲/ⵢ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u4291"
.end annotation


# instance fields
.field public final ܟ:[L㨲/ॷ;

.field public final ⵢ:I


# direct methods
.method public constructor <init>([L㨲/ॷ;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, L㨲/ⵢ$䊑;->ܟ:[L㨲/ॷ;

    .line 5
    .line 6
    array-length v0, p1

    .line 7
    const/4 v1, 0x0

    .line 8
    :cond_7
    :goto_7
    add-int/lit8 v0, v0, -0x1

    .line 9
    .line 10
    if-ltz v0, :cond_17

    .line 11
    .line 12
    aget-object v2, p1, v0

    .line 13
    .line 14
    if-eqz v2, :cond_7

    .line 15
    .line 16
    invoke-interface {v2}, L㨲/ॷ;->ܟ()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-le v2, v1, :cond_7

    .line 21
    .line 22
    move v1, v2

    .line 23
    goto :goto_7

    .line 24
    :cond_17
    iput v1, p0, L㨲/ⵢ$䊑;->ⵢ:I

    .line 25
    .line 26
    return-void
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
.method public ҝ(L㨲/䊑;Ljava/lang/CharSequence;I)I
    .registers 13

    .line 1
    iget-object v0, p0, L㨲/ⵢ$䊑;->ܟ:[L㨲/ॷ;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    invoke-virtual {p1}, L㨲/䊑;->₼()Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    const/4 v3, 0x0

    .line 9
    const/4 v4, 0x0

    .line 10
    move v6, p3

    .line 11
    move v7, v6

    .line 12
    move v5, v3

    .line 13
    :goto_c
    if-ge v5, v1, :cond_41

    .line 14
    .line 15
    aget-object v8, v0, v5

    .line 16
    .line 17
    if-nez v8, :cond_17

    .line 18
    .line 19
    if-gt v6, p3, :cond_15

    .line 20
    .line 21
    return p3

    .line 22
    :cond_15
    const/4 v3, 0x1

    .line 23
    goto :goto_41

    .line 24
    :cond_17
    invoke-interface {v8, p1, p2, p3}, L㨲/ॷ;->ҝ(L㨲/䊑;Ljava/lang/CharSequence;I)I

    .line 25
    .line 26
    .line 27
    move-result v8

    .line 28
    if-lt v8, p3, :cond_35

    .line 29
    .line 30
    if-le v8, v6, :cond_3b

    .line 31
    .line 32
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-ge v8, v4, :cond_34

    .line 37
    .line 38
    add-int/lit8 v4, v5, 0x1

    .line 39
    .line 40
    if-ge v4, v1, :cond_34

    .line 41
    .line 42
    aget-object v4, v0, v4

    .line 43
    .line 44
    if-nez v4, :cond_2e

    .line 45
    .line 46
    goto :goto_34

    .line 47
    :cond_2e
    invoke-virtual {p1}, L㨲/䊑;->₼()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    move v6, v8

    .line 52
    goto :goto_3b

    .line 53
    :cond_34
    :goto_34
    return v8

    .line 54
    :cond_35
    if-gez v8, :cond_3b

    .line 55
    .line 56
    not-int v8, v8

    .line 57
    if-le v8, v7, :cond_3b

    .line 58
    .line 59
    move v7, v8

    .line 60
    :cond_3b
    :goto_3b
    invoke-virtual {p1, v2}, L㨲/䊑;->ᢟ(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    add-int/lit8 v5, v5, 0x1

    .line 64
    .line 65
    goto :goto_c

    .line 66
    :cond_41
    :goto_41
    if-gt v6, p3, :cond_4a

    .line 67
    .line 68
    if-ne v6, p3, :cond_48

    .line 69
    .line 70
    if-eqz v3, :cond_48

    .line 71
    .line 72
    goto :goto_4a

    .line 73
    :cond_48
    not-int p1, v7

    .line 74
    return p1

    .line 75
    :cond_4a
    :goto_4a
    if-eqz v4, :cond_4f

    .line 76
    .line 77
    invoke-virtual {p1, v4}, L㨲/䊑;->ᢟ(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    :cond_4f
    return v6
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

.method public ܟ()I
    .registers 2

    .line 1
    iget v0, p0, L㨲/ⵢ$䊑;->ⵢ:I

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
