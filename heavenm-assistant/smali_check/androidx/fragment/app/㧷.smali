.class public Landroidx/fragment/app/㧷;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final ᡋ:Landroidx/fragment/app/㬸;

.field public final ⰼ:Landroidx/fragment/app/Fragment;

.field public final Ⲩ:Landroidx/fragment/app/䆛;

.field public 㷘:Z

.field public 䊌:I


# direct methods
.method public constructor <init>(Landroidx/fragment/app/䆛;Landroidx/fragment/app/㬸;Landroidx/fragment/app/Fragment;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Landroidx/fragment/app/㧷;->㷘:Z

    const/4 v0, -0x1

    .line 3
    iput v0, p0, Landroidx/fragment/app/㧷;->䊌:I

    .line 4
    iput-object p1, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 5
    iput-object p2, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 6
    iput-object p3, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/䆛;Landroidx/fragment/app/㬸;Landroidx/fragment/app/Fragment;Landroidx/fragment/app/わ;)V
    .registers 7

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Landroidx/fragment/app/㧷;->㷘:Z

    const/4 v1, -0x1

    .line 34
    iput v1, p0, Landroidx/fragment/app/㧷;->䊌:I

    .line 35
    iput-object p1, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 36
    iput-object p2, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 37
    iput-object p3, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    const/4 p1, 0x0

    .line 38
    iput-object p1, p3, Landroidx/fragment/app/Fragment;->㷘:Landroid/util/SparseArray;

    .line 39
    iput-object p1, p3, Landroidx/fragment/app/Fragment;->䊌:Landroid/os/Bundle;

    .line 40
    iput v0, p3, Landroidx/fragment/app/Fragment;->わ:I

    .line 41
    iput-boolean v0, p3, Landroidx/fragment/app/Fragment;->ܓ:Z

    .line 42
    iput-boolean v0, p3, Landroidx/fragment/app/Fragment;->䆛:Z

    .line 43
    iget-object p2, p3, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    if-eqz p2, :cond_21

    iget-object p2, p2, Landroidx/fragment/app/Fragment;->㫗:Ljava/lang/String;

    goto :goto_22

    :cond_21
    move-object p2, p1

    :goto_22
    iput-object p2, p3, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 44
    iput-object p1, p3, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 45
    iget-object p1, p4, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    if-eqz p1, :cond_2d

    .line 46
    iput-object p1, p3, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    return-void

    .line 47
    :cond_2d
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    iput-object p1, p3, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/䆛;Landroidx/fragment/app/㬸;Ljava/lang/ClassLoader;Landroidx/fragment/app/䅮;Landroidx/fragment/app/わ;)V
    .registers 7

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Landroidx/fragment/app/㧷;->㷘:Z

    const/4 v0, -0x1

    .line 9
    iput v0, p0, Landroidx/fragment/app/㧷;->䊌:I

    .line 10
    iput-object p1, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 11
    iput-object p2, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 12
    iget-object p1, p5, Landroidx/fragment/app/わ;->ᡋ:Ljava/lang/String;

    invoke-virtual {p4, p3, p1}, Landroidx/fragment/app/䅮;->Ⲩ(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    iput-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 13
    iget-object p2, p5, Landroidx/fragment/app/わ;->㭈:Landroid/os/Bundle;

    if-eqz p2, :cond_1c

    .line 14
    invoke-virtual {p2, p3}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 15
    :cond_1c
    iget-object p2, p5, Landroidx/fragment/app/わ;->㭈:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->㚠(Landroid/os/Bundle;)V

    .line 16
    iget-object p2, p5, Landroidx/fragment/app/わ;->ⰼ:Ljava/lang/String;

    iput-object p2, p1, Landroidx/fragment/app/Fragment;->㫗:Ljava/lang/String;

    .line 17
    iget-boolean p2, p5, Landroidx/fragment/app/わ;->㷘:Z

    iput-boolean p2, p1, Landroidx/fragment/app/Fragment;->ᔫ:Z

    const/4 p2, 0x1

    .line 18
    iput-boolean p2, p1, Landroidx/fragment/app/Fragment;->䅗:Z

    .line 19
    iget p2, p5, Landroidx/fragment/app/わ;->䊌:I

    iput p2, p1, Landroidx/fragment/app/Fragment;->ᐂ:I

    .line 20
    iget p2, p5, Landroidx/fragment/app/わ;->ⱍ:I

    iput p2, p1, Landroidx/fragment/app/Fragment;->խ:I

    .line 21
    iget-object p2, p5, Landroidx/fragment/app/わ;->㫗:Ljava/lang/String;

    iput-object p2, p1, Landroidx/fragment/app/Fragment;->ϖ:Ljava/lang/String;

    .line 22
    iget-boolean p2, p5, Landroidx/fragment/app/わ;->Խ:Z

    iput-boolean p2, p1, Landroidx/fragment/app/Fragment;->ཝ:Z

    .line 23
    iget-boolean p2, p5, Landroidx/fragment/app/わ;->ᜩ:Z

    iput-boolean p2, p1, Landroidx/fragment/app/Fragment;->ᠰ:Z

    .line 24
    iget-boolean p2, p5, Landroidx/fragment/app/わ;->䅮:Z

    iput-boolean p2, p1, Landroidx/fragment/app/Fragment;->㾾:Z

    .line 25
    iget-boolean p2, p5, Landroidx/fragment/app/わ;->㿊:Z

    iput-boolean p2, p1, Landroidx/fragment/app/Fragment;->䇄:Z

    .line 26
    invoke-static {}, Landroidx/lifecycle/ⱍ$ⰼ;->values()[Landroidx/lifecycle/ⱍ$ⰼ;

    move-result-object p2

    iget p3, p5, Landroidx/fragment/app/わ;->䆛:I

    aget-object p2, p2, p3

    iput-object p2, p1, Landroidx/fragment/app/Fragment;->ᨅ:Landroidx/lifecycle/ⱍ$ⰼ;

    .line 27
    iget-object p2, p5, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    if-eqz p2, :cond_59

    .line 28
    iput-object p2, p1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    goto :goto_60

    .line 29
    :cond_59
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    iput-object p2, p1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    :goto_60
    const/4 p2, 0x2

    .line 30
    invoke-static {p2}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    move-result p2

    if-eqz p2, :cond_6a

    .line 31
    invoke-static {p1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_6a
    return-void
.end method


# virtual methods
.method public Խ()V
    .registers 4

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 16
    .line 17
    if-eqz v1, :cond_19

    .line 18
    .line 19
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 20
    .line 21
    if-eqz v0, :cond_19

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 24
    .line 25
    .line 26
    :cond_19
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 27
    .line 28
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->㴟()V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 32
    .line 33
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 34
    .line 35
    const/4 v2, 0x0

    .line 36
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/䆛;->ᠰ(Landroidx/fragment/app/Fragment;Z)V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 40
    .line 41
    const/4 v1, 0x0

    .line 42
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 43
    .line 44
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 45
    .line 46
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->ٵ:Landroidx/fragment/app/䇄;

    .line 47
    .line 48
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->ᤖ:Landroidx/lifecycle/ᔫ;

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Landroidx/lifecycle/ᔫ;->ᜩ(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 54
    .line 55
    iput-boolean v2, v0, Landroidx/fragment/app/Fragment;->ܓ:Z

    .line 56
    .line 57
    return-void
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

.method public ܓ()V
    .registers 5

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ᐂ()Landroid/view/View;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_37

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Landroidx/fragment/app/㧷;->㿊(Landroid/view/View;)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-eqz v1, :cond_37

    .line 26
    .line 27
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 28
    .line 29
    .line 30
    const/4 v1, 0x2

    .line 31
    invoke-static {v1}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eqz v1, :cond_37

    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 41
    .line 42
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 46
    .line 47
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 48
    .line 49
    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    :cond_37
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 57
    .line 58
    const/4 v1, 0x0

    .line 59
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->㓁(Landroid/view/View;)V

    .line 60
    .line 61
    .line 62
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 63
    .line 64
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->Ổ()V

    .line 65
    .line 66
    .line 67
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 68
    .line 69
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 70
    .line 71
    const/4 v3, 0x0

    .line 72
    invoke-virtual {v0, v2, v3}, Landroidx/fragment/app/䆛;->ᜩ(Landroidx/fragment/app/Fragment;Z)V

    .line 73
    .line 74
    .line 75
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 76
    .line 77
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 78
    .line 79
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->㷘:Landroid/util/SparseArray;

    .line 80
    .line 81
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->䊌:Landroid/os/Bundle;

    .line 82
    .line 83
    return-void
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

.method public ฝ()Landroidx/fragment/app/わ;
    .registers 5

    .line 1
    new-instance v0, Landroidx/fragment/app/わ;

    .line 2
    .line 3
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroidx/fragment/app/わ;-><init>(Landroidx/fragment/app/Fragment;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    iget v2, v1, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 11
    .line 12
    const/4 v3, -0x1

    .line 13
    if-le v2, v3, :cond_40

    .line 14
    .line 15
    iget-object v2, v0, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    .line 16
    .line 17
    if-nez v2, :cond_40

    .line 18
    .line 19
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->䅗()Landroid/os/Bundle;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    iput-object v1, v0, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    .line 24
    .line 25
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 26
    .line 27
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 28
    .line 29
    if-eqz v2, :cond_3f

    .line 30
    .line 31
    if-nez v1, :cond_27

    .line 32
    .line 33
    new-instance v1, Landroid/os/Bundle;

    .line 34
    .line 35
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object v1, v0, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    .line 39
    .line 40
    :cond_27
    iget-object v1, v0, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    .line 41
    .line 42
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 43
    .line 44
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 45
    .line 46
    const-string v3, "android:target_state"

    .line 47
    .line 48
    invoke-virtual {v1, v3, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 52
    .line 53
    iget v1, v1, Landroidx/fragment/app/Fragment;->㭈:I

    .line 54
    .line 55
    if-eqz v1, :cond_3f

    .line 56
    .line 57
    iget-object v2, v0, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    .line 58
    .line 59
    const-string v3, "android:target_req_state"

    .line 60
    .line 61
    invoke-virtual {v2, v3, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 62
    .line 63
    .line 64
    :cond_3f
    return-object v0

    .line 65
    :cond_40
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 66
    .line 67
    iput-object v1, v0, Landroidx/fragment/app/わ;->ᠰ:Landroid/os/Bundle;

    .line 68
    .line 69
    return-object v0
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

.method public ᔫ(Ljava/lang/ClassLoader;)V
    .registers 5

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 4
    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    goto :goto_64

    .line 8
    :cond_7
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 9
    .line 10
    .line 11
    iget-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 12
    .line 13
    iget-object v0, p1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 14
    .line 15
    const-string v1, "android:view_state"

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p1, Landroidx/fragment/app/Fragment;->㷘:Landroid/util/SparseArray;

    .line 22
    .line 23
    iget-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 24
    .line 25
    iget-object v0, p1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 26
    .line 27
    const-string v1, "android:view_registry_state"

    .line 28
    .line 29
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iput-object v0, p1, Landroidx/fragment/app/Fragment;->䊌:Landroid/os/Bundle;

    .line 34
    .line 35
    iget-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 36
    .line 37
    iget-object v0, p1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 38
    .line 39
    const-string v1, "android:target_state"

    .line 40
    .line 41
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    iput-object v0, p1, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 46
    .line 47
    iget-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 48
    .line 49
    iget-object v0, p1, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 50
    .line 51
    if-eqz v0, :cond_3f

    .line 52
    .line 53
    iget-object v0, p1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 54
    .line 55
    const-string v1, "android:target_req_state"

    .line 56
    .line 57
    const/4 v2, 0x0

    .line 58
    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    iput v0, p1, Landroidx/fragment/app/Fragment;->㭈:I

    .line 63
    .line 64
    :cond_3f
    iget-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 65
    .line 66
    iget-object v0, p1, Landroidx/fragment/app/Fragment;->ⱍ:Ljava/lang/Boolean;

    .line 67
    .line 68
    const/4 v1, 0x1

    .line 69
    if-eqz v0, :cond_52

    .line 70
    .line 71
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    iput-boolean v0, p1, Landroidx/fragment/app/Fragment;->ሧ:Z

    .line 76
    .line 77
    iget-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 78
    .line 79
    const/4 v0, 0x0

    .line 80
    iput-object v0, p1, Landroidx/fragment/app/Fragment;->ⱍ:Ljava/lang/Boolean;

    .line 81
    .line 82
    goto :goto_5c

    .line 83
    :cond_52
    iget-object v0, p1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 84
    .line 85
    const-string v2, "android:user_visible_hint"

    .line 86
    .line 87
    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    iput-boolean v0, p1, Landroidx/fragment/app/Fragment;->ሧ:Z

    .line 92
    .line 93
    :goto_5c
    iget-object p1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 94
    .line 95
    iget-boolean v0, p1, Landroidx/fragment/app/Fragment;->ሧ:Z

    .line 96
    .line 97
    if-nez v0, :cond_64

    .line 98
    .line 99
    iput-boolean v1, p1, Landroidx/fragment/app/Fragment;->ᯤ:Z

    .line 100
    .line 101
    :cond_64
    :goto_64
    return-void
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

.method public ᜩ()V
    .registers 5

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v1

    .line 6
    if-eqz v1, :cond_c

    .line 7
    .line 8
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->თ()V

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 19
    .line 20
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    invoke-virtual {v1, v2, v3}, Landroidx/fragment/app/䆛;->䊌(Landroidx/fragment/app/Fragment;Z)V

    .line 24
    .line 25
    .line 26
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 27
    .line 28
    const/4 v2, -0x1

    .line 29
    iput v2, v1, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 30
    .line 31
    const/4 v2, 0x0

    .line 32
    iput-object v2, v1, Landroidx/fragment/app/Fragment;->㬸:Landroidx/fragment/app/㭈;

    .line 33
    .line 34
    iput-object v2, v1, Landroidx/fragment/app/Fragment;->ⲏ:Landroidx/fragment/app/Fragment;

    .line 35
    .line 36
    iput-object v2, v1, Landroidx/fragment/app/Fragment;->㧷:Landroidx/fragment/app/ᠰ;

    .line 37
    .line 38
    iget-boolean v2, v1, Landroidx/fragment/app/Fragment;->ᠰ:Z

    .line 39
    .line 40
    if-eqz v2, :cond_30

    .line 41
    .line 42
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->Ὗ()Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-nez v1, :cond_30

    .line 47
    .line 48
    goto :goto_3e

    .line 49
    :cond_30
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 50
    .line 51
    invoke-virtual {v1}, Landroidx/fragment/app/㬸;->ᔫ()Landroidx/fragment/app/䅗;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 56
    .line 57
    invoke-virtual {v1, v2}, Landroidx/fragment/app/䅗;->ᔫ(Landroidx/fragment/app/Fragment;)Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-eqz v1, :cond_4e

    .line 62
    .line 63
    :goto_3e
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-eqz v0, :cond_49

    .line 68
    .line 69
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 70
    .line 71
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    :cond_49
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 75
    .line 76
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ٵ()V

    .line 77
    .line 78
    .line 79
    :cond_4e
    return-void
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

.method public ᠰ()V
    .registers 4

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ᨩ()V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 19
    .line 20
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/䆛;->ⱍ(Landroidx/fragment/app/Fragment;Z)V

    .line 24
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
.end method

.method public ᡋ()V
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 2
    .line 3
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroidx/fragment/app/㬸;->䅮(Landroidx/fragment/app/Fragment;)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 10
    .line 11
    iget-object v2, v1, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 12
    .line 13
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 14
    .line 15
    invoke-virtual {v2, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 16
    .line 17
    .line 18
    return-void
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

.method public Ṝ()V
    .registers 4

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->எ()V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 19
    .line 20
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/䆛;->㿊(Landroidx/fragment/app/Fragment;Z)V

    .line 24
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
.end method

.method public ⰼ()V
    .registers 7

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    const-string v3, " that does not belong to this FragmentManager!"

    .line 19
    .line 20
    const-string v4, " declared target fragment "

    .line 21
    .line 22
    const-string v5, "Fragment "

    .line 23
    .line 24
    if-eqz v1, :cond_53

    .line 25
    .line 26
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 27
    .line 28
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㫗:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Landroidx/fragment/app/㬸;->䆛(Ljava/lang/String;)Landroidx/fragment/app/㧷;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    if-eqz v0, :cond_2f

    .line 35
    .line 36
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 37
    .line 38
    iget-object v3, v1, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 39
    .line 40
    iget-object v3, v3, Landroidx/fragment/app/Fragment;->㫗:Ljava/lang/String;

    .line 41
    .line 42
    iput-object v3, v1, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 43
    .line 44
    iput-object v2, v1, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 45
    .line 46
    move-object v2, v0

    .line 47
    goto :goto_84

    .line 48
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 49
    .line 50
    new-instance v1, Ljava/lang/StringBuilder;

    .line 51
    .line 52
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 59
    .line 60
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 67
    .line 68
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 69
    .line 70
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw v0

    .line 84
    :cond_53
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 85
    .line 86
    if-eqz v0, :cond_84

    .line 87
    .line 88
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 89
    .line 90
    invoke-virtual {v1, v0}, Landroidx/fragment/app/㬸;->䆛(Ljava/lang/String;)Landroidx/fragment/app/㧷;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    if-eqz v2, :cond_60

    .line 95
    .line 96
    goto :goto_84

    .line 97
    :cond_60
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 98
    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    .line 100
    .line 101
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 108
    .line 109
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 116
    .line 117
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 118
    .line 119
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    throw v0

    .line 133
    :cond_84
    :goto_84
    if-eqz v2, :cond_96

    .line 134
    .line 135
    sget-boolean v0, Landroidx/fragment/app/ᠰ;->䆺:Z

    .line 136
    .line 137
    if-nez v0, :cond_93

    .line 138
    .line 139
    invoke-virtual {v2}, Landroidx/fragment/app/㧷;->㭈()Landroidx/fragment/app/Fragment;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    iget v0, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 144
    .line 145
    const/4 v1, 0x1

    .line 146
    if-ge v0, v1, :cond_96

    .line 147
    .line 148
    :cond_93
    invoke-virtual {v2}, Landroidx/fragment/app/㧷;->䆛()V

    .line 149
    .line 150
    .line 151
    :cond_96
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 152
    .line 153
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->㧷:Landroidx/fragment/app/ᠰ;

    .line 154
    .line 155
    invoke-virtual {v1}, Landroidx/fragment/app/ᠰ;->؋()Landroidx/fragment/app/㭈;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->㬸:Landroidx/fragment/app/㭈;

    .line 160
    .line 161
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 162
    .line 163
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->㧷:Landroidx/fragment/app/ᠰ;

    .line 164
    .line 165
    invoke-virtual {v1}, Landroidx/fragment/app/ᠰ;->ఓ()Landroidx/fragment/app/Fragment;

    .line 166
    .line 167
    .line 168
    move-result-object v1

    .line 169
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->ⲏ:Landroidx/fragment/app/Fragment;

    .line 170
    .line 171
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 172
    .line 173
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 174
    .line 175
    const/4 v2, 0x0

    .line 176
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/䆛;->㫗(Landroidx/fragment/app/Fragment;Z)V

    .line 177
    .line 178
    .line 179
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 180
    .line 181
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ᬉ()V

    .line 182
    .line 183
    .line 184
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 185
    .line 186
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 187
    .line 188
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/䆛;->ᡋ(Landroidx/fragment/app/Fragment;Z)V

    .line 189
    .line 190
    .line 191
    return-void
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

.method public ⱍ()V
    .registers 7

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    iget-boolean v0, v0, Landroidx/fragment/app/Fragment;->ᔫ:Z

    .line 4
    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    const/4 v0, 0x3

    .line 9
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_13

    .line 14
    .line 15
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 16
    .line 17
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    :cond_13
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 21
    .line 22
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->㠇(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 29
    .line 30
    iget-object v2, v1, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 31
    .line 32
    if-eqz v2, :cond_23

    .line 33
    .line 34
    goto/16 :goto_a3

    .line 35
    .line 36
    :cond_23
    iget v2, v1, Landroidx/fragment/app/Fragment;->խ:I

    .line 37
    .line 38
    if-eqz v2, :cond_a2

    .line 39
    .line 40
    const/4 v3, -0x1

    .line 41
    if-eq v2, v3, :cond_84

    .line 42
    .line 43
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㧷:Landroidx/fragment/app/ᠰ;

    .line 44
    .line 45
    invoke-virtual {v1}, Landroidx/fragment/app/ᠰ;->䈻()Landroidx/fragment/app/㫗;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 50
    .line 51
    iget v2, v2, Landroidx/fragment/app/Fragment;->խ:I

    .line 52
    .line 53
    invoke-virtual {v1, v2}, Landroidx/fragment/app/㫗;->ⱍ(I)Landroid/view/View;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    move-object v2, v1

    .line 58
    check-cast v2, Landroid/view/ViewGroup;

    .line 59
    .line 60
    if-nez v2, :cond_a3

    .line 61
    .line 62
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 63
    .line 64
    iget-boolean v3, v1, Landroidx/fragment/app/Fragment;->䅗:Z

    .line 65
    .line 66
    if-eqz v3, :cond_44

    .line 67
    .line 68
    goto :goto_a3

    .line 69
    :cond_44
    :try_start_44
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->ᯤ()Landroid/content/res/Resources;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 74
    .line 75
    iget v1, v1, Landroidx/fragment/app/Fragment;->խ:I

    .line 76
    .line 77
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v0
    :try_end_50
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_44 .. :try_end_50} :catch_51

    .line 81
    goto :goto_53

    .line 82
    :catch_51
    const-string v0, "unknown"

    .line 83
    .line 84
    :goto_53
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 85
    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 89
    .line 90
    .line 91
    const-string v3, "No view found for id 0x"

    .line 92
    .line 93
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    iget-object v3, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 97
    .line 98
    iget v3, v3, Landroidx/fragment/app/Fragment;->խ:I

    .line 99
    .line 100
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v3

    .line 104
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    const-string v3, " ("

    .line 108
    .line 109
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    const-string v0, ") for fragment "

    .line 116
    .line 117
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 121
    .line 122
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    throw v1

    .line 133
    :cond_84
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 134
    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    .line 136
    .line 137
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 138
    .line 139
    .line 140
    const-string v2, "Cannot create fragment "

    .line 141
    .line 142
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 146
    .line 147
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    const-string v2, " for a container view with no id"

    .line 151
    .line 152
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    throw v0

    .line 163
    :cond_a2
    const/4 v2, 0x0

    .line 164
    :cond_a3
    :goto_a3
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 165
    .line 166
    iput-object v2, v1, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 167
    .line 168
    iget-object v3, v1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 169
    .line 170
    invoke-virtual {v1, v0, v2, v3}, Landroidx/fragment/app/Fragment;->㱚(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    .line 171
    .line 172
    .line 173
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 174
    .line 175
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 176
    .line 177
    const/4 v1, 0x2

    .line 178
    if-eqz v0, :cond_150

    .line 179
    .line 180
    const/4 v3, 0x0

    .line 181
    invoke-virtual {v0, v3}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    .line 182
    .line 183
    .line 184
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 185
    .line 186
    iget-object v4, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 187
    .line 188
    sget v5, Lࡗ/ᡋ;->Ⲩ:I

    .line 189
    .line 190
    invoke-virtual {v4, v5, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 191
    .line 192
    .line 193
    if-eqz v2, :cond_c5

    .line 194
    .line 195
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->ᡋ()V

    .line 196
    .line 197
    .line 198
    :cond_c5
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 199
    .line 200
    iget-boolean v2, v0, Landroidx/fragment/app/Fragment;->䇄:Z

    .line 201
    .line 202
    if-eqz v2, :cond_d2

    .line 203
    .line 204
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 205
    .line 206
    const/16 v2, 0x8

    .line 207
    .line 208
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 209
    .line 210
    .line 211
    :cond_d2
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 212
    .line 213
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 214
    .line 215
    invoke-static {v0}, L㳪/ᨅ;->₪(Landroid/view/View;)Z

    .line 216
    .line 217
    .line 218
    move-result v0

    .line 219
    if-eqz v0, :cond_e4

    .line 220
    .line 221
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 222
    .line 223
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 224
    .line 225
    invoke-static {v0}, L㳪/ᨅ;->䆚(Landroid/view/View;)V

    .line 226
    .line 227
    .line 228
    goto :goto_f0

    .line 229
    :cond_e4
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 230
    .line 231
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 232
    .line 233
    new-instance v2, Landroidx/fragment/app/㧷$Ⲩ;

    .line 234
    .line 235
    invoke-direct {v2, p0, v0}, Landroidx/fragment/app/㧷$Ⲩ;-><init>(Landroidx/fragment/app/㧷;Landroid/view/View;)V

    .line 236
    .line 237
    .line 238
    invoke-virtual {v0, v2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 239
    .line 240
    .line 241
    :goto_f0
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 242
    .line 243
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->〡()V

    .line 244
    .line 245
    .line 246
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 247
    .line 248
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 249
    .line 250
    iget-object v4, v2, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 251
    .line 252
    iget-object v5, v2, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 253
    .line 254
    invoke-virtual {v0, v2, v4, v5, v3}, Landroidx/fragment/app/䆛;->䆛(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;Z)V

    .line 255
    .line 256
    .line 257
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 258
    .line 259
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 260
    .line 261
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 262
    .line 263
    .line 264
    move-result v0

    .line 265
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 266
    .line 267
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 268
    .line 269
    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    .line 270
    .line 271
    .line 272
    move-result v2

    .line 273
    sget-boolean v4, Landroidx/fragment/app/ᠰ;->䆺:Z

    .line 274
    .line 275
    if-eqz v4, :cond_145

    .line 276
    .line 277
    iget-object v3, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 278
    .line 279
    invoke-virtual {v3, v2}, Landroidx/fragment/app/Fragment;->㝨(F)V

    .line 280
    .line 281
    .line 282
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 283
    .line 284
    iget-object v3, v2, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 285
    .line 286
    if-eqz v3, :cond_150

    .line 287
    .line 288
    if-nez v0, :cond_150

    .line 289
    .line 290
    iget-object v0, v2, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 291
    .line 292
    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    .line 293
    .line 294
    .line 295
    move-result-object v0

    .line 296
    if-eqz v0, :cond_13c

    .line 297
    .line 298
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 299
    .line 300
    invoke-virtual {v2, v0}, Landroidx/fragment/app/Fragment;->㓁(Landroid/view/View;)V

    .line 301
    .line 302
    .line 303
    invoke-static {v1}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 304
    .line 305
    .line 306
    move-result v2

    .line 307
    if-eqz v2, :cond_13c

    .line 308
    .line 309
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 313
    .line 314
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 315
    .line 316
    .line 317
    :cond_13c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 318
    .line 319
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 320
    .line 321
    const/4 v2, 0x0

    .line 322
    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 323
    .line 324
    .line 325
    goto :goto_150

    .line 326
    :cond_145
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 327
    .line 328
    if-nez v0, :cond_14e

    .line 329
    .line 330
    iget-object v0, v2, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 331
    .line 332
    if-eqz v0, :cond_14e

    .line 333
    .line 334
    const/4 v3, 0x1

    .line 335
    :cond_14e
    iput-boolean v3, v2, Landroidx/fragment/app/Fragment;->₪:Z

    .line 336
    .line 337
    :cond_150
    :goto_150
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 338
    .line 339
    iput v1, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 340
    .line 341
    return-void
.end method

.method public Ⲩ()V
    .registers 5

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->䊮(Landroid/os/Bundle;)V

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 21
    .line 22
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 23
    .line 24
    iget-object v2, v1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 25
    .line 26
    const/4 v3, 0x0

    .line 27
    invoke-virtual {v0, v1, v2, v3}, Landroidx/fragment/app/䆛;->Ⲩ(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V

    .line 28
    .line 29
    .line 30
    return-void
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

.method public わ()V
    .registers 3

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 4
    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    goto :goto_33

    .line 8
    :cond_7
    new-instance v0, Landroid/util/SparseArray;

    .line 9
    .line 10
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 16
    .line 17
    invoke-virtual {v1, v0}, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-lez v1, :cond_1d

    .line 25
    .line 26
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 27
    .line 28
    iput-object v0, v1, Landroidx/fragment/app/Fragment;->㷘:Landroid/util/SparseArray;

    .line 29
    .line 30
    :cond_1d
    new-instance v0, Landroid/os/Bundle;

    .line 31
    .line 32
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 33
    .line 34
    .line 35
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 36
    .line 37
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->ٵ:Landroidx/fragment/app/䇄;

    .line 38
    .line 39
    invoke-virtual {v1, v0}, Landroidx/fragment/app/䇄;->Խ(Landroid/os/Bundle;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0}, Landroid/os/BaseBundle;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-nez v1, :cond_33

    .line 47
    .line 48
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 49
    .line 50
    iput-object v0, v1, Landroidx/fragment/app/Fragment;->䊌:Landroid/os/Bundle;

    .line 51
    .line 52
    :cond_33
    :goto_33
    return-void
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

.method public 㧷(I)V
    .registers 2

    .line 1
    iput p1, p0, Landroidx/fragment/app/㧷;->䊌:I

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

.method public 㫗()V
    .registers 6

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    iget-boolean v1, v0, Landroidx/fragment/app/Fragment;->ᠰ:Z

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    const/4 v3, 0x1

    .line 19
    if-eqz v1, :cond_1c

    .line 20
    .line 21
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->Ὗ()Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_1c

    .line 26
    .line 27
    move v0, v3

    .line 28
    goto :goto_1d

    .line 29
    :cond_1c
    move v0, v2

    .line 30
    :goto_1d
    if-nez v0, :cond_49

    .line 31
    .line 32
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 33
    .line 34
    invoke-virtual {v1}, Landroidx/fragment/app/㬸;->ᔫ()Landroidx/fragment/app/䅗;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    iget-object v4, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 39
    .line 40
    invoke-virtual {v1, v4}, Landroidx/fragment/app/䅗;->ᔫ(Landroidx/fragment/app/Fragment;)Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v1, :cond_2e

    .line 45
    .line 46
    goto :goto_49

    .line 47
    :cond_2e
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 48
    .line 49
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 50
    .line 51
    if-eqz v0, :cond_44

    .line 52
    .line 53
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 54
    .line 55
    invoke-virtual {v1, v0}, Landroidx/fragment/app/㬸;->ⱍ(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    if-eqz v0, :cond_44

    .line 60
    .line 61
    iget-boolean v1, v0, Landroidx/fragment/app/Fragment;->ཝ:Z

    .line 62
    .line 63
    if-eqz v1, :cond_44

    .line 64
    .line 65
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 66
    .line 67
    iput-object v0, v1, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 68
    .line 69
    :cond_44
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 70
    .line 71
    iput v2, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 72
    .line 73
    return-void

    .line 74
    :cond_49
    :goto_49
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 75
    .line 76
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㬸:Landroidx/fragment/app/㭈;

    .line 77
    .line 78
    instance-of v4, v1, Landroidx/lifecycle/ᐂ;

    .line 79
    .line 80
    if-eqz v4, :cond_5c

    .line 81
    .line 82
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 83
    .line 84
    invoke-virtual {v1}, Landroidx/fragment/app/㬸;->ᔫ()Landroidx/fragment/app/䅗;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    invoke-virtual {v1}, Landroidx/fragment/app/䅗;->㿊()Z

    .line 89
    .line 90
    .line 91
    move-result v3

    .line 92
    goto :goto_6f

    .line 93
    :cond_5c
    invoke-virtual {v1}, Landroidx/fragment/app/㭈;->㭈()Landroid/content/Context;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    instance-of v4, v4, Landroid/app/Activity;

    .line 98
    .line 99
    if-eqz v4, :cond_6f

    .line 100
    .line 101
    invoke-virtual {v1}, Landroidx/fragment/app/㭈;->㭈()Landroid/content/Context;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    check-cast v1, Landroid/app/Activity;

    .line 106
    .line 107
    invoke-virtual {v1}, Landroid/app/Activity;->isChangingConfigurations()Z

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    xor-int/2addr v3, v1

    .line 112
    :cond_6f
    :goto_6f
    if-nez v0, :cond_73

    .line 113
    .line 114
    if-eqz v3, :cond_7e

    .line 115
    .line 116
    :cond_73
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 117
    .line 118
    invoke-virtual {v0}, Landroidx/fragment/app/㬸;->ᔫ()Landroidx/fragment/app/䅗;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 123
    .line 124
    invoke-virtual {v0, v1}, Landroidx/fragment/app/䅗;->ⱍ(Landroidx/fragment/app/Fragment;)V

    .line 125
    .line 126
    .line 127
    :cond_7e
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 128
    .line 129
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ἷ()V

    .line 130
    .line 131
    .line 132
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 133
    .line 134
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 135
    .line 136
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/䆛;->㷘(Landroidx/fragment/app/Fragment;Z)V

    .line 137
    .line 138
    .line 139
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 140
    .line 141
    invoke-virtual {v0}, Landroidx/fragment/app/㬸;->㭈()Ljava/util/List;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    :cond_94
    :goto_94
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 150
    .line 151
    .line 152
    move-result v1

    .line 153
    if-eqz v1, :cond_ba

    .line 154
    .line 155
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    check-cast v1, Landroidx/fragment/app/㧷;

    .line 160
    .line 161
    if-eqz v1, :cond_94

    .line 162
    .line 163
    invoke-virtual {v1}, Landroidx/fragment/app/㧷;->㭈()Landroidx/fragment/app/Fragment;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 168
    .line 169
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->㫗:Ljava/lang/String;

    .line 170
    .line 171
    iget-object v3, v1, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 172
    .line 173
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result v2

    .line 177
    if-eqz v2, :cond_94

    .line 178
    .line 179
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 180
    .line 181
    iput-object v2, v1, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 182
    .line 183
    const/4 v2, 0x0

    .line 184
    iput-object v2, v1, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 185
    .line 186
    goto :goto_94

    .line 187
    :cond_ba
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 188
    .line 189
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->䅮:Ljava/lang/String;

    .line 190
    .line 191
    if-eqz v1, :cond_c8

    .line 192
    .line 193
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 194
    .line 195
    invoke-virtual {v2, v1}, Landroidx/fragment/app/㬸;->ⱍ(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 196
    .line 197
    .line 198
    move-result-object v1

    .line 199
    iput-object v1, v0, Landroidx/fragment/app/Fragment;->ᜩ:Landroidx/fragment/app/Fragment;

    .line 200
    .line 201
    :cond_c8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ᡋ:Landroidx/fragment/app/㬸;

    .line 202
    .line 203
    invoke-virtual {v0, p0}, Landroidx/fragment/app/㬸;->䅗(Landroidx/fragment/app/㧷;)V

    .line 204
    .line 205
    .line 206
    return-void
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

.method public 㬸()V
    .registers 4

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->ᱽ()V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 19
    .line 20
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/䆛;->㭈(Landroidx/fragment/app/Fragment;Z)V

    .line 24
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
.end method

.method public 㭈()Landroidx/fragment/app/Fragment;
    .registers 2

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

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

.method public 㷘()I
    .registers 10

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->㧷:Landroidx/fragment/app/ᠰ;

    .line 4
    .line 5
    if-nez v1, :cond_9

    .line 6
    .line 7
    iget v0, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 8
    .line 9
    return v0

    .line 10
    :cond_9
    iget v1, p0, Landroidx/fragment/app/㧷;->䊌:I

    .line 11
    .line 12
    sget-object v2, Landroidx/fragment/app/㧷$ᡋ;->Ⲩ:[I

    .line 13
    .line 14
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->ᨅ:Landroidx/lifecycle/ⱍ$ⰼ;

    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    aget v0, v2, v0

    .line 21
    .line 22
    const/4 v2, 0x5

    .line 23
    const/4 v3, -0x1

    .line 24
    const/4 v4, 0x3

    .line 25
    const/4 v5, 0x4

    .line 26
    const/4 v6, 0x2

    .line 27
    const/4 v7, 0x1

    .line 28
    if-eq v0, v7, :cond_37

    .line 29
    .line 30
    if-eq v0, v6, :cond_33

    .line 31
    .line 32
    if-eq v0, v4, :cond_2e

    .line 33
    .line 34
    if-eq v0, v5, :cond_28

    .line 35
    .line 36
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    goto :goto_37

    .line 41
    :cond_28
    const/4 v0, 0x0

    .line 42
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    goto :goto_37

    .line 47
    :cond_2e
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    goto :goto_37

    .line 52
    :cond_33
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    :cond_37
    :goto_37
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 57
    .line 58
    iget-boolean v8, v0, Landroidx/fragment/app/Fragment;->ᔫ:Z

    .line 59
    .line 60
    if-eqz v8, :cond_67

    .line 61
    .line 62
    iget-boolean v8, v0, Landroidx/fragment/app/Fragment;->ܓ:Z

    .line 63
    .line 64
    if-eqz v8, :cond_58

    .line 65
    .line 66
    iget v0, p0, Landroidx/fragment/app/㧷;->䊌:I

    .line 67
    .line 68
    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 73
    .line 74
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 75
    .line 76
    if-eqz v0, :cond_67

    .line 77
    .line 78
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    if-nez v0, :cond_67

    .line 83
    .line 84
    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    .line 85
    .line 86
    .line 87
    move-result v1

    .line 88
    goto :goto_67

    .line 89
    :cond_58
    iget v8, p0, Landroidx/fragment/app/㧷;->䊌:I

    .line 90
    .line 91
    if-ge v8, v5, :cond_63

    .line 92
    .line 93
    iget v0, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 94
    .line 95
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    .line 96
    .line 97
    .line 98
    move-result v1

    .line 99
    goto :goto_67

    .line 100
    :cond_63
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    .line 101
    .line 102
    .line 103
    move-result v1

    .line 104
    :cond_67
    :goto_67
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 105
    .line 106
    iget-boolean v0, v0, Landroidx/fragment/app/Fragment;->䆛:Z

    .line 107
    .line 108
    if-nez v0, :cond_71

    .line 109
    .line 110
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    :cond_71
    sget-boolean v0, Landroidx/fragment/app/ᠰ;->䆺:Z

    .line 115
    .line 116
    if-eqz v0, :cond_88

    .line 117
    .line 118
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 119
    .line 120
    iget-object v8, v0, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 121
    .line 122
    if-eqz v8, :cond_88

    .line 123
    .line 124
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->㔋()Landroidx/fragment/app/ᠰ;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    invoke-static {v8, v0}, Landroidx/fragment/app/ཝ;->ᠰ(Landroid/view/ViewGroup;Landroidx/fragment/app/ᠰ;)Landroidx/fragment/app/ཝ;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    invoke-virtual {v0, p0}, Landroidx/fragment/app/ཝ;->㿊(Landroidx/fragment/app/㧷;)Landroidx/fragment/app/ཝ$䊌$ᡋ;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    goto :goto_89

    .line 137
    :cond_88
    const/4 v0, 0x0

    .line 138
    :goto_89
    sget-object v8, Landroidx/fragment/app/ཝ$䊌$ᡋ;->ⰼ:Landroidx/fragment/app/ཝ$䊌$ᡋ;

    .line 139
    .line 140
    if-ne v0, v8, :cond_93

    .line 141
    .line 142
    const/4 v0, 0x6

    .line 143
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    .line 144
    .line 145
    .line 146
    move-result v1

    .line 147
    goto :goto_b1

    .line 148
    :cond_93
    sget-object v8, Landroidx/fragment/app/ཝ$䊌$ᡋ;->㷘:Landroidx/fragment/app/ཝ$䊌$ᡋ;

    .line 149
    .line 150
    if-ne v0, v8, :cond_9c

    .line 151
    .line 152
    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    .line 153
    .line 154
    .line 155
    move-result v1

    .line 156
    goto :goto_b1

    .line 157
    :cond_9c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 158
    .line 159
    iget-boolean v4, v0, Landroidx/fragment/app/Fragment;->ᠰ:Z

    .line 160
    .line 161
    if-eqz v4, :cond_b1

    .line 162
    .line 163
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->Ὗ()Z

    .line 164
    .line 165
    .line 166
    move-result v0

    .line 167
    if-eqz v0, :cond_ad

    .line 168
    .line 169
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    .line 170
    .line 171
    .line 172
    move-result v1

    .line 173
    goto :goto_b1

    .line 174
    :cond_ad
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    .line 175
    .line 176
    .line 177
    move-result v1

    .line 178
    :cond_b1
    :goto_b1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 179
    .line 180
    iget-boolean v3, v0, Landroidx/fragment/app/Fragment;->ᯤ:Z

    .line 181
    .line 182
    if-eqz v3, :cond_bf

    .line 183
    .line 184
    iget v0, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 185
    .line 186
    if-ge v0, v2, :cond_bf

    .line 187
    .line 188
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    .line 189
    .line 190
    .line 191
    move-result v1

    .line 192
    :cond_bf
    invoke-static {v6}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 193
    .line 194
    .line 195
    move-result v0

    .line 196
    if-eqz v0, :cond_ca

    .line 197
    .line 198
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 199
    .line 200
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    :cond_ca
    return v1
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

.method public final 㿊(Landroid/view/View;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-ne p1, v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    :goto_c
    if-eqz p1, :cond_1a

    .line 14
    .line 15
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 16
    .line 17
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 18
    .line 19
    if-ne p1, v0, :cond_15

    .line 20
    .line 21
    return v1

    .line 22
    :cond_15
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    goto :goto_c

    .line 27
    :cond_1a
    const/4 p1, 0x0

    .line 28
    return p1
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

.method public final 䅗()Landroid/os/Bundle;
    .registers 5

    .line 1
    new-instance v0, Landroid/os/Bundle;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 7
    .line 8
    invoke-virtual {v1, v0}, Landroidx/fragment/app/Fragment;->ଡ଼(Landroid/os/Bundle;)V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 12
    .line 13
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    invoke-virtual {v1, v2, v0, v3}, Landroidx/fragment/app/䆛;->䅮(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Landroid/os/BaseBundle;->isEmpty()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_19

    .line 24
    .line 25
    const/4 v0, 0x0

    .line 26
    :cond_19
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 27
    .line 28
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 29
    .line 30
    if-eqz v1, :cond_22

    .line 31
    .line 32
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->わ()V

    .line 33
    .line 34
    .line 35
    :cond_22
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 36
    .line 37
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㷘:Landroid/util/SparseArray;

    .line 38
    .line 39
    if-eqz v1, :cond_38

    .line 40
    .line 41
    if-nez v0, :cond_2f

    .line 42
    .line 43
    new-instance v0, Landroid/os/Bundle;

    .line 44
    .line 45
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 46
    .line 47
    .line 48
    :cond_2f
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 49
    .line 50
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->㷘:Landroid/util/SparseArray;

    .line 51
    .line 52
    const-string v2, "android:view_state"

    .line 53
    .line 54
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 55
    .line 56
    .line 57
    :cond_38
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 58
    .line 59
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->䊌:Landroid/os/Bundle;

    .line 60
    .line 61
    if-eqz v1, :cond_4e

    .line 62
    .line 63
    if-nez v0, :cond_45

    .line 64
    .line 65
    new-instance v0, Landroid/os/Bundle;

    .line 66
    .line 67
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 68
    .line 69
    .line 70
    :cond_45
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 71
    .line 72
    iget-object v1, v1, Landroidx/fragment/app/Fragment;->䊌:Landroid/os/Bundle;

    .line 73
    .line 74
    const-string v2, "android:view_registry_state"

    .line 75
    .line 76
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 77
    .line 78
    .line 79
    :cond_4e
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 80
    .line 81
    iget-boolean v1, v1, Landroidx/fragment/app/Fragment;->ሧ:Z

    .line 82
    .line 83
    if-nez v1, :cond_64

    .line 84
    .line 85
    if-nez v0, :cond_5b

    .line 86
    .line 87
    new-instance v0, Landroid/os/Bundle;

    .line 88
    .line 89
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 90
    .line 91
    .line 92
    :cond_5b
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 93
    .line 94
    iget-boolean v1, v1, Landroidx/fragment/app/Fragment;->ሧ:Z

    .line 95
    .line 96
    const-string v2, "android:user_visible_hint"

    .line 97
    .line 98
    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 99
    .line 100
    .line 101
    :cond_64
    return-object v0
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

.method public 䅮()V
    .registers 6

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    iget-boolean v1, v0, Landroidx/fragment/app/Fragment;->ᔫ:Z

    .line 4
    .line 5
    if-eqz v1, :cond_5f

    .line 6
    .line 7
    iget-boolean v1, v0, Landroidx/fragment/app/Fragment;->ܓ:Z

    .line 8
    .line 9
    if-eqz v1, :cond_5f

    .line 10
    .line 11
    iget-boolean v0, v0, Landroidx/fragment/app/Fragment;->ฝ:Z

    .line 12
    .line 13
    if-nez v0, :cond_5f

    .line 14
    .line 15
    const/4 v0, 0x3

    .line 16
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_1a

    .line 21
    .line 22
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 23
    .line 24
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    :cond_1a
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 28
    .line 29
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->㠇(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 36
    .line 37
    iget-object v2, v2, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 38
    .line 39
    const/4 v3, 0x0

    .line 40
    invoke-virtual {v0, v1, v3, v2}, Landroidx/fragment/app/Fragment;->㱚(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 44
    .line 45
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 46
    .line 47
    if-eqz v0, :cond_5f

    .line 48
    .line 49
    const/4 v1, 0x0

    .line 50
    invoke-virtual {v0, v1}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    .line 51
    .line 52
    .line 53
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 54
    .line 55
    iget-object v2, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 56
    .line 57
    sget v3, Lࡗ/ᡋ;->Ⲩ:I

    .line 58
    .line 59
    invoke-virtual {v2, v3, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 63
    .line 64
    iget-boolean v2, v0, Landroidx/fragment/app/Fragment;->䇄:Z

    .line 65
    .line 66
    if-eqz v2, :cond_4a

    .line 67
    .line 68
    iget-object v0, v0, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 69
    .line 70
    const/16 v2, 0x8

    .line 71
    .line 72
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 73
    .line 74
    .line 75
    :cond_4a
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 76
    .line 77
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->〡()V

    .line 78
    .line 79
    .line 80
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 81
    .line 82
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 83
    .line 84
    iget-object v3, v2, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 85
    .line 86
    iget-object v4, v2, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 87
    .line 88
    invoke-virtual {v0, v2, v3, v4, v1}, Landroidx/fragment/app/䆛;->䆛(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;Z)V

    .line 89
    .line 90
    .line 91
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 92
    .line 93
    const/4 v1, 0x2

    .line 94
    iput v1, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 95
    .line 96
    :cond_5f
    return-void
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

.method public 䆛()V
    .registers 7

    .line 1
    iget-boolean v0, p0, Landroidx/fragment/app/㧷;->㷘:Z

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    if-eqz v0, :cond_13

    .line 5
    .line 6
    invoke-static {v1}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_12

    .line 11
    .line 12
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->㭈()Landroidx/fragment/app/Fragment;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    :cond_12
    return-void

    .line 20
    :cond_13
    const/4 v0, 0x0

    .line 21
    const/4 v2, 0x1

    .line 22
    :try_start_15
    iput-boolean v2, p0, Landroidx/fragment/app/㧷;->㷘:Z

    .line 23
    .line 24
    :goto_17
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->㷘()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    iget-object v4, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 29
    .line 30
    iget v5, v4, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 31
    .line 32
    if-eq v3, v5, :cond_cf

    .line 33
    .line 34
    if-le v3, v5, :cond_70

    .line 35
    .line 36
    add-int/lit8 v5, v5, 0x1

    .line 37
    .line 38
    packed-switch v5, :pswitch_data_10c

    .line 39
    .line 40
    .line 41
    goto :goto_17

    .line 42
    :pswitch_29
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->ܓ()V

    .line 43
    .line 44
    .line 45
    goto :goto_17

    .line 46
    :catchall_2d
    move-exception v1

    .line 47
    goto/16 :goto_109

    .line 48
    .line 49
    :pswitch_30
    const/4 v3, 0x6

    .line 50
    iput v3, v4, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 51
    .line 52
    goto :goto_17

    .line 53
    :pswitch_34
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->㬸()V

    .line 54
    .line 55
    .line 56
    goto :goto_17

    .line 57
    :pswitch_38
    iget-object v3, v4, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 58
    .line 59
    if-eqz v3, :cond_57

    .line 60
    .line 61
    iget-object v3, v4, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 62
    .line 63
    if-eqz v3, :cond_57

    .line 64
    .line 65
    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->㔋()Landroidx/fragment/app/ᠰ;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-static {v3, v4}, Landroidx/fragment/app/ཝ;->ᠰ(Landroid/view/ViewGroup;Landroidx/fragment/app/ᠰ;)Landroidx/fragment/app/ཝ;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    iget-object v4, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 74
    .line 75
    iget-object v4, v4, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 76
    .line 77
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    invoke-static {v4}, Landroidx/fragment/app/ཝ$䊌$ⰼ;->䊌(I)Landroidx/fragment/app/ཝ$䊌$ⰼ;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    invoke-virtual {v3, v4, p0}, Landroidx/fragment/app/ཝ;->ᡋ(Landroidx/fragment/app/ཝ$䊌$ⰼ;Landroidx/fragment/app/㧷;)V

    .line 86
    .line 87
    .line 88
    :cond_57
    iget-object v3, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 89
    .line 90
    const/4 v4, 0x4

    .line 91
    iput v4, v3, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 92
    .line 93
    goto :goto_17

    .line 94
    :pswitch_5d
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->Ⲩ()V

    .line 95
    .line 96
    .line 97
    goto :goto_17

    .line 98
    :pswitch_61
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->䅮()V

    .line 99
    .line 100
    .line 101
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->ⱍ()V

    .line 102
    .line 103
    .line 104
    goto :goto_17

    .line 105
    :pswitch_68
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->䊌()V

    .line 106
    .line 107
    .line 108
    goto :goto_17

    .line 109
    :pswitch_6c
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->ⰼ()V

    .line 110
    .line 111
    .line 112
    goto :goto_17

    .line 113
    :cond_70
    add-int/lit8 v5, v5, -0x1

    .line 114
    .line 115
    packed-switch v5, :pswitch_data_120

    .line 116
    .line 117
    .line 118
    goto :goto_17

    .line 119
    :pswitch_76
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->ᠰ()V

    .line 120
    .line 121
    .line 122
    goto :goto_17

    .line 123
    :pswitch_7a
    const/4 v3, 0x5

    .line 124
    iput v3, v4, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 125
    .line 126
    goto :goto_17

    .line 127
    :pswitch_7e
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->Ṝ()V

    .line 128
    .line 129
    .line 130
    goto :goto_17

    .line 131
    :pswitch_82
    const/4 v3, 0x3

    .line 132
    invoke-static {v3}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 133
    .line 134
    .line 135
    move-result v4

    .line 136
    if-eqz v4, :cond_8e

    .line 137
    .line 138
    iget-object v4, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 139
    .line 140
    invoke-static {v4}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    :cond_8e
    iget-object v4, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 144
    .line 145
    iget-object v5, v4, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 146
    .line 147
    if-eqz v5, :cond_9b

    .line 148
    .line 149
    iget-object v4, v4, Landroidx/fragment/app/Fragment;->㷘:Landroid/util/SparseArray;

    .line 150
    .line 151
    if-nez v4, :cond_9b

    .line 152
    .line 153
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->わ()V

    .line 154
    .line 155
    .line 156
    :cond_9b
    iget-object v4, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 157
    .line 158
    iget-object v5, v4, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 159
    .line 160
    if-eqz v5, :cond_b0

    .line 161
    .line 162
    iget-object v5, v4, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 163
    .line 164
    if-eqz v5, :cond_b0

    .line 165
    .line 166
    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->㔋()Landroidx/fragment/app/ᠰ;

    .line 167
    .line 168
    .line 169
    move-result-object v4

    .line 170
    invoke-static {v5, v4}, Landroidx/fragment/app/ཝ;->ᠰ(Landroid/view/ViewGroup;Landroidx/fragment/app/ᠰ;)Landroidx/fragment/app/ཝ;

    .line 171
    .line 172
    .line 173
    move-result-object v4

    .line 174
    invoke-virtual {v4, p0}, Landroidx/fragment/app/ཝ;->㷘(Landroidx/fragment/app/㧷;)V

    .line 175
    .line 176
    .line 177
    :cond_b0
    iget-object v4, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 178
    .line 179
    iput v3, v4, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 180
    .line 181
    goto/16 :goto_17

    .line 182
    .line 183
    :pswitch_b6
    iput-boolean v0, v4, Landroidx/fragment/app/Fragment;->ܓ:Z

    .line 184
    .line 185
    iput v1, v4, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 186
    .line 187
    goto/16 :goto_17

    .line 188
    .line 189
    :pswitch_bc
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->Խ()V

    .line 190
    .line 191
    .line 192
    iget-object v3, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 193
    .line 194
    iput v2, v3, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 195
    .line 196
    goto/16 :goto_17

    .line 197
    .line 198
    :pswitch_c5
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->㫗()V

    .line 199
    .line 200
    .line 201
    goto/16 :goto_17

    .line 202
    .line 203
    :pswitch_ca
    invoke-virtual {p0}, Landroidx/fragment/app/㧷;->ᜩ()V

    .line 204
    .line 205
    .line 206
    goto/16 :goto_17

    .line 207
    .line 208
    :cond_cf
    sget-boolean v1, Landroidx/fragment/app/ᠰ;->䆺:Z

    .line 209
    .line 210
    if-eqz v1, :cond_106

    .line 211
    .line 212
    iget-boolean v1, v4, Landroidx/fragment/app/Fragment;->ࡗ:Z

    .line 213
    .line 214
    if-eqz v1, :cond_106

    .line 215
    .line 216
    iget-object v1, v4, Landroidx/fragment/app/Fragment;->㨒:Landroid/view/View;

    .line 217
    .line 218
    if-eqz v1, :cond_f4

    .line 219
    .line 220
    iget-object v1, v4, Landroidx/fragment/app/Fragment;->ᚑ:Landroid/view/ViewGroup;

    .line 221
    .line 222
    if-eqz v1, :cond_f4

    .line 223
    .line 224
    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->㔋()Landroidx/fragment/app/ᠰ;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    invoke-static {v1, v2}, Landroidx/fragment/app/ཝ;->ᠰ(Landroid/view/ViewGroup;Landroidx/fragment/app/ᠰ;)Landroidx/fragment/app/ཝ;

    .line 229
    .line 230
    .line 231
    move-result-object v1

    .line 232
    iget-object v2, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 233
    .line 234
    iget-boolean v2, v2, Landroidx/fragment/app/Fragment;->䇄:Z

    .line 235
    .line 236
    if-eqz v2, :cond_f1

    .line 237
    .line 238
    invoke-virtual {v1, p0}, Landroidx/fragment/app/ཝ;->ⰼ(Landroidx/fragment/app/㧷;)V

    .line 239
    .line 240
    .line 241
    goto :goto_f4

    .line 242
    :cond_f1
    invoke-virtual {v1, p0}, Landroidx/fragment/app/ཝ;->䊌(Landroidx/fragment/app/㧷;)V

    .line 243
    .line 244
    .line 245
    :cond_f4
    :goto_f4
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 246
    .line 247
    iget-object v2, v1, Landroidx/fragment/app/Fragment;->㧷:Landroidx/fragment/app/ᠰ;

    .line 248
    .line 249
    if-eqz v2, :cond_fd

    .line 250
    .line 251
    invoke-virtual {v2, v1}, Landroidx/fragment/app/ᠰ;->ᶳ(Landroidx/fragment/app/Fragment;)V

    .line 252
    .line 253
    .line 254
    :cond_fd
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 255
    .line 256
    iput-boolean v0, v1, Landroidx/fragment/app/Fragment;->ࡗ:Z

    .line 257
    .line 258
    iget-boolean v2, v1, Landroidx/fragment/app/Fragment;->䇄:Z

    .line 259
    .line 260
    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->ఓ(Z)V
    :try_end_106
    .catchall {:try_start_15 .. :try_end_106} :catchall_2d

    .line 261
    .line 262
    .line 263
    :cond_106
    iput-boolean v0, p0, Landroidx/fragment/app/㧷;->㷘:Z

    .line 264
    .line 265
    return-void

    .line 266
    :goto_109
    iput-boolean v0, p0, Landroidx/fragment/app/㧷;->㷘:Z

    .line 267
    .line 268
    throw v1

    .line 269
    :pswitch_data_10c
    .packed-switch 0x0
        :pswitch_6c
        :pswitch_68
        :pswitch_61
        :pswitch_5d
        :pswitch_38
        :pswitch_34
        :pswitch_30
        :pswitch_29
    .end packed-switch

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
    :pswitch_data_120
    .packed-switch -0x1
        :pswitch_ca
        :pswitch_c5
        :pswitch_bc
        :pswitch_b6
        :pswitch_82
        :pswitch_7e
        :pswitch_7a
        :pswitch_76
    .end packed-switch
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

.method public 䊌()V
    .registers 5

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Landroidx/fragment/app/ᠰ;->㚽(I)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 14
    .line 15
    iget-boolean v1, v0, Landroidx/fragment/app/Fragment;->䂼:Z

    .line 16
    .line 17
    if-nez v1, :cond_2b

    .line 18
    .line 19
    iget-object v1, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 20
    .line 21
    iget-object v2, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 22
    .line 23
    const/4 v3, 0x0

    .line 24
    invoke-virtual {v1, v0, v2, v3}, Landroidx/fragment/app/䆛;->Խ(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V

    .line 25
    .line 26
    .line 27
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 28
    .line 29
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->㺹(Landroid/os/Bundle;)V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Landroidx/fragment/app/㧷;->Ⲩ:Landroidx/fragment/app/䆛;

    .line 35
    .line 36
    iget-object v1, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 37
    .line 38
    iget-object v2, v1, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 39
    .line 40
    invoke-virtual {v0, v1, v2, v3}, Landroidx/fragment/app/䆛;->ⰼ(Landroidx/fragment/app/Fragment;Landroid/os/Bundle;Z)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :cond_2b
    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ⰼ:Landroid/os/Bundle;

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->ॴ(Landroid/os/Bundle;)V

    .line 47
    .line 48
    .line 49
    iget-object v0, p0, Landroidx/fragment/app/㧷;->ⰼ:Landroidx/fragment/app/Fragment;

    .line 50
    .line 51
    const/4 v1, 0x1

    .line 52
    iput v1, v0, Landroidx/fragment/app/Fragment;->ᡋ:I

    .line 53
    .line 54
    return-void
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
