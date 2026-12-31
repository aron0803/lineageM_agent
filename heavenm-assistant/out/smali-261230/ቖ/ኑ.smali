.class public Lቖ/ኑ;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lቖ/ኑ$え;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public ࠀ:L㜫/㔜;

.field public ᥤ:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field public え:I

.field public 㟽:I

.field public 䅓:Lቖ/ኑ$え;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lቖ/ኑ$え;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, L㜫/㔜;

    .line 5
    .line 6
    invoke-direct {v0, p1}, L㜫/㔜;-><init>(Landroid/content/Context;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lቖ/ኑ;->ࠀ:L㜫/㔜;

    .line 10
    .line 11
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 12
    .line 13
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lቖ/ኑ;->ᥤ:Ljava/lang/ref/WeakReference;

    .line 17
    .line 18
    iput-object p2, p0, Lቖ/ኑ;->䅓:Lቖ/ኑ$え;

    .line 19
    .line 20
    return-void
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

.method public static synthetic ࠀ(Lቖ/ኑ;)V
    .registers 1

    .line 1
    invoke-virtual {p0}, Lቖ/ኑ;->䅓()V

    return-void
.end method

.method public static synthetic え(Lቖ/ኑ;)V
    .registers 1

    .line 1
    invoke-virtual {p0}, Lቖ/ኑ;->㔜()V

    return-void
.end method

.method public static synthetic 㟽(Lቖ/ኑ;)V
    .registers 1

    .line 1
    invoke-virtual {p0}, Lቖ/ኑ;->ᓤ()V

    return-void
.end method


# virtual methods
.method public bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/Void;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lቖ/ኑ;->ᥤ([Ljava/lang/Void;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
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

.method public bridge synthetic onCancelled(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lቖ/ኑ;->䋟(Ljava/lang/String;)V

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

.method public final synthetic ᓤ()V
    .registers 4

    .line 1
    iget-object v0, p0, Lቖ/ኑ;->ࠀ:L㜫/㔜;

    .line 2
    .line 3
    const-string v1, "wTVXI3ZJm/tUyn+sSsaZ0k/g+NsJXxz2r+fS1RjOBWmzVHxsI1X4sF6PGIYmlb++AfGlgRAPUe7Q\n"

    .line 4
    .line 5
    const-string v2, "JrH2xcXcc1XUL/A6r3w+NOd5F2eFt7d9SmJaMI1R4OI=\n"

    .line 6
    .line 7
    invoke-static {v1, v2}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const/16 v2, 0x7d0

    .line 12
    .line 13
    invoke-virtual {v0, v1, v2}, L㜫/㔜;->ࠀ(Ljava/lang/CharSequence;I)V

    .line 14
    .line 15
    .line 16
    return-void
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

.method public varargs ᥤ([Ljava/lang/Void;)Ljava/lang/String;
    .registers 5

    .line 1
    new-instance p1, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcom/lineagem/botv3/plugin/え;->ٷ()Lዙ/㪷;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_18

    .line 11
    .line 12
    invoke-virtual {v0}, Lዙ/㪷;->ࠀ()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    iput v1, p0, Lቖ/ኑ;->え:I

    .line 17
    .line 18
    invoke-virtual {v0}, Lዙ/㪷;->ᥤ()I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    iput v0, p0, Lቖ/ኑ;->㟽:I

    .line 23
    .line 24
    goto :goto_1d

    .line 25
    :cond_18
    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lቖ/ኑ;->え:I

    .line 27
    .line 28
    iput v0, p0, Lቖ/ኑ;->㟽:I

    .line 29
    .line 30
    :goto_1d
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_b3

    .line 35
    .line 36
    :try_start_23
    invoke-static {}, Lcom/lineagem/botv3/plugin/え;->ٷ()Lዙ/㪷;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    if-eqz v0, :cond_91

    .line 41
    .line 42
    invoke-virtual {v0}, Lዙ/㪷;->ࠀ()I

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    iget v2, p0, Lቖ/ኑ;->え:I

    .line 47
    .line 48
    if-ne v1, v2, :cond_4e

    .line 49
    .line 50
    invoke-virtual {v0}, Lዙ/㪷;->ᥤ()I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    iget v2, p0, Lቖ/ኑ;->㟽:I

    .line 55
    .line 56
    if-eq v1, v2, :cond_3a

    .line 57
    .line 58
    goto :goto_4e

    .line 59
    :cond_3a
    new-instance v0, Landroid/os/Handler;

    .line 60
    .line 61
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 66
    .line 67
    .line 68
    new-instance v1, Lቖ/㛲;

    .line 69
    .line 70
    invoke-direct {v1, p0}, Lቖ/㛲;-><init>(Lቖ/ኑ;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 74
    .line 75
    .line 76
    goto :goto_a7

    .line 77
    :catch_4c
    move-exception v0

    .line 78
    goto :goto_ae

    .line 79
    :cond_4e
    :goto_4e
    invoke-virtual {v0}, Lዙ/㪷;->ࠀ()I

    .line 80
    .line 81
    .line 82
    move-result v1

    .line 83
    iput v1, p0, Lቖ/ኑ;->え:I

    .line 84
    .line 85
    invoke-virtual {v0}, Lዙ/㪷;->ᥤ()I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    iput v0, p0, Lቖ/ኑ;->㟽:I

    .line 90
    .line 91
    iget v0, p0, Lቖ/ኑ;->え:I

    .line 92
    .line 93
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    const-string v0, "iA==\n"

    .line 97
    .line 98
    const-string v1, "pIzykDOC25plTINR5uS1XlKBV1o0eN2qLtwnxrLYQhE=\n"

    .line 99
    .line 100
    invoke-static {v0, v1}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    iget v0, p0, Lቖ/ኑ;->㟽:I

    .line 108
    .line 109
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    const-string v0, "ZQ==\n"

    .line 113
    .line 114
    const-string v1, "Xij8z5Z4kBFEacKHz0sMiWx01HNi8hQAhE3m72CFsjs=\n"

    .line 115
    .line 116
    invoke-static {v0, v1}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    new-instance v0, Landroid/os/Handler;

    .line 124
    .line 125
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 130
    .line 131
    .line 132
    new-instance v1, Lቖ/ಏ;

    .line 133
    .line 134
    invoke-direct {v1, p0}, Lቖ/ಏ;-><init>(Lቖ/ኑ;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 138
    .line 139
    .line 140
    const-wide/16 v0, 0x2ee

    .line 141
    .line 142
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 143
    .line 144
    .line 145
    goto :goto_a7

    .line 146
    :cond_91
    new-instance v0, Landroid/os/Handler;

    .line 147
    .line 148
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 153
    .line 154
    .line 155
    new-instance v1, Lቖ/㭋;

    .line 156
    .line 157
    invoke-direct {v1, p0}, Lቖ/㭋;-><init>(Lቖ/ኑ;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 161
    .line 162
    .line 163
    const-wide/16 v0, 0x4e2

    .line 164
    .line 165
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 166
    .line 167
    .line 168
    :goto_a7
    const-wide/16 v0, 0xfa

    .line 169
    .line 170
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_ac
    .catch Ljava/lang/InterruptedException; {:try_start_23 .. :try_end_ac} :catch_4c

    .line 171
    .line 172
    .line 173
    goto/16 :goto_1d

    .line 174
    .line 175
    :goto_ae
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 176
    .line 177
    .line 178
    goto/16 :goto_1d

    .line 179
    .line 180
    :cond_b3
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    .line 181
    .line 182
    .line 183
    move-result v0

    .line 184
    if-lez v0, :cond_c7

    .line 185
    .line 186
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    .line 187
    .line 188
    .line 189
    move-result v0

    .line 190
    add-int/lit8 v0, v0, -0x1

    .line 191
    .line 192
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object p1

    .line 199
    return-object p1

    .line 200
    :cond_c7
    const/4 p1, 0x0

    .line 201
    return-object p1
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

.method public final synthetic 㔜()V
    .registers 4

    .line 1
    iget-object v0, p0, Lቖ/ኑ;->ࠀ:L㜫/㔜;

    .line 2
    .line 3
    const-string v1, "dMsmTG5AH8jvuI2uGsE59fNqhPZ7\n"

    .line 4
    .line 5
    const-string v2, "nGCtpdXe+VtlXREe/FyGElTRYX3uzeSwOjpdbvyYJjI=\n"

    .line 6
    .line 7
    invoke-static {v1, v2}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const/16 v2, 0x7d0

    .line 12
    .line 13
    invoke-virtual {v0, v1, v2}, L㜫/㔜;->ࠀ(Ljava/lang/CharSequence;I)V

    .line 14
    .line 15
    .line 16
    return-void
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

.method public final synthetic 䅓()V
    .registers 4

    .line 1
    iget-object v0, p0, Lቖ/ኑ;->ࠀ:L㜫/㔜;

    .line 2
    .line 3
    const-string v1, "1VrzCwRp0guF+0m4Doy/pGlL/J0Y\n"

    .line 4
    .line 5
    const-string v2, "MO1B46zxO4cBHO4D6wcqQdPsGjWBf3KB+VaBMU63fnY=\n"

    .line 6
    .line 7
    invoke-static {v1, v2}, L㖛/ᓤ;->え(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const/16 v2, 0x7d0

    .line 12
    .line 13
    invoke-virtual {v0, v1, v2}, L㜫/㔜;->ࠀ(Ljava/lang/CharSequence;I)V

    .line 14
    .line 15
    .line 16
    return-void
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

.method public 䋟(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onCancelled(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_c

    .line 5
    .line 6
    iget-object v0, p0, Lቖ/ኑ;->䅓:Lቖ/ኑ$え;

    .line 7
    .line 8
    if-eqz v0, :cond_c

    .line 9
    .line 10
    invoke-interface {v0, p1}, Lቖ/ኑ$え;->え(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    :cond_c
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
