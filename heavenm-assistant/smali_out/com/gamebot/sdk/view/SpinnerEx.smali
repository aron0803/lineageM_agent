.class public Lcom/gamebot/sdk/view/SpinnerEx;
.super Landroidx/appcompat/widget/AppCompatSpinner;
.source "SourceFile"

# interfaces
.implements L㝬/ⰼ;


# instance fields
.field public ᔫ:Z

.field public ᠰ:Z

.field public 㭈:Ljava/lang/String;

.field public 㿊:I

.field public 䆛:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 1
    const v0, 0x1010081

    .line 2
    .line 3
    .line 4
    invoke-direct {p0, p1, p2, v0}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 5
    .line 6
    .line 7
    const-string v0, ""

    .line 8
    .line 9
    iput-object v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㭈:Ljava/lang/String;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㿊:I

    .line 13
    .line 14
    iput-boolean v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->䆛:Z

    .line 15
    .line 16
    iput-boolean v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->ᠰ:Z

    .line 17
    .line 18
    iput-boolean v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->ᔫ:Z

    .line 19
    .line 20
    invoke-direct {p0, p1, p2}, Lcom/gamebot/sdk/view/SpinnerEx;->䊌(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    .line 22
    .line 23
    return-void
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

.method public static synthetic 㷘(Lcom/gamebot/sdk/view/SpinnerEx;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/gamebot/sdk/view/SpinnerEx;->ⱍ(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method private 䊌(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eqz p2, :cond_4a

    .line 3
    .line 4
    sget-object v1, Lcom/gamebot/sdk/ᜩ;->ᮋ:[I

    .line 5
    .line 6
    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    sget p2, Lcom/gamebot/sdk/ᜩ;->ᨩ:I

    .line 11
    .line 12
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    iput-object p2, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㭈:Ljava/lang/String;

    .line 17
    .line 18
    sget p2, Lcom/gamebot/sdk/ᜩ;->ⰱ:I

    .line 19
    .line 20
    const/4 v1, 0x0

    .line 21
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 22
    .line 23
    .line 24
    move-result p2

    .line 25
    iput p2, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㿊:I

    .line 26
    .line 27
    sget p2, Lcom/gamebot/sdk/ᜩ;->ℏ:I

    .line 28
    .line 29
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 30
    .line 31
    .line 32
    move-result p2

    .line 33
    iput-boolean p2, p0, Lcom/gamebot/sdk/view/SpinnerEx;->ᔫ:Z

    .line 34
    .line 35
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0}, Landroid/widget/AbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p1, :cond_4a

    .line 43
    .line 44
    iget-object p1, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㭈:Ljava/lang/String;

    .line 45
    .line 46
    iget p2, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㿊:I

    .line 47
    .line 48
    invoke-static {p1, p2}, L䄒/Ⲩ;->㷘(Ljava/lang/String;I)I

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    invoke-virtual {p0}, Landroid/widget/AbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    invoke-interface {p2}, Landroid/widget/Adapter;->getCount()I

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    if-ge p1, p2, :cond_48

    .line 61
    .line 62
    iget-object p1, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㭈:Ljava/lang/String;

    .line 63
    .line 64
    iget p2, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㿊:I

    .line 65
    .line 66
    invoke-static {p1, p2}, L䄒/Ⲩ;->㷘(Ljava/lang/String;I)I

    .line 67
    .line 68
    .line 69
    move-result p1

    .line 70
    invoke-virtual {p0, p1}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 71
    .line 72
    .line 73
    :cond_48
    iput-boolean v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->䆛:Z

    .line 74
    .line 75
    :cond_4a
    iput-boolean v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->ᠰ:Z

    .line 76
    .line 77
    return-void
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
.method public getDefaultIndex()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㿊:I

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

.method public getUniqueKey()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㭈:Ljava/lang/String;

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

.method public performClick()Z
    .registers 5

    .line 1
    iget-boolean v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->ᔫ:Z

    .line 2
    .line 3
    if-eqz v0, :cond_78

    .line 4
    .line 5
    new-instance v0, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    :goto_a
    invoke-virtual {p0}, Landroid/widget/AbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-interface {v2}, Landroid/widget/Adapter;->getCount()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-ge v1, v2, :cond_24

    .line 20
    .line 21
    invoke-virtual {p0}, Landroid/widget/AbsSpinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    invoke-interface {v2, v1}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v2, Ljava/lang/String;

    .line 30
    .line 31
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    add-int/lit8 v1, v1, 0x1

    .line 35
    .line 36
    goto :goto_a

    .line 37
    :cond_24
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    new-array v1, v1, [Ljava/lang/CharSequence;

    .line 42
    .line 43
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    new-instance v0, Landroidx/appcompat/app/Ⲩ$Ⲩ;

    .line 47
    .line 48
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    sget v3, Lcom/gamebot/sdk/Խ;->Ⲩ:I

    .line 53
    .line 54
    invoke-direct {v0, v2, v3}, Landroidx/appcompat/app/Ⲩ$Ⲩ;-><init>(Landroid/content/Context;I)V

    .line 55
    .line 56
    .line 57
    new-instance v2, L㝬/䊌;

    .line 58
    .line 59
    invoke-direct {v2, p0}, L㝬/䊌;-><init>(Lcom/gamebot/sdk/view/SpinnerEx;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/Ⲩ$Ⲩ;->ᜩ([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/Ⲩ$Ⲩ;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-virtual {v0}, Landroidx/appcompat/app/Ⲩ$Ⲩ;->Ⲩ()Landroidx/appcompat/app/Ⲩ;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 71
    .line 72
    const/16 v2, 0x1a

    .line 73
    .line 74
    if-lt v1, v2, :cond_55

    .line 75
    .line 76
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    const/16 v2, 0x7f6

    .line 81
    .line 82
    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 83
    .line 84
    .line 85
    goto :goto_5e

    .line 86
    :cond_55
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    const/16 v2, 0x7d3

    .line 91
    .line 92
    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 93
    .line 94
    .line 95
    :goto_5e
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    const/16 v3, 0x50

    .line 104
    .line 105
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 106
    .line 107
    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 108
    .line 109
    and-int/lit8 v3, v3, -0x3

    .line 110
    .line 111
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 112
    .line 113
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 117
    .line 118
    .line 119
    const/4 v0, 0x1

    .line 120
    return v0

    .line 121
    :cond_78
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatSpinner;->performClick()Z

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    return v0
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

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 2

    .line 1
    check-cast p1, Landroid/widget/SpinnerAdapter;

    invoke-virtual {p0, p1}, Lcom/gamebot/sdk/view/SpinnerEx;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/SpinnerAdapter;)V
    .registers 3

    .line 2
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSpinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 3
    iget-boolean p1, p0, Lcom/gamebot/sdk/view/SpinnerEx;->䆛:Z

    if-nez p1, :cond_19

    iget-boolean p1, p0, Lcom/gamebot/sdk/view/SpinnerEx;->ᠰ:Z

    if-eqz p1, :cond_19

    .line 4
    iget-object p1, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㭈:Ljava/lang/String;

    iget v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㿊:I

    invoke-static {p1, v0}, L䄒/Ⲩ;->㷘(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/AdapterView;->setSelection(I)V

    const/4 p1, 0x1

    .line 5
    iput-boolean p1, p0, Lcom/gamebot/sdk/view/SpinnerEx;->䆛:Z

    :cond_19
    return-void
.end method

.method public ⰼ()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/gamebot/sdk/view/SpinnerEx;->㭈:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-static {v0, v1}, L䄒/Ⲩ;->䅮(Ljava/lang/String;I)V

    .line 8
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
.end method

.method public final synthetic ⱍ(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1
    if-ltz p2, :cond_5

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 4
    .line 5
    .line 6
    :cond_5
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
