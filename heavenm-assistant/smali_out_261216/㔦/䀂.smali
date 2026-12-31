.class public abstract L㔦/䀂;
.super L䈐/ܟ$ⵢ;
.source "SourceFile"

# interfaces
.implements L䈐/ܟ$ҝ;


# static fields
.field public static final ҝ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final ढ:[B

.field public static final ᙝ:Ljava/lang/String;


# instance fields
.field public ܟ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final ᝠ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "L\u3526/\u314c;",
            ">;"
        }
    .end annotation
.end field

.field public ⵢ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public 䀂:Ljava/util/concurrent/Executor;

.field public 䊑:L䈐/ܟ$䊑;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, L㔦/䀂;->ҝ:Ljava/util/List;

    .line 8
    .line 9
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, L㔦/䀂;->ᙝ:Ljava/lang/String;

    .line 18
    .line 19
    const-string v1, "__RET=$?;echo %1$s;echo %1$s >&2;echo $__RET;unset __RET\n"

    .line 20
    .line 21
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sput-object v0, L㔦/䀂;->ढ:[B

    .line 36
    .line 37
    return-void
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, L䈐/ܟ$ⵢ;-><init>()V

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
    iput-object v0, p0, L㔦/䀂;->ᝠ:Ljava/util/List;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, L㔦/䀂;->ܟ:Ljava/util/List;

    .line 13
    .line 14
    sget-object v0, L㔦/䀂;->ҝ:Ljava/util/List;

    .line 15
    .line 16
    iput-object v0, p0, L㔦/䀂;->ⵢ:Ljava/util/List;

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

.method public static synthetic 䀂(L㔦/䀂;L㔦/Ȿ;)V
    .registers 2

    .line 1
    iget-object p0, p0, L㔦/䀂;->䊑:L䈐/ܟ$䊑;

    .line 2
    .line 3
    invoke-interface {p0, p1}, L䈐/ܟ$䊑;->ᝠ(L䈐/ܟ$䀂;)V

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
.method public final ҝ()V
    .registers 3

    .line 1
    iget-object v0, p0, L㔦/䀂;->ᝠ:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_16

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, L㔦/ㅌ;

    .line 18
    .line 19
    invoke-interface {v1}, L㔦/ㅌ;->close()V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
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
.end method

.method public ܟ(Ljava/io/OutputStream;Ljava/io/InputStream;Ljava/io/InputStream;)V
    .registers 10

    .line 1
    iget-object v0, p0, L㔦/䀂;->ܟ:Ljava/util/List;

    .line 2
    .line 3
    sget-object v1, L㔦/䀂;->ҝ:Ljava/util/List;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-ne v0, v1, :cond_a

    .line 8
    .line 9
    move v4, v3

    .line 10
    goto :goto_b

    .line 11
    :cond_a
    move v4, v2

    .line 12
    :goto_b
    iget-object v5, p0, L㔦/䀂;->ⵢ:Ljava/util/List;

    .line 13
    .line 14
    if-ne v5, v1, :cond_10

    .line 15
    .line 16
    move v2, v3

    .line 17
    :cond_10
    const/4 v1, 0x0

    .line 18
    if-eqz v4, :cond_1e

    .line 19
    .line 20
    iget-object v0, p0, L㔦/䀂;->䊑:L䈐/ܟ$䊑;

    .line 21
    .line 22
    if-nez v0, :cond_19

    .line 23
    .line 24
    move-object v0, v1

    .line 25
    goto :goto_1e

    .line 26
    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 29
    .line 30
    .line 31
    :cond_1e
    :goto_1e
    if-eqz v2, :cond_28

    .line 32
    .line 33
    sget-boolean v3, L䈐/ܟ;->䀂:Z

    .line 34
    .line 35
    if-eqz v3, :cond_26

    .line 36
    .line 37
    move-object v3, v0

    .line 38
    goto :goto_2a

    .line 39
    :cond_26
    move-object v3, v1

    .line 40
    goto :goto_2a

    .line 41
    :cond_28
    iget-object v3, p0, L㔦/䀂;->ⵢ:Ljava/util/List;

    .line 42
    .line 43
    :goto_2a
    if-eqz v0, :cond_39

    .line 44
    .line 45
    if-ne v0, v3, :cond_39

    .line 46
    .line 47
    invoke-static {v0}, L㔦/㣕;->ҝ(Ljava/util/Collection;)Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-nez v4, :cond_39

    .line 52
    .line 53
    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    move-object v3, v0

    .line 58
    :cond_39
    new-instance v4, Ljava/util/concurrent/FutureTask;

    .line 59
    .line 60
    new-instance v5, L㔦/ү$ܟ;

    .line 61
    .line 62
    invoke-direct {v5, p2, v0}, L㔦/ү$ܟ;-><init>(Ljava/io/InputStream;Ljava/util/List;)V

    .line 63
    .line 64
    .line 65
    invoke-direct {v4, v5}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 66
    .line 67
    .line 68
    new-instance p2, Ljava/util/concurrent/FutureTask;

    .line 69
    .line 70
    new-instance v5, L㔦/ү$ᝠ;

    .line 71
    .line 72
    invoke-direct {v5, p3, v3}, L㔦/ү$ᝠ;-><init>(Ljava/io/InputStream;Ljava/util/List;)V

    .line 73
    .line 74
    .line 75
    invoke-direct {p2, v5}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 76
    .line 77
    .line 78
    sget-object p3, L䈐/ܟ;->ܟ:Ljava/util/concurrent/Executor;

    .line 79
    .line 80
    invoke-interface {p3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 81
    .line 82
    .line 83
    sget-object p3, L䈐/ܟ;->ܟ:Ljava/util/concurrent/Executor;

    .line 84
    .line 85
    invoke-interface {p3, p2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 86
    .line 87
    .line 88
    new-instance p3, L㔦/Ȿ;

    .line 89
    .line 90
    invoke-direct {p3}, L㔦/Ȿ;-><init>()V

    .line 91
    .line 92
    .line 93
    :try_start_5c
    iget-object v3, p0, L㔦/䀂;->ᝠ:Ljava/util/List;

    .line 94
    .line 95
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 96
    .line 97
    .line 98
    move-result-object v3

    .line 99
    :goto_62
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 100
    .line 101
    .line 102
    move-result v5

    .line 103
    if-eqz v5, :cond_78

    .line 104
    .line 105
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v5

    .line 109
    check-cast v5, L㔦/ㅌ;

    .line 110
    .line 111
    invoke-interface {v5, p1}, L㔦/ㅌ;->ㅌ(Ljava/io/OutputStream;)V

    .line 112
    .line 113
    .line 114
    goto :goto_62

    .line 115
    :catch_72
    move-exception p1

    .line 116
    goto :goto_99

    .line 117
    :catch_74
    move-exception p1

    .line 118
    goto :goto_99

    .line 119
    :catch_76
    move-exception p1

    .line 120
    goto :goto_99

    .line 121
    :cond_78
    sget-object v3, L㔦/䀂;->ढ:[B

    .line 122
    .line 123
    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write([B)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v4}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    check-cast p1, Ljava/lang/Integer;

    .line 134
    .line 135
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 136
    .line 137
    .line 138
    move-result p1

    .line 139
    invoke-virtual {p2}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    iput p1, p3, L㔦/Ȿ;->ⵢ:I

    .line 143
    .line 144
    iput-object v0, p3, L㔦/Ȿ;->ᝠ:Ljava/util/List;

    .line 145
    .line 146
    if-eqz v2, :cond_94

    .line 147
    .line 148
    goto :goto_96

    .line 149
    :cond_94
    iget-object v1, p0, L㔦/䀂;->ⵢ:Ljava/util/List;

    .line 150
    .line 151
    :goto_96
    iput-object v1, p3, L㔦/Ȿ;->ܟ:Ljava/util/List;
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_98} :catch_76
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_5c .. :try_end_98} :catch_74
    .catch Ljava/lang/InterruptedException; {:try_start_5c .. :try_end_98} :catch_72

    .line 152
    .line 153
    goto :goto_9c

    .line 154
    :goto_99
    invoke-static {p1}, L㔦/㣕;->ܟ(Ljava/lang/Throwable;)V

    .line 155
    .line 156
    .line 157
    :goto_9c
    invoke-virtual {p0}, L㔦/䀂;->ҝ()V

    .line 158
    .line 159
    .line 160
    invoke-virtual {p0, p3}, L㔦/䀂;->ᙝ(L㔦/Ȿ;)V

    .line 161
    .line 162
    .line 163
    return-void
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

.method public ढ(Ljava/util/List;)L䈐/ܟ$ⵢ;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "L\u4210/\u071f$\u2d62;"
        }
    .end annotation

    .line 1
    iput-object p1, p0, L㔦/䀂;->ܟ:Ljava/util/List;

    .line 2
    .line 3
    sget-object p1, L㔦/䀂;->ҝ:Ljava/util/List;

    .line 4
    .line 5
    iput-object p1, p0, L㔦/䀂;->ⵢ:Ljava/util/List;

    .line 6
    .line 7
    return-object p0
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

.method public final ᙝ(L㔦/Ȿ;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㔦/䀂;->䊑:L䈐/ܟ$䊑;

    .line 2
    .line 3
    if-eqz v0, :cond_14

    .line 4
    .line 5
    iget-object v1, p0, L㔦/䀂;->䀂:Ljava/util/concurrent/Executor;

    .line 6
    .line 7
    if-nez v1, :cond_c

    .line 8
    .line 9
    invoke-interface {v0, p1}, L䈐/ܟ$䊑;->ᝠ(L䈐/ܟ$䀂;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    new-instance v0, L㔦/ⵢ;

    .line 14
    .line 15
    invoke-direct {v0, p0, p1}, L㔦/ⵢ;-><init>(L㔦/䀂;L㔦/Ȿ;)V

    .line 16
    .line 17
    .line 18
    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 19
    .line 20
    .line 21
    :cond_14
    return-void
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

.method public ᝠ()V
    .registers 2

    .line 1
    invoke-virtual {p0}, L㔦/䀂;->ҝ()V

    .line 2
    .line 3
    .line 4
    new-instance v0, L㔦/Ȿ;

    .line 5
    .line 6
    invoke-direct {v0}, L㔦/Ȿ;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, v0}, L㔦/䀂;->ᙝ(L㔦/Ȿ;)V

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

.method public varargs 䊑([Ljava/lang/String;)L䈐/ܟ$ⵢ;
    .registers 4

    .line 1
    if-eqz p1, :cond_f

    .line 2
    .line 3
    array-length v0, p1

    .line 4
    if-lez v0, :cond_f

    .line 5
    .line 6
    iget-object v0, p0, L㔦/䀂;->ᝠ:Ljava/util/List;

    .line 7
    .line 8
    new-instance v1, L㔦/ܟ;

    .line 9
    .line 10
    invoke-direct {v1, p1}, L㔦/ܟ;-><init>([Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    :cond_f
    return-object p0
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
