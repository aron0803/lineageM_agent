.class public Lᨤ/ܟ$ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᨤ/ܟ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u1760"
.end annotation


# instance fields
.field public ҝ:Ljava/util/Date;

.field public ڃ:I

.field public final ܟ:L㔇/ቸ;

.field public ढ:Ljava/util/Date;

.field public ॷ:Ljava/lang/String;

.field public ᙝ:Ljava/lang/String;

.field public final ᝠ:J

.field public Ȿ:J

.field public ⵁ:J

.field public final ⵢ:L㔇/ᱞ;

.field public 䀂:Ljava/util/Date;

.field public 䊑:Ljava/lang/String;


# direct methods
.method public constructor <init>(JL㔇/ቸ;L㔇/ᱞ;)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lᨤ/ܟ$ᝠ;->ڃ:I

    .line 6
    .line 7
    iput-wide p1, p0, Lᨤ/ܟ$ᝠ;->ᝠ:J

    .line 8
    .line 9
    iput-object p3, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 10
    .line 11
    iput-object p4, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 12
    .line 13
    if-eqz p4, :cond_7a

    .line 14
    .line 15
    invoke-virtual {p4}, L㔇/ᱞ;->Ṡ()J

    .line 16
    .line 17
    .line 18
    move-result-wide p1

    .line 19
    iput-wide p1, p0, Lᨤ/ܟ$ᝠ;->Ȿ:J

    .line 20
    .line 21
    invoke-virtual {p4}, L㔇/ᱞ;->ᤑ()J

    .line 22
    .line 23
    .line 24
    move-result-wide p1

    .line 25
    iput-wide p1, p0, Lᨤ/ܟ$ᝠ;->ⵁ:J

    .line 26
    .line 27
    invoke-virtual {p4}, L㔇/ᱞ;->ቸ()L㔇/₼;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {p1}, L㔇/₼;->ढ()I

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    const/4 p3, 0x0

    .line 36
    :goto_23
    if-ge p3, p2, :cond_7a

    .line 37
    .line 38
    invoke-virtual {p1, p3}, L㔇/₼;->䊑(I)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p4

    .line 42
    invoke-virtual {p1, p3}, L㔇/₼;->Ȿ(I)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-string v2, "Date"

    .line 47
    .line 48
    invoke-virtual {v2, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    if-eqz v2, :cond_3e

    .line 53
    .line 54
    invoke-static {v1}, L㭛/䀂;->ܟ(Ljava/lang/String;)Ljava/util/Date;

    .line 55
    .line 56
    .line 57
    move-result-object p4

    .line 58
    iput-object p4, p0, Lᨤ/ܟ$ᝠ;->䀂:Ljava/util/Date;

    .line 59
    .line 60
    iput-object v1, p0, Lᨤ/ܟ$ᝠ;->䊑:Ljava/lang/String;

    .line 61
    .line 62
    goto :goto_77

    .line 63
    :cond_3e
    const-string v2, "Expires"

    .line 64
    .line 65
    invoke-virtual {v2, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    if-eqz v2, :cond_4d

    .line 70
    .line 71
    invoke-static {v1}, L㭛/䀂;->ܟ(Ljava/lang/String;)Ljava/util/Date;

    .line 72
    .line 73
    .line 74
    move-result-object p4

    .line 75
    iput-object p4, p0, Lᨤ/ܟ$ᝠ;->ढ:Ljava/util/Date;

    .line 76
    .line 77
    goto :goto_77

    .line 78
    :cond_4d
    const-string v2, "Last-Modified"

    .line 79
    .line 80
    invoke-virtual {v2, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    if-eqz v2, :cond_5e

    .line 85
    .line 86
    invoke-static {v1}, L㭛/䀂;->ܟ(Ljava/lang/String;)Ljava/util/Date;

    .line 87
    .line 88
    .line 89
    move-result-object p4

    .line 90
    iput-object p4, p0, Lᨤ/ܟ$ᝠ;->ҝ:Ljava/util/Date;

    .line 91
    .line 92
    iput-object v1, p0, Lᨤ/ܟ$ᝠ;->ᙝ:Ljava/lang/String;

    .line 93
    .line 94
    goto :goto_77

    .line 95
    :cond_5e
    const-string v2, "ETag"

    .line 96
    .line 97
    invoke-virtual {v2, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 98
    .line 99
    .line 100
    move-result v2

    .line 101
    if-eqz v2, :cond_69

    .line 102
    .line 103
    iput-object v1, p0, Lᨤ/ܟ$ᝠ;->ॷ:Ljava/lang/String;

    .line 104
    .line 105
    goto :goto_77

    .line 106
    :cond_69
    const-string v2, "Age"

    .line 107
    .line 108
    invoke-virtual {v2, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 109
    .line 110
    .line 111
    move-result p4

    .line 112
    if-eqz p4, :cond_77

    .line 113
    .line 114
    invoke-static {v1, v0}, L㭛/䊑;->䀂(Ljava/lang/String;I)I

    .line 115
    .line 116
    .line 117
    move-result p4

    .line 118
    iput p4, p0, Lᨤ/ܟ$ᝠ;->ڃ:I

    .line 119
    .line 120
    :cond_77
    :goto_77
    add-int/lit8 p3, p3, 0x1

    .line 121
    .line 122
    goto :goto_23

    .line 123
    :cond_7a
    return-void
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

.method public static 䊑(L㔇/ቸ;)Z
    .registers 2

    .line 1
    const-string v0, "If-Modified-Since"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, L㔇/ቸ;->ⵢ(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_13

    .line 8
    .line 9
    const-string v0, "If-None-Match"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, L㔇/ቸ;->ⵢ(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-eqz p0, :cond_11

    .line 16
    .line 17
    goto :goto_13

    .line 18
    :cond_11
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_13
    :goto_13
    const/4 p0, 0x1

    .line 21
    return p0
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
.method public final ҝ()Z
    .registers 3

    .line 1
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 2
    .line 3
    invoke-virtual {v0}, L㔇/ᱞ;->䈕()L㔇/䀂;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, L㔇/䀂;->䀂()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, -0x1

    .line 12
    if-ne v0, v1, :cond_13

    .line 13
    .line 14
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ढ:Ljava/util/Date;

    .line 15
    .line 16
    if-nez v0, :cond_13

    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    return v0

    .line 20
    :cond_13
    const/4 v0, 0x0

    .line 21
    return v0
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

.method public final ܟ()J
    .registers 8

    .line 1
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 2
    .line 3
    invoke-virtual {v0}, L㔇/ᱞ;->䈕()L㔇/䀂;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, L㔇/䀂;->䀂()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, -0x1

    .line 12
    if-eq v1, v2, :cond_19

    .line 13
    .line 14
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 15
    .line 16
    invoke-virtual {v0}, L㔇/䀂;->䀂()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    int-to-long v2, v0

    .line 21
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    return-wide v0

    .line 26
    :cond_19
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ढ:Ljava/util/Date;

    .line 27
    .line 28
    const-wide/16 v1, 0x0

    .line 29
    .line 30
    if-eqz v0, :cond_37

    .line 31
    .line 32
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->䀂:Ljava/util/Date;

    .line 33
    .line 34
    if-eqz v0, :cond_28

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    .line 37
    .line 38
    .line 39
    move-result-wide v3

    .line 40
    goto :goto_2a

    .line 41
    :cond_28
    iget-wide v3, p0, Lᨤ/ܟ$ᝠ;->ⵁ:J

    .line 42
    .line 43
    :goto_2a
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ढ:Ljava/util/Date;

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    .line 46
    .line 47
    .line 48
    move-result-wide v5

    .line 49
    sub-long/2addr v5, v3

    .line 50
    cmp-long v0, v5, v1

    .line 51
    .line 52
    if-lez v0, :cond_36

    .line 53
    .line 54
    return-wide v5

    .line 55
    :cond_36
    return-wide v1

    .line 56
    :cond_37
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ҝ:Ljava/util/Date;

    .line 57
    .line 58
    if-eqz v0, :cond_65

    .line 59
    .line 60
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 61
    .line 62
    invoke-virtual {v0}, L㔇/ᱞ;->သ()L㔇/ቸ;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-virtual {v0}, L㔇/ቸ;->ढ()L㔇/ᵋ;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-virtual {v0}, L㔇/ᵋ;->ძ()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    if-nez v0, :cond_65

    .line 75
    .line 76
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->䀂:Ljava/util/Date;

    .line 77
    .line 78
    if-eqz v0, :cond_54

    .line 79
    .line 80
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    .line 81
    .line 82
    .line 83
    move-result-wide v3

    .line 84
    goto :goto_56

    .line 85
    :cond_54
    iget-wide v3, p0, Lᨤ/ܟ$ᝠ;->Ȿ:J

    .line 86
    .line 87
    :goto_56
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ҝ:Ljava/util/Date;

    .line 88
    .line 89
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    .line 90
    .line 91
    .line 92
    move-result-wide v5

    .line 93
    sub-long/2addr v3, v5

    .line 94
    cmp-long v0, v3, v1

    .line 95
    .line 96
    if-lez v0, :cond_65

    .line 97
    .line 98
    const-wide/16 v0, 0xa

    .line 99
    .line 100
    div-long/2addr v3, v0

    .line 101
    return-wide v3

    .line 102
    :cond_65
    return-wide v1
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
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
.end method

.method public final ᝠ()J
    .registers 10

    .line 1
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->䀂:Ljava/util/Date;

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    if-eqz v0, :cond_11

    .line 6
    .line 7
    iget-wide v3, p0, Lᨤ/ܟ$ᝠ;->ⵁ:J

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v5

    .line 13
    sub-long/2addr v3, v5

    .line 14
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    :cond_11
    iget v0, p0, Lᨤ/ܟ$ᝠ;->ڃ:I

    .line 19
    .line 20
    const/4 v3, -0x1

    .line 21
    if-eq v0, v3, :cond_21

    .line 22
    .line 23
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 24
    .line 25
    int-to-long v4, v0

    .line 26
    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 27
    .line 28
    .line 29
    move-result-wide v3

    .line 30
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 31
    .line 32
    .line 33
    move-result-wide v1

    .line 34
    :cond_21
    iget-wide v3, p0, Lᨤ/ܟ$ᝠ;->ⵁ:J

    .line 35
    .line 36
    iget-wide v5, p0, Lᨤ/ܟ$ᝠ;->Ȿ:J

    .line 37
    .line 38
    sub-long v5, v3, v5

    .line 39
    .line 40
    iget-wide v7, p0, Lᨤ/ܟ$ᝠ;->ᝠ:J

    .line 41
    .line 42
    sub-long/2addr v7, v3

    .line 43
    add-long/2addr v1, v5

    .line 44
    add-long/2addr v1, v7

    .line 45
    return-wide v1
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
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
.end method

.method public ⵢ()Lᨤ/ܟ;
    .registers 3

    .line 1
    invoke-virtual {p0}, Lᨤ/ܟ$ᝠ;->䀂()Lᨤ/ܟ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, v0, Lᨤ/ܟ;->ᝠ:L㔇/ቸ;

    .line 6
    .line 7
    if-eqz v1, :cond_1a

    .line 8
    .line 9
    iget-object v1, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 10
    .line 11
    invoke-virtual {v1}, L㔇/ቸ;->ܟ()L㔇/䀂;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {v1}, L㔇/䀂;->ⵁ()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_1a

    .line 20
    .line 21
    new-instance v0, Lᨤ/ܟ;

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-direct {v0, v1, v1}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 25
    .line 26
    .line 27
    :cond_1a
    return-object v0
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

.method public final 䀂()Lᨤ/ܟ;
    .registers 14

    .line 1
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_d

    .line 5
    .line 6
    new-instance v0, Lᨤ/ܟ;

    .line 7
    .line 8
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 9
    .line 10
    invoke-direct {v0, v2, v1}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 11
    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_d
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 15
    .line 16
    invoke-virtual {v0}, L㔇/ቸ;->䊑()Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_25

    .line 21
    .line 22
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 23
    .line 24
    invoke-virtual {v0}, L㔇/ᱞ;->ძ()L㔇/ي;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    if-nez v0, :cond_25

    .line 29
    .line 30
    new-instance v0, Lᨤ/ܟ;

    .line 31
    .line 32
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 33
    .line 34
    invoke-direct {v0, v2, v1}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 35
    .line 36
    .line 37
    return-object v0

    .line 38
    :cond_25
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 39
    .line 40
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 41
    .line 42
    invoke-static {v0, v2}, Lᨤ/ܟ;->ᝠ(L㔇/ᱞ;L㔇/ቸ;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-nez v0, :cond_37

    .line 47
    .line 48
    new-instance v0, Lᨤ/ܟ;

    .line 49
    .line 50
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 51
    .line 52
    invoke-direct {v0, v2, v1}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 53
    .line 54
    .line 55
    return-object v0

    .line 56
    :cond_37
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 57
    .line 58
    invoke-virtual {v0}, L㔇/ቸ;->ܟ()L㔇/䀂;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    invoke-virtual {v0}, L㔇/䀂;->ढ()Z

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    if-nez v2, :cond_11f

    .line 67
    .line 68
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 69
    .line 70
    invoke-static {v2}, Lᨤ/ܟ$ᝠ;->䊑(L㔇/ቸ;)Z

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    if-eqz v2, :cond_4d

    .line 75
    .line 76
    goto/16 :goto_11f

    .line 77
    .line 78
    :cond_4d
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 79
    .line 80
    invoke-virtual {v2}, L㔇/ᱞ;->䈕()L㔇/䀂;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    invoke-virtual {p0}, Lᨤ/ܟ$ᝠ;->ᝠ()J

    .line 85
    .line 86
    .line 87
    move-result-wide v3

    .line 88
    invoke-virtual {p0}, Lᨤ/ܟ$ᝠ;->ܟ()J

    .line 89
    .line 90
    .line 91
    move-result-wide v5

    .line 92
    invoke-virtual {v0}, L㔇/䀂;->䀂()I

    .line 93
    .line 94
    .line 95
    move-result v7

    .line 96
    const/4 v8, -0x1

    .line 97
    if-eq v7, v8, :cond_71

    .line 98
    .line 99
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 100
    .line 101
    invoke-virtual {v0}, L㔇/䀂;->䀂()I

    .line 102
    .line 103
    .line 104
    move-result v9

    .line 105
    int-to-long v9, v9

    .line 106
    invoke-virtual {v7, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 107
    .line 108
    .line 109
    move-result-wide v9

    .line 110
    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 111
    .line 112
    .line 113
    move-result-wide v5

    .line 114
    :cond_71
    invoke-virtual {v0}, L㔇/䀂;->ҝ()I

    .line 115
    .line 116
    .line 117
    move-result v7

    .line 118
    const-wide/16 v9, 0x0

    .line 119
    .line 120
    if-eq v7, v8, :cond_85

    .line 121
    .line 122
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 123
    .line 124
    invoke-virtual {v0}, L㔇/䀂;->ҝ()I

    .line 125
    .line 126
    .line 127
    move-result v11

    .line 128
    int-to-long v11, v11

    .line 129
    invoke-virtual {v7, v11, v12}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 130
    .line 131
    .line 132
    move-result-wide v11

    .line 133
    goto :goto_86

    .line 134
    :cond_85
    move-wide v11, v9

    .line 135
    :goto_86
    invoke-virtual {v2}, L㔇/䀂;->ᙝ()Z

    .line 136
    .line 137
    .line 138
    move-result v7

    .line 139
    if-nez v7, :cond_9d

    .line 140
    .line 141
    invoke-virtual {v0}, L㔇/䀂;->䊑()I

    .line 142
    .line 143
    .line 144
    move-result v7

    .line 145
    if-eq v7, v8, :cond_9d

    .line 146
    .line 147
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 148
    .line 149
    invoke-virtual {v0}, L㔇/䀂;->䊑()I

    .line 150
    .line 151
    .line 152
    move-result v0

    .line 153
    int-to-long v8, v0

    .line 154
    invoke-virtual {v7, v8, v9}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 155
    .line 156
    .line 157
    move-result-wide v9

    .line 158
    :cond_9d
    invoke-virtual {v2}, L㔇/䀂;->ढ()Z

    .line 159
    .line 160
    .line 161
    move-result v0

    .line 162
    if-nez v0, :cond_d6

    .line 163
    .line 164
    add-long/2addr v11, v3

    .line 165
    add-long/2addr v9, v5

    .line 166
    cmp-long v0, v11, v9

    .line 167
    .line 168
    if-gez v0, :cond_d6

    .line 169
    .line 170
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 171
    .line 172
    invoke-virtual {v0}, L㔇/ᱞ;->ᱞ()L㔇/ᱞ$ᝠ;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    cmp-long v2, v11, v5

    .line 177
    .line 178
    const-string v5, "Warning"

    .line 179
    .line 180
    if-ltz v2, :cond_ba

    .line 181
    .line 182
    const-string v2, "110 HttpURLConnection \"Response is stale\""

    .line 183
    .line 184
    invoke-virtual {v0, v5, v2}, L㔇/ᱞ$ᝠ;->ᝠ(Ljava/lang/String;Ljava/lang/String;)L㔇/ᱞ$ᝠ;

    .line 185
    .line 186
    .line 187
    :cond_ba
    const-wide/32 v6, 0x5265c00

    .line 188
    .line 189
    .line 190
    cmp-long v2, v3, v6

    .line 191
    .line 192
    if-lez v2, :cond_cc

    .line 193
    .line 194
    invoke-virtual {p0}, Lᨤ/ܟ$ᝠ;->ҝ()Z

    .line 195
    .line 196
    .line 197
    move-result v2

    .line 198
    if-eqz v2, :cond_cc

    .line 199
    .line 200
    const-string v2, "113 HttpURLConnection \"Heuristic expiration\""

    .line 201
    .line 202
    invoke-virtual {v0, v5, v2}, L㔇/ᱞ$ᝠ;->ᝠ(Ljava/lang/String;Ljava/lang/String;)L㔇/ᱞ$ᝠ;

    .line 203
    .line 204
    .line 205
    :cond_cc
    new-instance v2, Lᨤ/ܟ;

    .line 206
    .line 207
    invoke-virtual {v0}, L㔇/ᱞ$ᝠ;->ⵢ()L㔇/ᱞ;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    invoke-direct {v2, v1, v0}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 212
    .line 213
    .line 214
    return-object v2

    .line 215
    :cond_d6
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ॷ:Ljava/lang/String;

    .line 216
    .line 217
    if-eqz v0, :cond_dd

    .line 218
    .line 219
    const-string v1, "If-None-Match"

    .line 220
    .line 221
    goto :goto_ee

    .line 222
    :cond_dd
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ҝ:Ljava/util/Date;

    .line 223
    .line 224
    const-string v2, "If-Modified-Since"

    .line 225
    .line 226
    if-eqz v0, :cond_e7

    .line 227
    .line 228
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ᙝ:Ljava/lang/String;

    .line 229
    .line 230
    :goto_e5
    move-object v1, v2

    .line 231
    goto :goto_ee

    .line 232
    :cond_e7
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->䀂:Ljava/util/Date;

    .line 233
    .line 234
    if-eqz v0, :cond_117

    .line 235
    .line 236
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->䊑:Ljava/lang/String;

    .line 237
    .line 238
    goto :goto_e5

    .line 239
    :goto_ee
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 240
    .line 241
    invoke-virtual {v2}, L㔇/ቸ;->䀂()L㔇/₼;

    .line 242
    .line 243
    .line 244
    move-result-object v2

    .line 245
    invoke-virtual {v2}, L㔇/₼;->ҝ()L㔇/₼$ᝠ;

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    sget-object v3, Lन/ᝠ;->ᝠ:Lन/ᝠ;

    .line 250
    .line 251
    invoke-virtual {v3, v2, v1, v0}, Lन/ᝠ;->ܟ(L㔇/₼$ᝠ;Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    .line 253
    .line 254
    iget-object v0, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 255
    .line 256
    invoke-virtual {v0}, L㔇/ቸ;->ᙝ()L㔇/ቸ$ᝠ;

    .line 257
    .line 258
    .line 259
    move-result-object v0

    .line 260
    invoke-virtual {v2}, L㔇/₼$ᝠ;->䀂()L㔇/₼;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    invoke-virtual {v0, v1}, L㔇/ቸ$ᝠ;->ⵢ(L㔇/₼;)L㔇/ቸ$ᝠ;

    .line 265
    .line 266
    .line 267
    move-result-object v0

    .line 268
    invoke-virtual {v0}, L㔇/ቸ$ᝠ;->ᝠ()L㔇/ቸ;

    .line 269
    .line 270
    .line 271
    move-result-object v0

    .line 272
    new-instance v1, Lᨤ/ܟ;

    .line 273
    .line 274
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ⵢ:L㔇/ᱞ;

    .line 275
    .line 276
    invoke-direct {v1, v0, v2}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 277
    .line 278
    .line 279
    return-object v1

    .line 280
    :cond_117
    new-instance v0, Lᨤ/ܟ;

    .line 281
    .line 282
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 283
    .line 284
    invoke-direct {v0, v2, v1}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 285
    .line 286
    .line 287
    return-object v0

    .line 288
    :cond_11f
    :goto_11f
    new-instance v0, Lᨤ/ܟ;

    .line 289
    .line 290
    iget-object v2, p0, Lᨤ/ܟ$ᝠ;->ܟ:L㔇/ቸ;

    .line 291
    .line 292
    invoke-direct {v0, v2, v1}, Lᨤ/ܟ;-><init>(L㔇/ቸ;L㔇/ᱞ;)V

    .line 293
    .line 294
    .line 295
    return-object v0
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
.end method
