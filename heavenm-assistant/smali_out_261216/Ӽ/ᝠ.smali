.class public LӼ/ᝠ;
.super Lષ/ҝ;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public ҝ:F

.field public ܟ:F

.field public ⵢ:F

.field public 䀂:F

.field public 䊑:F


# virtual methods
.method public ҝ()F
    .registers 2

    .line 1
    iget v0, p0, LӼ/ᝠ;->䀂:F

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

.method public ڃ(F)V
    .registers 2

    .line 1
    iput p1, p0, LӼ/ᝠ;->ҝ:F

    .line 2
    .line 3
    return-void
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
    .line 44
.end method

.method public ܟ(FFFLષ/ㅌ;)V
    .registers 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p4

    .line 6
    .line 7
    iget v3, v0, LӼ/ᝠ;->䀂:F

    .line 8
    .line 9
    const/4 v9, 0x0

    .line 10
    cmpl-float v4, v3, v9

    .line 11
    .line 12
    if-nez v4, :cond_11

    .line 13
    .line 14
    invoke-virtual {v2, v1, v9}, Lષ/ㅌ;->ㅌ(FF)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_11
    iget v4, v0, LӼ/ᝠ;->ⵢ:F

    .line 19
    .line 20
    const/high16 v10, 0x40000000    # 2.0f

    .line 21
    .line 22
    mul-float/2addr v4, v10

    .line 23
    add-float/2addr v4, v3

    .line 24
    div-float v11, v4, v10

    .line 25
    .line 26
    iget v3, v0, LӼ/ᝠ;->ܟ:F

    .line 27
    .line 28
    mul-float v12, p3, v3

    .line 29
    .line 30
    iget v3, v0, LӼ/ᝠ;->ҝ:F

    .line 31
    .line 32
    add-float v13, p2, v3

    .line 33
    .line 34
    iget v3, v0, LӼ/ᝠ;->䊑:F

    .line 35
    .line 36
    mul-float v3, v3, p3

    .line 37
    .line 38
    const/high16 v4, 0x3f800000    # 1.0f

    .line 39
    .line 40
    sub-float v5, v4, p3

    .line 41
    .line 42
    mul-float/2addr v5, v11

    .line 43
    add-float v14, v3, v5

    .line 44
    .line 45
    div-float v3, v14, v11

    .line 46
    .line 47
    cmpl-float v3, v3, v4

    .line 48
    .line 49
    if-ltz v3, :cond_36

    .line 50
    .line 51
    invoke-virtual {v2, v1, v9}, Lષ/ㅌ;->ㅌ(FF)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_36
    add-float v3, v11, v12

    .line 56
    .line 57
    mul-float/2addr v3, v3

    .line 58
    add-float v4, v14, v12

    .line 59
    .line 60
    mul-float v5, v4, v4

    .line 61
    .line 62
    sub-float/2addr v3, v5

    .line 63
    float-to-double v5, v3

    .line 64
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    .line 65
    .line 66
    .line 67
    move-result-wide v5

    .line 68
    double-to-float v3, v5

    .line 69
    sub-float v5, v13, v3

    .line 70
    .line 71
    add-float v15, v13, v3

    .line 72
    .line 73
    div-float/2addr v3, v4

    .line 74
    float-to-double v3, v3

    .line 75
    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    .line 76
    .line 77
    .line 78
    move-result-wide v3

    .line 79
    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    .line 80
    .line 81
    .line 82
    move-result-wide v3

    .line 83
    double-to-float v8, v3

    .line 84
    const/high16 v3, 0x42b40000    # 90.0f

    .line 85
    .line 86
    sub-float v16, v3, v8

    .line 87
    .line 88
    invoke-virtual {v2, v5, v9}, Lષ/ㅌ;->ㅌ(FF)V

    .line 89
    .line 90
    .line 91
    sub-float v3, v5, v12

    .line 92
    .line 93
    add-float/2addr v5, v12

    .line 94
    mul-float v6, v12, v10

    .line 95
    .line 96
    const/high16 v7, 0x43870000    # 270.0f

    .line 97
    .line 98
    const/4 v4, 0x0

    .line 99
    invoke-virtual/range {v2 .. v8}, Lષ/ㅌ;->ᝠ(FFFFFF)V

    .line 100
    .line 101
    .line 102
    move/from16 v18, v6

    .line 103
    .line 104
    move/from16 v17, v8

    .line 105
    .line 106
    sub-float v3, v13, v11

    .line 107
    .line 108
    neg-float v2, v11

    .line 109
    sub-float v4, v2, v14

    .line 110
    .line 111
    add-float v5, v13, v11

    .line 112
    .line 113
    sub-float v6, v11, v14

    .line 114
    .line 115
    const/high16 v2, 0x43340000    # 180.0f

    .line 116
    .line 117
    sub-float v7, v2, v16

    .line 118
    .line 119
    mul-float v16, v16, v10

    .line 120
    .line 121
    sub-float v8, v16, v2

    .line 122
    .line 123
    move-object/from16 v2, p4

    .line 124
    .line 125
    invoke-virtual/range {v2 .. v8}, Lષ/ㅌ;->ᝠ(FFFFFF)V

    .line 126
    .line 127
    .line 128
    sub-float v3, v15, v12

    .line 129
    .line 130
    add-float v5, v15, v12

    .line 131
    .line 132
    const/high16 v2, 0x43870000    # 270.0f

    .line 133
    .line 134
    sub-float v7, v2, v17

    .line 135
    .line 136
    const/4 v4, 0x0

    .line 137
    move-object/from16 v2, p4

    .line 138
    .line 139
    move/from16 v8, v17

    .line 140
    .line 141
    move/from16 v6, v18

    .line 142
    .line 143
    invoke-virtual/range {v2 .. v8}, Lષ/ㅌ;->ᝠ(FFFFFF)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {v2, v1, v9}, Lષ/ㅌ;->ㅌ(FF)V

    .line 147
    .line 148
    .line 149
    return-void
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
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
.end method

.method public ढ(F)V
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpg-float v0, p1, v0

    .line 3
    .line 4
    if-ltz v0, :cond_8

    .line 5
    .line 6
    iput p1, p0, LӼ/ᝠ;->䊑:F

    .line 7
    .line 8
    return-void

    .line 9
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 10
    .line 11
    const-string v0, "cradleVerticalOffset must be positive."

    .line 12
    .line 13
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    throw p1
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

.method public ॷ(F)V
    .registers 2

    .line 1
    iput p1, p0, LӼ/ᝠ;->䀂:F

    .line 2
    .line 3
    return-void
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
    .line 44
.end method

.method public Ȿ(F)V
    .registers 2

    .line 1
    iput p1, p0, LӼ/ᝠ;->ⵢ:F

    .line 2
    .line 3
    return-void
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
    .line 44
.end method

.method public ⵁ(F)V
    .registers 2

    .line 1
    iput p1, p0, LӼ/ᝠ;->ܟ:F

    .line 2
    .line 3
    return-void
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
    .line 44
.end method

.method public ⵢ()F
    .registers 2

    .line 1
    iget v0, p0, LӼ/ᝠ;->䊑:F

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

.method public 䀂()F
    .registers 2

    .line 1
    iget v0, p0, LӼ/ᝠ;->ⵢ:F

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

.method public 䊑()F
    .registers 2

    .line 1
    iget v0, p0, LӼ/ᝠ;->ܟ:F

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
