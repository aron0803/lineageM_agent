.class public Lⲻ/Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public Ⲩ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "L\u2cbb/\u184b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lⲻ/Ⲩ;->Ⲩ:Ljava/util/List;

    .line 10
    .line 11
    return-void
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

.method public static ᡋ(Ljava/lang/String;)Lⲻ/Ⲩ;
    .registers 19

    .line 1
    new-instance v0, Lⲻ/Ⲩ;

    .line 2
    .line 3
    invoke-direct {v0}, Lⲻ/Ⲩ;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "\\n"

    .line 7
    .line 8
    move-object/from16 v2, p0

    .line 9
    .line 10
    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    array-length v2, v1

    .line 15
    const/4 v3, 0x0

    .line 16
    move v4, v3

    .line 17
    :goto_10
    if-ge v4, v2, :cond_9f

    .line 18
    .line 19
    aget-object v5, v1, v4

    .line 20
    .line 21
    const-string v6, "\\$"

    .line 22
    .line 23
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    array-length v6, v5

    .line 28
    const/4 v7, 0x4

    .line 29
    if-ne v6, v7, :cond_97

    .line 30
    .line 31
    aget-object v6, v5, v3

    .line 32
    .line 33
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    const/4 v8, 0x2

    .line 38
    aget-object v9, v5, v8

    .line 39
    .line 40
    const-string v10, "\\."

    .line 41
    .line 42
    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v9

    .line 46
    aget-object v8, v9, v8

    .line 47
    .line 48
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result v8

    .line 52
    const/4 v9, 0x3

    .line 53
    aget-object v9, v5, v9

    .line 54
    .line 55
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result v9

    .line 59
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 60
    .line 61
    .line 62
    move-result v10

    .line 63
    mul-int/2addr v10, v7

    .line 64
    div-int/2addr v10, v9

    .line 65
    mul-int v11, v9, v10

    .line 66
    .line 67
    new-array v12, v11, [B

    .line 68
    .line 69
    move v13, v3

    .line 70
    move v14, v13

    .line 71
    :goto_46
    if-ge v13, v11, :cond_75

    .line 72
    .line 73
    invoke-virtual {v6, v14}, Ljava/lang/String;->charAt(I)C

    .line 74
    .line 75
    .line 76
    move-result v16

    .line 77
    move/from16 p0, v3

    .line 78
    .line 79
    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    const/16 v16, 0x1

    .line 84
    .line 85
    const/16 v15, 0x10

    .line 86
    .line 87
    invoke-static {v3, v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 88
    .line 89
    .line 90
    move-result v3

    .line 91
    move/from16 v15, p0

    .line 92
    .line 93
    :goto_5c
    if-ge v13, v11, :cond_70

    .line 94
    .line 95
    if-ge v15, v7, :cond_70

    .line 96
    .line 97
    and-int/lit8 v17, v3, 0x8

    .line 98
    .line 99
    if-lez v17, :cond_67

    .line 100
    .line 101
    aput-byte v16, v12, v13

    .line 102
    .line 103
    goto :goto_69

    .line 104
    :cond_67
    aput-byte p0, v12, v13

    .line 105
    .line 106
    :goto_69
    shl-int/lit8 v3, v3, 0x1

    .line 107
    .line 108
    add-int/lit8 v13, v13, 0x1

    .line 109
    .line 110
    add-int/lit8 v15, v15, 0x1

    .line 111
    .line 112
    goto :goto_5c

    .line 113
    :cond_70
    add-int/lit8 v14, v14, 0x1

    .line 114
    .line 115
    move/from16 v3, p0

    .line 116
    .line 117
    goto :goto_46

    .line 118
    :cond_75
    move/from16 p0, v3

    .line 119
    .line 120
    const/16 v16, 0x1

    .line 121
    .line 122
    new-instance v3, Lⲻ/ᡋ;

    .line 123
    .line 124
    invoke-direct {v3}, Lⲻ/ᡋ;-><init>()V

    .line 125
    .line 126
    .line 127
    aget-object v5, v5, v16

    .line 128
    .line 129
    invoke-virtual {v3, v5}, Lⲻ/ᡋ;->ᡋ(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v3, v9}, Lⲻ/ᡋ;->Ⲩ(I)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v3, v10}, Lⲻ/ᡋ;->ⱍ(I)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v3, v12}, Lⲻ/ᡋ;->ⰼ([B)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v3, v8}, Lⲻ/ᡋ;->Խ(I)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v0}, Lⲻ/Ⲩ;->Ⲩ()Ljava/util/List;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    goto :goto_99

    .line 152
    :cond_97
    move/from16 p0, v3

    .line 153
    .line 154
    :goto_99
    add-int/lit8 v4, v4, 0x1

    .line 155
    .line 156
    move/from16 v3, p0

    .line 157
    .line 158
    goto/16 :goto_10

    .line 159
    .line 160
    :cond_9f
    return-object v0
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
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
.end method


# virtual methods
.method public Ⲩ()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "L\u2cbb/\u184b;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lⲻ/Ⲩ;->Ⲩ:Ljava/util/List;

    .line 2
    .line 3
    return-object v0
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
