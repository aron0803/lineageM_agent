.class public final Lኵ/䆛;
.super Ljava/util/AbstractList;
.source "SourceFile"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "L\u12b5/\u2c4d;",
        ">;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# instance fields
.field public final ᡋ:[Lኵ/ⱍ;

.field public final ⰼ:[I


# direct methods
.method public constructor <init>([Lኵ/ⱍ;[I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lኵ/䆛;->ᡋ:[Lኵ/ⱍ;

    .line 5
    .line 6
    iput-object p2, p0, Lኵ/䆛;->ⰼ:[I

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

.method public static ⰼ(Lኵ/ⰼ;)I
    .registers 5

    .line 1
    invoke-virtual {p0}, Lኵ/ⰼ;->size()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const-wide/16 v2, 0x4

    .line 6
    .line 7
    div-long/2addr v0, v2

    .line 8
    long-to-int p0, v0

    .line 9
    return p0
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

.method public static Ⲩ(JLኵ/ⰼ;ILjava/util/List;IILjava/util/List;)V
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "L\u12b5/\u2c3c;",
            "I",
            "Ljava/util/List<",
            "L\u12b5/\u2c4d;",
            ">;II",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    move/from16 v1, p3

    .line 4
    .line 5
    move-object/from16 v5, p4

    .line 6
    .line 7
    move/from16 v2, p5

    .line 8
    .line 9
    move/from16 v10, p6

    .line 10
    .line 11
    move-object/from16 v8, p7

    .line 12
    .line 13
    if-ge v2, v10, :cond_1bb

    .line 14
    .line 15
    move v3, v2

    .line 16
    :goto_f
    if-ge v3, v10, :cond_26

    .line 17
    .line 18
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    check-cast v4, Lኵ/ⱍ;

    .line 23
    .line 24
    invoke-virtual {v4}, Lኵ/ⱍ;->size()I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-lt v4, v1, :cond_20

    .line 29
    .line 30
    add-int/lit8 v3, v3, 0x1

    .line 31
    .line 32
    goto :goto_f

    .line 33
    :cond_20
    new-instance v0, Ljava/lang/AssertionError;

    .line 34
    .line 35
    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    .line 36
    .line 37
    .line 38
    throw v0

    .line 39
    :cond_26
    invoke-interface/range {p4 .. p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    check-cast v3, Lኵ/ⱍ;

    .line 44
    .line 45
    add-int/lit8 v4, v10, -0x1

    .line 46
    .line 47
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    check-cast v4, Lኵ/ⱍ;

    .line 52
    .line 53
    invoke-virtual {v3}, Lኵ/ⱍ;->size()I

    .line 54
    .line 55
    .line 56
    move-result v6

    .line 57
    if-ne v1, v6, :cond_53

    .line 58
    .line 59
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    check-cast v3, Ljava/lang/Integer;

    .line 64
    .line 65
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 66
    .line 67
    .line 68
    move-result v3

    .line 69
    add-int/lit8 v2, v2, 0x1

    .line 70
    .line 71
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    check-cast v6, Lኵ/ⱍ;

    .line 76
    .line 77
    move-object/from16 v19, v6

    .line 78
    .line 79
    move v6, v2

    .line 80
    move v2, v3

    .line 81
    move-object/from16 v3, v19

    .line 82
    .line 83
    goto :goto_59

    .line 84
    :cond_53
    const/4 v6, -0x1

    .line 85
    move/from16 v19, v6

    .line 86
    .line 87
    move v6, v2

    .line 88
    move/from16 v2, v19

    .line 89
    .line 90
    :goto_59
    invoke-virtual {v3, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 91
    .line 92
    .line 93
    move-result v7

    .line 94
    invoke-virtual {v4, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    const-wide/16 v13, 0x2

    .line 99
    .line 100
    if-eq v7, v9, :cond_12b

    .line 101
    .line 102
    add-int/lit8 v3, v6, 0x1

    .line 103
    .line 104
    const/4 v4, 0x1

    .line 105
    :goto_68
    if-ge v3, v10, :cond_87

    .line 106
    .line 107
    add-int/lit8 v7, v3, -0x1

    .line 108
    .line 109
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v7

    .line 113
    check-cast v7, Lኵ/ⱍ;

    .line 114
    .line 115
    invoke-virtual {v7, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 116
    .line 117
    .line 118
    move-result v7

    .line 119
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v9

    .line 123
    check-cast v9, Lኵ/ⱍ;

    .line 124
    .line 125
    invoke-virtual {v9, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 126
    .line 127
    .line 128
    move-result v9

    .line 129
    if-eq v7, v9, :cond_84

    .line 130
    .line 131
    add-int/lit8 v4, v4, 0x1

    .line 132
    .line 133
    :cond_84
    add-int/lit8 v3, v3, 0x1

    .line 134
    .line 135
    goto :goto_68

    .line 136
    :cond_87
    invoke-static {v0}, Lኵ/䆛;->ⰼ(Lኵ/ⰼ;)I

    .line 137
    .line 138
    .line 139
    move-result v3

    .line 140
    const-wide/16 v15, -0x1

    .line 141
    .line 142
    int-to-long v11, v3

    .line 143
    add-long v11, p0, v11

    .line 144
    .line 145
    add-long/2addr v11, v13

    .line 146
    mul-int/lit8 v3, v4, 0x2

    .line 147
    .line 148
    int-to-long v13, v3

    .line 149
    add-long/2addr v11, v13

    .line 150
    invoke-virtual {v0, v4}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v0, v2}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 154
    .line 155
    .line 156
    move v2, v6

    .line 157
    :goto_9c
    if-ge v2, v10, :cond_c0

    .line 158
    .line 159
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v3

    .line 163
    check-cast v3, Lኵ/ⱍ;

    .line 164
    .line 165
    invoke-virtual {v3, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 166
    .line 167
    .line 168
    move-result v3

    .line 169
    if-eq v2, v6, :cond_b8

    .line 170
    .line 171
    add-int/lit8 v4, v2, -0x1

    .line 172
    .line 173
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v4

    .line 177
    check-cast v4, Lኵ/ⱍ;

    .line 178
    .line 179
    invoke-virtual {v4, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 180
    .line 181
    .line 182
    move-result v4

    .line 183
    if-eq v3, v4, :cond_bd

    .line 184
    .line 185
    :cond_b8
    and-int/lit16 v3, v3, 0xff

    .line 186
    .line 187
    invoke-virtual {v0, v3}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 188
    .line 189
    .line 190
    :cond_bd
    add-int/lit8 v2, v2, 0x1

    .line 191
    .line 192
    goto :goto_9c

    .line 193
    :cond_c0
    new-instance v4, Lኵ/ⰼ;

    .line 194
    .line 195
    invoke-direct {v4}, Lኵ/ⰼ;-><init>()V

    .line 196
    .line 197
    .line 198
    move v7, v6

    .line 199
    :goto_c6
    if-ge v7, v10, :cond_123

    .line 200
    .line 201
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    check-cast v2, Lኵ/ⱍ;

    .line 206
    .line 207
    invoke-virtual {v2, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 208
    .line 209
    .line 210
    move-result v2

    .line 211
    add-int/lit8 v3, v7, 0x1

    .line 212
    .line 213
    move v6, v3

    .line 214
    :goto_d5
    if-ge v6, v10, :cond_e7

    .line 215
    .line 216
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v9

    .line 220
    check-cast v9, Lኵ/ⱍ;

    .line 221
    .line 222
    invoke-virtual {v9, v1}, Lኵ/ⱍ;->㭈(I)B

    .line 223
    .line 224
    .line 225
    move-result v9

    .line 226
    if-eq v2, v9, :cond_e4

    .line 227
    .line 228
    goto :goto_e8

    .line 229
    :cond_e4
    add-int/lit8 v6, v6, 0x1

    .line 230
    .line 231
    goto :goto_d5

    .line 232
    :cond_e7
    move v6, v10

    .line 233
    :goto_e8
    if-ne v3, v6, :cond_109

    .line 234
    .line 235
    add-int/lit8 v2, v1, 0x1

    .line 236
    .line 237
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v3

    .line 241
    check-cast v3, Lኵ/ⱍ;

    .line 242
    .line 243
    invoke-virtual {v3}, Lኵ/ⱍ;->size()I

    .line 244
    .line 245
    .line 246
    move-result v3

    .line 247
    if-ne v2, v3, :cond_109

    .line 248
    .line 249
    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 250
    .line 251
    .line 252
    move-result-object v2

    .line 253
    check-cast v2, Ljava/lang/Integer;

    .line 254
    .line 255
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 256
    .line 257
    .line 258
    move-result v2

    .line 259
    invoke-virtual {v0, v2}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 260
    .line 261
    .line 262
    move-object v9, v8

    .line 263
    move-wide v2, v11

    .line 264
    move v8, v6

    .line 265
    goto :goto_11f

    .line 266
    :cond_109
    invoke-static {v4}, Lኵ/䆛;->ⰼ(Lኵ/ⰼ;)I

    .line 267
    .line 268
    .line 269
    move-result v2

    .line 270
    int-to-long v2, v2

    .line 271
    add-long/2addr v2, v11

    .line 272
    mul-long/2addr v2, v15

    .line 273
    long-to-int v2, v2

    .line 274
    invoke-virtual {v0, v2}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 275
    .line 276
    .line 277
    add-int/lit8 v5, v1, 0x1

    .line 278
    .line 279
    move-object v9, v8

    .line 280
    move-wide v2, v11

    .line 281
    move v8, v6

    .line 282
    move-object/from16 v6, p4

    .line 283
    .line 284
    invoke-static/range {v2 .. v9}, Lኵ/䆛;->Ⲩ(JLኵ/ⰼ;ILjava/util/List;IILjava/util/List;)V

    .line 285
    .line 286
    .line 287
    move-object v5, v6

    .line 288
    :goto_11f
    move-wide v11, v2

    .line 289
    move v7, v8

    .line 290
    move-object v8, v9

    .line 291
    goto :goto_c6

    .line 292
    :cond_123
    invoke-virtual {v4}, Lኵ/ⰼ;->size()J

    .line 293
    .line 294
    .line 295
    move-result-wide v1

    .line 296
    invoke-virtual {v0, v4, v1, v2}, Lኵ/ⰼ;->ᔫ(Lኵ/ⰼ;J)V

    .line 297
    .line 298
    .line 299
    return-void

    .line 300
    :cond_12b
    move-object v9, v8

    .line 301
    const-wide/16 v15, -0x1

    .line 302
    .line 303
    invoke-virtual {v3}, Lኵ/ⱍ;->size()I

    .line 304
    .line 305
    .line 306
    move-result v7

    .line 307
    invoke-virtual {v4}, Lኵ/ⱍ;->size()I

    .line 308
    .line 309
    .line 310
    move-result v8

    .line 311
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    .line 312
    .line 313
    .line 314
    move-result v7

    .line 315
    const/4 v8, 0x0

    .line 316
    move v11, v1

    .line 317
    :goto_13c
    if-ge v11, v7, :cond_151

    .line 318
    .line 319
    invoke-virtual {v3, v11}, Lኵ/ⱍ;->㭈(I)B

    .line 320
    .line 321
    .line 322
    move-result v12

    .line 323
    move-wide/from16 v17, v13

    .line 324
    .line 325
    invoke-virtual {v4, v11}, Lኵ/ⱍ;->㭈(I)B

    .line 326
    .line 327
    .line 328
    move-result v13

    .line 329
    if-ne v12, v13, :cond_153

    .line 330
    .line 331
    add-int/lit8 v8, v8, 0x1

    .line 332
    .line 333
    add-int/lit8 v11, v11, 0x1

    .line 334
    .line 335
    move-wide/from16 v13, v17

    .line 336
    .line 337
    goto :goto_13c

    .line 338
    :cond_151
    move-wide/from16 v17, v13

    .line 339
    .line 340
    :cond_153
    invoke-static {v0}, Lኵ/䆛;->ⰼ(Lኵ/ⰼ;)I

    .line 341
    .line 342
    .line 343
    move-result v4

    .line 344
    int-to-long v11, v4

    .line 345
    add-long v11, p0, v11

    .line 346
    .line 347
    add-long v11, v11, v17

    .line 348
    .line 349
    int-to-long v13, v8

    .line 350
    add-long/2addr v11, v13

    .line 351
    const-wide/16 v13, 0x1

    .line 352
    .line 353
    add-long/2addr v11, v13

    .line 354
    neg-int v4, v8

    .line 355
    invoke-virtual {v0, v4}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 356
    .line 357
    .line 358
    invoke-virtual {v0, v2}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 359
    .line 360
    .line 361
    move v2, v1

    .line 362
    :goto_169
    add-int v4, v1, v8

    .line 363
    .line 364
    if-ge v2, v4, :cond_179

    .line 365
    .line 366
    invoke-virtual {v3, v2}, Lኵ/ⱍ;->㭈(I)B

    .line 367
    .line 368
    .line 369
    move-result v4

    .line 370
    and-int/lit16 v4, v4, 0xff

    .line 371
    .line 372
    invoke-virtual {v0, v4}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 373
    .line 374
    .line 375
    add-int/lit8 v2, v2, 0x1

    .line 376
    .line 377
    goto :goto_169

    .line 378
    :cond_179
    add-int/lit8 v1, v6, 0x1

    .line 379
    .line 380
    if-ne v1, v10, :cond_19d

    .line 381
    .line 382
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 383
    .line 384
    .line 385
    move-result-object v1

    .line 386
    check-cast v1, Lኵ/ⱍ;

    .line 387
    .line 388
    invoke-virtual {v1}, Lኵ/ⱍ;->size()I

    .line 389
    .line 390
    .line 391
    move-result v1

    .line 392
    if-ne v4, v1, :cond_197

    .line 393
    .line 394
    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 395
    .line 396
    .line 397
    move-result-object v1

    .line 398
    check-cast v1, Ljava/lang/Integer;

    .line 399
    .line 400
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 401
    .line 402
    .line 403
    move-result v1

    .line 404
    invoke-virtual {v0, v1}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 405
    .line 406
    .line 407
    return-void

    .line 408
    :cond_197
    new-instance v0, Ljava/lang/AssertionError;

    .line 409
    .line 410
    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    .line 411
    .line 412
    .line 413
    throw v0

    .line 414
    :cond_19d
    new-instance v3, Lኵ/ⰼ;

    .line 415
    .line 416
    invoke-direct {v3}, Lኵ/ⰼ;-><init>()V

    .line 417
    .line 418
    .line 419
    invoke-static {v3}, Lኵ/䆛;->ⰼ(Lኵ/ⰼ;)I

    .line 420
    .line 421
    .line 422
    move-result v1

    .line 423
    int-to-long v1, v1

    .line 424
    add-long/2addr v1, v11

    .line 425
    mul-long/2addr v1, v15

    .line 426
    long-to-int v1, v1

    .line 427
    invoke-virtual {v0, v1}, Lኵ/ⰼ;->䂼(I)Lኵ/ⰼ;

    .line 428
    .line 429
    .line 430
    move-object v8, v9

    .line 431
    move v7, v10

    .line 432
    move-wide v1, v11

    .line 433
    invoke-static/range {v1 .. v8}, Lኵ/䆛;->Ⲩ(JLኵ/ⰼ;ILjava/util/List;IILjava/util/List;)V

    .line 434
    .line 435
    .line 436
    invoke-virtual {v3}, Lኵ/ⰼ;->size()J

    .line 437
    .line 438
    .line 439
    move-result-wide v1

    .line 440
    invoke-virtual {v0, v3, v1, v2}, Lኵ/ⰼ;->ᔫ(Lኵ/ⰼ;J)V

    .line 441
    .line 442
    .line 443
    return-void

    .line 444
    :cond_1bb
    new-instance v0, Ljava/lang/AssertionError;

    .line 445
    .line 446
    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    .line 447
    .line 448
    .line 449
    throw v0
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
.end method

.method public static varargs 㷘([Lኵ/ⱍ;)Lኵ/䆛;
    .registers 12

    .line 1
    array-length v0, p0

    .line 2
    const/4 v1, -0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    if-nez v0, :cond_11

    .line 5
    .line 6
    new-instance p0, Lኵ/䆛;

    .line 7
    .line 8
    new-array v0, v2, [Lኵ/ⱍ;

    .line 9
    .line 10
    filled-new-array {v2, v1}, [I

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-direct {p0, v0, v1}, Lኵ/䆛;-><init>([Lኵ/ⱍ;[I)V

    .line 15
    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_11
    new-instance v7, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 25
    .line 26
    .line 27
    invoke-static {v7}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 28
    .line 29
    .line 30
    new-instance v10, Ljava/util/ArrayList;

    .line 31
    .line 32
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 33
    .line 34
    .line 35
    move v0, v2

    .line 36
    :goto_23
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    if-ge v0, v3, :cond_33

    .line 41
    .line 42
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    add-int/lit8 v0, v0, 0x1

    .line 50
    .line 51
    goto :goto_23

    .line 52
    :cond_33
    move v0, v2

    .line 53
    :goto_34
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    if-ge v0, v1, :cond_4a

    .line 58
    .line 59
    aget-object v1, p0, v0

    .line 60
    .line 61
    invoke-static {v7, v1}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    invoke-interface {v10, v1, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    add-int/lit8 v0, v0, 0x1

    .line 73
    .line 74
    goto :goto_34

    .line 75
    :cond_4a
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    check-cast v0, Lኵ/ⱍ;

    .line 80
    .line 81
    invoke-virtual {v0}, Lኵ/ⱍ;->size()I

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    if-eqz v0, :cond_f5

    .line 86
    .line 87
    move v0, v2

    .line 88
    :goto_57
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    if-ge v0, v1, :cond_bc

    .line 93
    .line 94
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    check-cast v1, Lኵ/ⱍ;

    .line 99
    .line 100
    add-int/lit8 v3, v0, 0x1

    .line 101
    .line 102
    move v4, v3

    .line 103
    :goto_66
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 104
    .line 105
    .line 106
    move-result v5

    .line 107
    if-ge v4, v5, :cond_ba

    .line 108
    .line 109
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v5

    .line 113
    check-cast v5, Lኵ/ⱍ;

    .line 114
    .line 115
    invoke-virtual {v5, v1}, Lኵ/ⱍ;->わ(Lኵ/ⱍ;)Z

    .line 116
    .line 117
    .line 118
    move-result v6

    .line 119
    if-nez v6, :cond_79

    .line 120
    .line 121
    goto :goto_ba

    .line 122
    :cond_79
    invoke-virtual {v5}, Lኵ/ⱍ;->size()I

    .line 123
    .line 124
    .line 125
    move-result v6

    .line 126
    invoke-virtual {v1}, Lኵ/ⱍ;->size()I

    .line 127
    .line 128
    .line 129
    move-result v8

    .line 130
    if-eq v6, v8, :cond_a3

    .line 131
    .line 132
    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v5

    .line 136
    check-cast v5, Ljava/lang/Integer;

    .line 137
    .line 138
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 139
    .line 140
    .line 141
    move-result v5

    .line 142
    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v6

    .line 146
    check-cast v6, Ljava/lang/Integer;

    .line 147
    .line 148
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 149
    .line 150
    .line 151
    move-result v6

    .line 152
    if-le v5, v6, :cond_a0

    .line 153
    .line 154
    invoke-interface {v7, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    invoke-interface {v10, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    goto :goto_66

    .line 161
    :cond_a0
    add-int/lit8 v4, v4, 0x1

    .line 162
    .line 163
    goto :goto_66

    .line 164
    :cond_a3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 165
    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    .line 167
    .line 168
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 169
    .line 170
    .line 171
    const-string v1, "duplicate option: "

    .line 172
    .line 173
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    throw p0

    .line 187
    :cond_ba
    :goto_ba
    move v0, v3

    .line 188
    goto :goto_57

    .line 189
    :cond_bc
    new-instance v5, Lኵ/ⰼ;

    .line 190
    .line 191
    invoke-direct {v5}, Lኵ/ⰼ;-><init>()V

    .line 192
    .line 193
    .line 194
    const/4 v8, 0x0

    .line 195
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 196
    .line 197
    .line 198
    move-result v9

    .line 199
    const-wide/16 v3, 0x0

    .line 200
    .line 201
    const/4 v6, 0x0

    .line 202
    invoke-static/range {v3 .. v10}, Lኵ/䆛;->Ⲩ(JLኵ/ⰼ;ILjava/util/List;IILjava/util/List;)V

    .line 203
    .line 204
    .line 205
    invoke-static {v5}, Lኵ/䆛;->ⰼ(Lኵ/ⰼ;)I

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    new-array v1, v0, [I

    .line 210
    .line 211
    :goto_d2
    if-ge v2, v0, :cond_dd

    .line 212
    .line 213
    invoke-virtual {v5}, Lኵ/ⰼ;->readInt()I

    .line 214
    .line 215
    .line 216
    move-result v3

    .line 217
    aput v3, v1, v2

    .line 218
    .line 219
    add-int/lit8 v2, v2, 0x1

    .line 220
    .line 221
    goto :goto_d2

    .line 222
    :cond_dd
    invoke-virtual {v5}, Lኵ/ⰼ;->㭈()Z

    .line 223
    .line 224
    .line 225
    move-result v0

    .line 226
    if-eqz v0, :cond_ef

    .line 227
    .line 228
    new-instance v0, Lኵ/䆛;

    .line 229
    .line 230
    invoke-virtual {p0}, [Lኵ/ⱍ;->clone()Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    move-result-object p0

    .line 234
    check-cast p0, [Lኵ/ⱍ;

    .line 235
    .line 236
    invoke-direct {v0, p0, v1}, Lኵ/䆛;-><init>([Lኵ/ⱍ;[I)V

    .line 237
    .line 238
    .line 239
    return-object v0

    .line 240
    :cond_ef
    new-instance p0, Ljava/lang/AssertionError;

    .line 241
    .line 242
    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    .line 243
    .line 244
    .line 245
    throw p0

    .line 246
    :cond_f5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 247
    .line 248
    const-string v0, "the empty byte string is not a supported option"

    .line 249
    .line 250
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    throw p0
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
.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lኵ/䆛;->ᡋ(I)Lኵ/ⱍ;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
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
    .line 44
.end method

.method public final size()I
    .registers 2

    .line 1
    iget-object v0, p0, Lኵ/䆛;->ᡋ:[Lኵ/ⱍ;

    .line 2
    .line 3
    array-length v0, v0

    .line 4
    return v0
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

.method public ᡋ(I)Lኵ/ⱍ;
    .registers 3

    .line 1
    iget-object v0, p0, Lኵ/䆛;->ᡋ:[Lኵ/ⱍ;

    .line 2
    .line 3
    aget-object p1, v0, p1

    .line 4
    .line 5
    return-object p1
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
    .line 44
.end method
