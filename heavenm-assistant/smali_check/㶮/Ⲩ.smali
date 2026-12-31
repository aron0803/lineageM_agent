.class public final L㶮/Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㝨/ⲏ;


# instance fields
.field public final Ⲩ:L㝨/䆛;


# direct methods
.method public constructor <init>(L㝨/䆛;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, L㶮/Ⲩ;->Ⲩ:L㝨/䆛;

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
.method public final ᡋ(Ljava/util/List;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "L\u3768/\u3fca;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    const/4 v2, 0x0

    .line 11
    :goto_a
    if-ge v2, v1, :cond_2f

    .line 12
    .line 13
    if-lez v2, :cond_13

    .line 14
    .line 15
    const-string v3, "; "

    .line 16
    .line 17
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    :cond_13
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    check-cast v3, L㝨/㿊;

    .line 25
    .line 26
    invoke-virtual {v3}, L㝨/㿊;->ⰼ()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const/16 v4, 0x3d

    .line 34
    .line 35
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v3}, L㝨/㿊;->㭈()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    add-int/lit8 v2, v2, 0x1

    .line 46
    .line 47
    goto :goto_a

    .line 48
    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    return-object p1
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

.method public Ⲩ(L㝨/ⲏ$Ⲩ;)L㝨/䀻;
    .registers 12

    .line 1
    invoke-interface {p1}, L㝨/ⲏ$Ⲩ;->㷘()L㝨/ཝ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, L㝨/ཝ;->㫗()L㝨/ཝ$Ⲩ;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0}, L㝨/ཝ;->Ⲩ()L㝨/㔋;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    const-wide/16 v3, -0x1

    .line 14
    .line 15
    const-string v5, "Content-Type"

    .line 16
    .line 17
    const-string v6, "Content-Length"

    .line 18
    .line 19
    if-eqz v2, :cond_3e

    .line 20
    .line 21
    invoke-virtual {v2}, L㝨/㔋;->ᡋ()L㝨/ᐂ;

    .line 22
    .line 23
    .line 24
    move-result-object v7

    .line 25
    if-eqz v7, :cond_21

    .line 26
    .line 27
    invoke-virtual {v7}, L㝨/ᐂ;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v7

    .line 31
    invoke-virtual {v1, v5, v7}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 32
    .line 33
    .line 34
    :cond_21
    invoke-virtual {v2}, L㝨/㔋;->Ⲩ()J

    .line 35
    .line 36
    .line 37
    move-result-wide v7

    .line 38
    cmp-long v2, v7, v3

    .line 39
    .line 40
    const-string v9, "Transfer-Encoding"

    .line 41
    .line 42
    if-eqz v2, :cond_36

    .line 43
    .line 44
    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-virtual {v1, v6, v2}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v1, v9}, L㝨/ཝ$Ⲩ;->ⱍ(Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 52
    .line 53
    .line 54
    goto :goto_3e

    .line 55
    :cond_36
    const-string v2, "chunked"

    .line 56
    .line 57
    invoke-virtual {v1, v9, v2}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v1, v6}, L㝨/ཝ$Ⲩ;->ⱍ(Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 61
    .line 62
    .line 63
    :cond_3e
    :goto_3e
    const-string v2, "Host"

    .line 64
    .line 65
    invoke-virtual {v0, v2}, L㝨/ཝ;->ⰼ(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v7

    .line 69
    const/4 v8, 0x0

    .line 70
    if-nez v7, :cond_52

    .line 71
    .line 72
    invoke-virtual {v0}, L㝨/ཝ;->Խ()L㝨/Ṝ;

    .line 73
    .line 74
    .line 75
    move-result-object v7

    .line 76
    invoke-static {v7, v8}, Lݻ/䊌;->わ(L㝨/Ṝ;Z)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v7

    .line 80
    invoke-virtual {v1, v2, v7}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 81
    .line 82
    .line 83
    :cond_52
    const-string v2, "Connection"

    .line 84
    .line 85
    invoke-virtual {v0, v2}, L㝨/ཝ;->ⰼ(Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v7

    .line 89
    if-nez v7, :cond_5f

    .line 90
    .line 91
    const-string v7, "Keep-Alive"

    .line 92
    .line 93
    invoke-virtual {v1, v2, v7}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 94
    .line 95
    .line 96
    :cond_5f
    const-string v2, "Accept-Encoding"

    .line 97
    .line 98
    invoke-virtual {v0, v2}, L㝨/ཝ;->ⰼ(Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v7

    .line 102
    const-string v9, "gzip"

    .line 103
    .line 104
    if-nez v7, :cond_75

    .line 105
    .line 106
    const-string v7, "Range"

    .line 107
    .line 108
    invoke-virtual {v0, v7}, L㝨/ཝ;->ⰼ(Ljava/lang/String;)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v7

    .line 112
    if-nez v7, :cond_75

    .line 113
    .line 114
    invoke-virtual {v1, v2, v9}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 115
    .line 116
    .line 117
    const/4 v8, 0x1

    .line 118
    :cond_75
    iget-object v2, p0, L㶮/Ⲩ;->Ⲩ:L㝨/䆛;

    .line 119
    .line 120
    invoke-virtual {v0}, L㝨/ཝ;->Խ()L㝨/Ṝ;

    .line 121
    .line 122
    .line 123
    move-result-object v7

    .line 124
    invoke-interface {v2, v7}, L㝨/䆛;->Ⲩ(L㝨/Ṝ;)Ljava/util/List;

    .line 125
    .line 126
    .line 127
    move-result-object v2

    .line 128
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 129
    .line 130
    .line 131
    move-result v7

    .line 132
    if-nez v7, :cond_8e

    .line 133
    .line 134
    const-string v7, "Cookie"

    .line 135
    .line 136
    invoke-virtual {p0, v2}, L㶮/Ⲩ;->ᡋ(Ljava/util/List;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    invoke-virtual {v1, v7, v2}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 141
    .line 142
    .line 143
    :cond_8e
    const-string v2, "User-Agent"

    .line 144
    .line 145
    invoke-virtual {v0, v2}, L㝨/ཝ;->ⰼ(Ljava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v7

    .line 149
    if-nez v7, :cond_9d

    .line 150
    .line 151
    invoke-static {}, Lݻ/ⱍ;->Ⲩ()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v7

    .line 155
    invoke-virtual {v1, v2, v7}, L㝨/ཝ$Ⲩ;->ᡋ(Ljava/lang/String;Ljava/lang/String;)L㝨/ཝ$Ⲩ;

    .line 156
    .line 157
    .line 158
    :cond_9d
    invoke-virtual {v1}, L㝨/ཝ$Ⲩ;->Ⲩ()L㝨/ཝ;

    .line 159
    .line 160
    .line 161
    move-result-object v1

    .line 162
    invoke-interface {p1, v1}, L㝨/ⲏ$Ⲩ;->䊌(L㝨/ཝ;)L㝨/䀻;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    iget-object v1, p0, L㶮/Ⲩ;->Ⲩ:L㝨/䆛;

    .line 167
    .line 168
    invoke-virtual {v0}, L㝨/ཝ;->Խ()L㝨/Ṝ;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    invoke-virtual {p1}, L㝨/䀻;->㾾()L㝨/㬸;

    .line 173
    .line 174
    .line 175
    move-result-object v7

    .line 176
    invoke-static {v1, v2, v7}, L㶮/䊌;->䊌(L㝨/䆛;L㝨/Ṝ;L㝨/㬸;)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {p1}, L㝨/䀻;->㔋()L㝨/䀻$Ⲩ;

    .line 180
    .line 181
    .line 182
    move-result-object v1

    .line 183
    invoke-virtual {v1, v0}, L㝨/䀻$Ⲩ;->䅗(L㝨/ཝ;)L㝨/䀻$Ⲩ;

    .line 184
    .line 185
    .line 186
    move-result-object v0

    .line 187
    if-eqz v8, :cond_102

    .line 188
    .line 189
    const-string v1, "Content-Encoding"

    .line 190
    .line 191
    invoke-virtual {p1, v1}, L㝨/䀻;->ϖ(Ljava/lang/String;)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    invoke-virtual {v9, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result v2

    .line 199
    if-eqz v2, :cond_102

    .line 200
    .line 201
    invoke-static {p1}, L㶮/䊌;->ⰼ(L㝨/䀻;)Z

    .line 202
    .line 203
    .line 204
    move-result v2

    .line 205
    if-eqz v2, :cond_102

    .line 206
    .line 207
    new-instance v2, Lኵ/䅮;

    .line 208
    .line 209
    invoke-virtual {p1}, L㝨/䀻;->Խ()L㝨/㨒;

    .line 210
    .line 211
    .line 212
    move-result-object v7

    .line 213
    invoke-virtual {v7}, L㝨/㨒;->㾾()Lኵ/䊌;

    .line 214
    .line 215
    .line 216
    move-result-object v7

    .line 217
    invoke-direct {v2, v7}, Lኵ/䅮;-><init>(Lኵ/㧷;)V

    .line 218
    .line 219
    .line 220
    invoke-virtual {p1}, L㝨/䀻;->㾾()L㝨/㬸;

    .line 221
    .line 222
    .line 223
    move-result-object v7

    .line 224
    invoke-virtual {v7}, L㝨/㬸;->ⱍ()L㝨/㬸$Ⲩ;

    .line 225
    .line 226
    .line 227
    move-result-object v7

    .line 228
    invoke-virtual {v7, v1}, L㝨/㬸$Ⲩ;->䊌(Ljava/lang/String;)L㝨/㬸$Ⲩ;

    .line 229
    .line 230
    .line 231
    move-result-object v1

    .line 232
    invoke-virtual {v1, v6}, L㝨/㬸$Ⲩ;->䊌(Ljava/lang/String;)L㝨/㬸$Ⲩ;

    .line 233
    .line 234
    .line 235
    move-result-object v1

    .line 236
    invoke-virtual {v1}, L㝨/㬸$Ⲩ;->㷘()L㝨/㬸;

    .line 237
    .line 238
    .line 239
    move-result-object v1

    .line 240
    invoke-virtual {v0, v1}, L㝨/䀻$Ⲩ;->䅮(L㝨/㬸;)L㝨/䀻$Ⲩ;

    .line 241
    .line 242
    .line 243
    invoke-virtual {p1, v5}, L㝨/䀻;->ϖ(Ljava/lang/String;)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object p1

    .line 247
    new-instance v1, L㶮/Խ;

    .line 248
    .line 249
    invoke-static {v2}, Lኵ/㿊;->ᡋ(Lኵ/㧷;)Lኵ/䊌;

    .line 250
    .line 251
    .line 252
    move-result-object v2

    .line 253
    invoke-direct {v1, p1, v3, v4, v2}, L㶮/Խ;-><init>(Ljava/lang/String;JLኵ/䊌;)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v0, v1}, L㝨/䀻$Ⲩ;->ᡋ(L㝨/㨒;)L㝨/䀻$Ⲩ;

    .line 257
    .line 258
    .line 259
    :cond_102
    invoke-virtual {v0}, L㝨/䀻$Ⲩ;->ⰼ()L㝨/䀻;

    .line 260
    .line 261
    .line 262
    move-result-object p1

    .line 263
    return-object p1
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
