.class public Landroidx/lifecycle/ॷ;
.super Landroidx/lifecycle/ҝ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/lifecycle/ॷ$ᝠ;
    }
.end annotation


# instance fields
.field public ҝ:Z

.field public ܟ:L㣕/ᝠ;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u38d5/\u1760<",
            "Landroidx/lifecycle/\u2c7e;",
            "Landroidx/lifecycle/\u0977$\u1760;",
            ">;"
        }
    .end annotation
.end field

.field public ढ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/lifecycle/\u049d$\u2d62;",
            ">;"
        }
    .end annotation
.end field

.field public ᙝ:Z

.field public final Ȿ:Z

.field public ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

.field public final 䀂:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/lifecycle/\u2d41;",
            ">;"
        }
    .end annotation
.end field

.field public 䊑:I


# direct methods
.method public constructor <init>(Landroidx/lifecycle/ⵁ;)V
    .registers 3

    const/4 v0, 0x1

    .line 1
    invoke-direct {p0, p1, v0}, Landroidx/lifecycle/ॷ;-><init>(Landroidx/lifecycle/ⵁ;Z)V

    return-void
.end method

.method public constructor <init>(Landroidx/lifecycle/ⵁ;Z)V
    .registers 4

    .line 2
    invoke-direct {p0}, Landroidx/lifecycle/ҝ;-><init>()V

    .line 3
    new-instance v0, L㣕/ᝠ;

    invoke-direct {v0}, L㣕/ᝠ;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Landroidx/lifecycle/ॷ;->䊑:I

    .line 5
    iput-boolean v0, p0, Landroidx/lifecycle/ॷ;->ҝ:Z

    .line 6
    iput-boolean v0, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/ॷ;->ढ:Ljava/util/ArrayList;

    .line 8
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/lifecycle/ॷ;->䀂:Ljava/lang/ref/WeakReference;

    .line 9
    sget-object p1, Landroidx/lifecycle/ҝ$ⵢ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    iput-object p1, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 10
    iput-boolean p2, p0, Landroidx/lifecycle/ॷ;->Ȿ:Z

    return-void
.end method

.method public static ॷ(Landroidx/lifecycle/ҝ$ⵢ;Landroidx/lifecycle/ҝ$ⵢ;)Landroidx/lifecycle/ҝ$ⵢ;
    .registers 3

    .line 1
    if-eqz p1, :cond_9

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-gez v0, :cond_9

    .line 8
    .line 9
    return-object p1

    .line 10
    :cond_9
    return-object p0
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


# virtual methods
.method public final ҝ(Ljava/lang/String;)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RestrictedApi"
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Landroidx/lifecycle/ॷ;->Ȿ:Z

    .line 2
    .line 3
    if-eqz v0, :cond_2b

    .line 4
    .line 5
    invoke-static {}, Lү/ᝠ;->䀂()Lү/ᝠ;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Lү/ᝠ;->ܟ()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_f

    .line 14
    .line 15
    goto :goto_2b

    .line 16
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 17
    .line 18
    new-instance v1, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 21
    .line 22
    .line 23
    const-string v2, "Method "

    .line 24
    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    const-string p1, " must be called on the main thread"

    .line 32
    .line 33
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw v0

    .line 44
    :cond_2b
    :goto_2b
    return-void
.end method

.method public final ү(Landroidx/lifecycle/ҝ$ⵢ;)V
    .registers 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ढ:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4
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

.method public final ڃ(Landroidx/lifecycle/ҝ$ⵢ;)V
    .registers 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 2
    .line 3
    if-ne v0, p1, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    iput-object p1, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 7
    .line 8
    iget-boolean p1, p0, Landroidx/lifecycle/ॷ;->ҝ:Z

    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    if-nez p1, :cond_1a

    .line 12
    .line 13
    iget p1, p0, Landroidx/lifecycle/ॷ;->䊑:I

    .line 14
    .line 15
    if-eqz p1, :cond_11

    .line 16
    .line 17
    goto :goto_1a

    .line 18
    :cond_11
    iput-boolean v0, p0, Landroidx/lifecycle/ॷ;->ҝ:Z

    .line 19
    .line 20
    invoke-virtual {p0}, Landroidx/lifecycle/ॷ;->㰚()V

    .line 21
    .line 22
    .line 23
    const/4 p1, 0x0

    .line 24
    iput-boolean p1, p0, Landroidx/lifecycle/ॷ;->ҝ:Z

    .line 25
    .line 26
    return-void

    .line 27
    :cond_1a
    :goto_1a
    iput-boolean v0, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 28
    .line 29
    return-void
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

.method public ܟ()Landroidx/lifecycle/ҝ$ⵢ;
    .registers 2

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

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

.method public ढ(Landroidx/lifecycle/ҝ$ܟ;)V
    .registers 3

    .line 1
    const-string v0, "handleLifecycleEvent"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/ॷ;->ҝ(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroidx/lifecycle/ҝ$ܟ;->䀂()Landroidx/lifecycle/ҝ$ⵢ;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p0, p1}, Landroidx/lifecycle/ॷ;->ڃ(Landroidx/lifecycle/ҝ$ⵢ;)V

    .line 11
    .line 12
    .line 13
    return-void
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

.method public final ᙝ(Landroidx/lifecycle/ⵁ;)V
    .registers 7

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 2
    .line 3
    invoke-virtual {v0}, L㣕/ܟ;->ⵢ()L㣕/ܟ$䀂;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_65

    .line 12
    .line 13
    iget-boolean v1, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 14
    .line 15
    if-nez v1, :cond_65

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Ljava/util/Map$Entry;

    .line 22
    .line 23
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    check-cast v2, Landroidx/lifecycle/ॷ$ᝠ;

    .line 28
    .line 29
    :goto_1c
    iget-object v3, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 30
    .line 31
    iget-object v4, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 32
    .line 33
    invoke-virtual {v3, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    if-gez v3, :cond_6

    .line 38
    .line 39
    iget-boolean v3, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 40
    .line 41
    if-nez v3, :cond_6

    .line 42
    .line 43
    iget-object v3, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 44
    .line 45
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    check-cast v4, Landroidx/lifecycle/Ȿ;

    .line 50
    .line 51
    invoke-virtual {v3, v4}, L㣕/ᝠ;->contains(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_6

    .line 56
    .line 57
    iget-object v3, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 58
    .line 59
    invoke-virtual {p0, v3}, Landroidx/lifecycle/ॷ;->ү(Landroidx/lifecycle/ҝ$ⵢ;)V

    .line 60
    .line 61
    .line 62
    iget-object v3, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 63
    .line 64
    invoke-static {v3}, Landroidx/lifecycle/ҝ$ܟ;->䊑(Landroidx/lifecycle/ҝ$ⵢ;)Landroidx/lifecycle/ҝ$ܟ;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    if-eqz v3, :cond_4c

    .line 69
    .line 70
    invoke-virtual {v2, p1, v3}, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ(Landroidx/lifecycle/ⵁ;Landroidx/lifecycle/ҝ$ܟ;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0}, Landroidx/lifecycle/ॷ;->ㅌ()V

    .line 74
    .line 75
    .line 76
    goto :goto_1c

    .line 77
    :cond_4c
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 78
    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    .line 80
    .line 81
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 82
    .line 83
    .line 84
    const-string v1, "no event up from "

    .line 85
    .line 86
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    iget-object v1, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 90
    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    throw p1

    .line 102
    :cond_65
    return-void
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

.method public ᝠ(Landroidx/lifecycle/Ȿ;)V
    .registers 8

    .line 1
    const-string v0, "addObserver"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/ॷ;->ҝ(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 7
    .line 8
    sget-object v1, Landroidx/lifecycle/ҝ$ⵢ;->ܟ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 9
    .line 10
    if-ne v0, v1, :cond_c

    .line 11
    .line 12
    goto :goto_e

    .line 13
    :cond_c
    sget-object v1, Landroidx/lifecycle/ҝ$ⵢ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 14
    .line 15
    :goto_e
    new-instance v0, Landroidx/lifecycle/ॷ$ᝠ;

    .line 16
    .line 17
    invoke-direct {v0, p1, v1}, Landroidx/lifecycle/ॷ$ᝠ;-><init>(Landroidx/lifecycle/Ȿ;Landroidx/lifecycle/ҝ$ⵢ;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 21
    .line 22
    invoke-virtual {v1, p1, v0}, L㣕/ᝠ;->ҝ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v1, Landroidx/lifecycle/ॷ$ᝠ;

    .line 27
    .line 28
    if-eqz v1, :cond_1e

    .line 29
    .line 30
    goto :goto_28

    .line 31
    :cond_1e
    iget-object v1, p0, Landroidx/lifecycle/ॷ;->䀂:Ljava/lang/ref/WeakReference;

    .line 32
    .line 33
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    check-cast v1, Landroidx/lifecycle/ⵁ;

    .line 38
    .line 39
    if-nez v1, :cond_29

    .line 40
    .line 41
    :goto_28
    return-void

    .line 42
    :cond_29
    iget v2, p0, Landroidx/lifecycle/ॷ;->䊑:I

    .line 43
    .line 44
    const/4 v3, 0x1

    .line 45
    if-nez v2, :cond_35

    .line 46
    .line 47
    iget-boolean v2, p0, Landroidx/lifecycle/ॷ;->ҝ:Z

    .line 48
    .line 49
    if-eqz v2, :cond_33

    .line 50
    .line 51
    goto :goto_35

    .line 52
    :cond_33
    const/4 v2, 0x0

    .line 53
    goto :goto_36

    .line 54
    :cond_35
    :goto_35
    move v2, v3

    .line 55
    :goto_36
    invoke-virtual {p0, p1}, Landroidx/lifecycle/ॷ;->䊑(Landroidx/lifecycle/Ȿ;)Landroidx/lifecycle/ҝ$ⵢ;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    iget v5, p0, Landroidx/lifecycle/ॷ;->䊑:I

    .line 60
    .line 61
    add-int/2addr v5, v3

    .line 62
    iput v5, p0, Landroidx/lifecycle/ॷ;->䊑:I

    .line 63
    .line 64
    :goto_3f
    iget-object v5, v0, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 65
    .line 66
    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    if-gez v4, :cond_80

    .line 71
    .line 72
    iget-object v4, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 73
    .line 74
    invoke-virtual {v4, p1}, L㣕/ᝠ;->contains(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-eqz v4, :cond_80

    .line 79
    .line 80
    iget-object v4, v0, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 81
    .line 82
    invoke-virtual {p0, v4}, Landroidx/lifecycle/ॷ;->ү(Landroidx/lifecycle/ҝ$ⵢ;)V

    .line 83
    .line 84
    .line 85
    iget-object v4, v0, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 86
    .line 87
    invoke-static {v4}, Landroidx/lifecycle/ҝ$ܟ;->䊑(Landroidx/lifecycle/ҝ$ⵢ;)Landroidx/lifecycle/ҝ$ܟ;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    if-eqz v4, :cond_67

    .line 92
    .line 93
    invoke-virtual {v0, v1, v4}, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ(Landroidx/lifecycle/ⵁ;Landroidx/lifecycle/ҝ$ܟ;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0}, Landroidx/lifecycle/ॷ;->ㅌ()V

    .line 97
    .line 98
    .line 99
    invoke-virtual {p0, p1}, Landroidx/lifecycle/ॷ;->䊑(Landroidx/lifecycle/Ȿ;)Landroidx/lifecycle/ҝ$ⵢ;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    goto :goto_3f

    .line 104
    :cond_67
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 105
    .line 106
    new-instance v1, Ljava/lang/StringBuilder;

    .line 107
    .line 108
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 109
    .line 110
    .line 111
    const-string v2, "no event up from "

    .line 112
    .line 113
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    iget-object v0, v0, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 117
    .line 118
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    throw p1

    .line 129
    :cond_80
    if-nez v2, :cond_85

    .line 130
    .line 131
    invoke-virtual {p0}, Landroidx/lifecycle/ॷ;->㰚()V

    .line 132
    .line 133
    .line 134
    :cond_85
    iget p1, p0, Landroidx/lifecycle/ॷ;->䊑:I

    .line 135
    .line 136
    sub-int/2addr p1, v3

    .line 137
    iput p1, p0, Landroidx/lifecycle/ॷ;->䊑:I

    .line 138
    .line 139
    return-void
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

.method public final Ȿ()Z
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 2
    .line 3
    invoke-virtual {v0}, L㣕/ܟ;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-nez v0, :cond_a

    .line 9
    .line 10
    return v1

    .line 11
    :cond_a
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 12
    .line 13
    invoke-virtual {v0}, L㣕/ܟ;->ᝠ()Ljava/util/Map$Entry;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Landroidx/lifecycle/ॷ$ᝠ;

    .line 22
    .line 23
    iget-object v0, v0, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 24
    .line 25
    iget-object v2, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 26
    .line 27
    invoke-virtual {v2}, L㣕/ܟ;->䀂()Ljava/util/Map$Entry;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    check-cast v2, Landroidx/lifecycle/ॷ$ᝠ;

    .line 36
    .line 37
    iget-object v2, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 38
    .line 39
    if-ne v0, v2, :cond_2d

    .line 40
    .line 41
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 42
    .line 43
    if-ne v0, v2, :cond_2d

    .line 44
    .line 45
    return v1

    .line 46
    :cond_2d
    const/4 v0, 0x0

    .line 47
    return v0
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

.method public ⵁ(Landroidx/lifecycle/ҝ$ⵢ;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    const-string v0, "markState"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/ॷ;->ҝ(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Landroidx/lifecycle/ॷ;->㣕(Landroidx/lifecycle/ҝ$ⵢ;)V

    .line 7
    .line 8
    .line 9
    return-void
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

.method public ⵢ(Landroidx/lifecycle/Ȿ;)V
    .registers 3

    .line 1
    const-string v0, "removeObserver"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/ॷ;->ҝ(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 7
    .line 8
    invoke-virtual {v0, p1}, L㣕/ᝠ;->ᙝ(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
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
    .line 44
.end method

.method public final ㅌ()V
    .registers 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ढ:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    add-int/lit8 v1, v1, -0x1

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    return-void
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

.method public 㣕(Landroidx/lifecycle/ҝ$ⵢ;)V
    .registers 3

    .line 1
    const-string v0, "setCurrentState"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/ॷ;->ҝ(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Landroidx/lifecycle/ॷ;->ڃ(Landroidx/lifecycle/ҝ$ⵢ;)V

    .line 7
    .line 8
    .line 9
    return-void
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

.method public final 㰚()V
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->䀂:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroidx/lifecycle/ⵁ;

    .line 8
    .line 9
    if-eqz v0, :cond_4f

    .line 10
    .line 11
    :cond_a
    :goto_a
    invoke-virtual {p0}, Landroidx/lifecycle/ॷ;->Ȿ()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const/4 v2, 0x0

    .line 16
    if-nez v1, :cond_4c

    .line 17
    .line 18
    iput-boolean v2, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 19
    .line 20
    iget-object v1, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 21
    .line 22
    iget-object v2, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 23
    .line 24
    invoke-virtual {v2}, L㣕/ܟ;->ᝠ()Ljava/util/Map$Entry;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Landroidx/lifecycle/ॷ$ᝠ;

    .line 33
    .line 34
    iget-object v2, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 35
    .line 36
    invoke-virtual {v1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-gez v1, :cond_2c

    .line 41
    .line 42
    invoke-virtual {p0, v0}, Landroidx/lifecycle/ॷ;->䀂(Landroidx/lifecycle/ⵁ;)V

    .line 43
    .line 44
    .line 45
    :cond_2c
    iget-object v1, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 46
    .line 47
    invoke-virtual {v1}, L㣕/ܟ;->䀂()Ljava/util/Map$Entry;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    iget-boolean v2, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 52
    .line 53
    if-nez v2, :cond_a

    .line 54
    .line 55
    if-eqz v1, :cond_a

    .line 56
    .line 57
    iget-object v2, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 58
    .line 59
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    check-cast v1, Landroidx/lifecycle/ॷ$ᝠ;

    .line 64
    .line 65
    iget-object v1, v1, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 66
    .line 67
    invoke-virtual {v2, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-lez v1, :cond_a

    .line 72
    .line 73
    invoke-virtual {p0, v0}, Landroidx/lifecycle/ॷ;->ᙝ(Landroidx/lifecycle/ⵁ;)V

    .line 74
    .line 75
    .line 76
    goto :goto_a

    .line 77
    :cond_4c
    iput-boolean v2, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 78
    .line 79
    return-void

    .line 80
    :cond_4f
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 81
    .line 82
    const-string v1, "LifecycleOwner of this LifecycleRegistry is alreadygarbage collected. It is too late to change lifecycle state."

    .line 83
    .line 84
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    throw v0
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

.method public final 䀂(Landroidx/lifecycle/ⵁ;)V
    .registers 7

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 2
    .line 3
    invoke-virtual {v0}, L㣕/ܟ;->descendingIterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_67

    .line 12
    .line 13
    iget-boolean v1, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 14
    .line 15
    if-nez v1, :cond_67

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Ljava/util/Map$Entry;

    .line 22
    .line 23
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    check-cast v2, Landroidx/lifecycle/ॷ$ᝠ;

    .line 28
    .line 29
    :goto_1c
    iget-object v3, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 30
    .line 31
    iget-object v4, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 32
    .line 33
    invoke-virtual {v3, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    if-lez v3, :cond_6

    .line 38
    .line 39
    iget-boolean v3, p0, Landroidx/lifecycle/ॷ;->ᙝ:Z

    .line 40
    .line 41
    if-nez v3, :cond_6

    .line 42
    .line 43
    iget-object v3, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 44
    .line 45
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    check-cast v4, Landroidx/lifecycle/Ȿ;

    .line 50
    .line 51
    invoke-virtual {v3, v4}, L㣕/ᝠ;->contains(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_6

    .line 56
    .line 57
    iget-object v3, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 58
    .line 59
    invoke-static {v3}, Landroidx/lifecycle/ҝ$ܟ;->ܟ(Landroidx/lifecycle/ҝ$ⵢ;)Landroidx/lifecycle/ҝ$ܟ;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    if-eqz v3, :cond_4e

    .line 64
    .line 65
    invoke-virtual {v3}, Landroidx/lifecycle/ҝ$ܟ;->䀂()Landroidx/lifecycle/ҝ$ⵢ;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-virtual {p0, v4}, Landroidx/lifecycle/ॷ;->ү(Landroidx/lifecycle/ҝ$ⵢ;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2, p1, v3}, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ(Landroidx/lifecycle/ⵁ;Landroidx/lifecycle/ҝ$ܟ;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroidx/lifecycle/ॷ;->ㅌ()V

    .line 76
    .line 77
    .line 78
    goto :goto_1c

    .line 79
    :cond_4e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 80
    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    .line 82
    .line 83
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    .line 85
    .line 86
    const-string v1, "no event down from "

    .line 87
    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    iget-object v1, v2, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 92
    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    throw p1

    .line 104
    :cond_67
    return-void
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

.method public final 䊑(Landroidx/lifecycle/Ȿ;)Landroidx/lifecycle/ҝ$ⵢ;
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ܟ:L㣕/ᝠ;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, L㣕/ᝠ;->ढ(Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    const/4 v0, 0x0

    .line 8
    if-eqz p1, :cond_12

    .line 9
    .line 10
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    check-cast p1, Landroidx/lifecycle/ॷ$ᝠ;

    .line 15
    .line 16
    iget-object p1, p1, Landroidx/lifecycle/ॷ$ᝠ;->ᝠ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 17
    .line 18
    goto :goto_13

    .line 19
    :cond_12
    move-object p1, v0

    .line 20
    :goto_13
    iget-object v1, p0, Landroidx/lifecycle/ॷ;->ढ:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-nez v1, :cond_29

    .line 27
    .line 28
    iget-object v0, p0, Landroidx/lifecycle/ॷ;->ढ:Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    add-int/lit8 v1, v1, -0x1

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Landroidx/lifecycle/ҝ$ⵢ;

    .line 41
    .line 42
    :cond_29
    iget-object v1, p0, Landroidx/lifecycle/ॷ;->ⵢ:Landroidx/lifecycle/ҝ$ⵢ;

    .line 43
    .line 44
    invoke-static {v1, p1}, Landroidx/lifecycle/ॷ;->ॷ(Landroidx/lifecycle/ҝ$ⵢ;Landroidx/lifecycle/ҝ$ⵢ;)Landroidx/lifecycle/ҝ$ⵢ;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    invoke-static {p1, v0}, Landroidx/lifecycle/ॷ;->ॷ(Landroidx/lifecycle/ҝ$ⵢ;Landroidx/lifecycle/ҝ$ⵢ;)Landroidx/lifecycle/ҝ$ⵢ;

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
