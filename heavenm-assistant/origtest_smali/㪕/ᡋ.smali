.class public L㪕/ᡋ;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final Խ:I

.field public final ᡋ:L㪕/㭈;

.field public final ⰼ:Ljava/util/Locale;

.field public final ⱍ:L䊋/㫗;

.field public final Ⲩ:L㪕/䆛;

.field public final 㫗:Ljava/lang/Integer;

.field public final 㷘:Z

.field public final 䊌:L䊋/Ⲩ;


# direct methods
.method public constructor <init>(L㪕/䆛;L㪕/㭈;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, L㪕/ᡋ;->Ⲩ:L㪕/䆛;

    .line 3
    iput-object p2, p0, L㪕/ᡋ;->ᡋ:L㪕/㭈;

    const/4 p1, 0x0

    .line 4
    iput-object p1, p0, L㪕/ᡋ;->ⰼ:Ljava/util/Locale;

    const/4 p2, 0x0

    .line 5
    iput-boolean p2, p0, L㪕/ᡋ;->㷘:Z

    .line 6
    iput-object p1, p0, L㪕/ᡋ;->䊌:L䊋/Ⲩ;

    .line 7
    iput-object p1, p0, L㪕/ᡋ;->ⱍ:L䊋/㫗;

    .line 8
    iput-object p1, p0, L㪕/ᡋ;->㫗:Ljava/lang/Integer;

    const/16 p1, 0x7d0

    .line 9
    iput p1, p0, L㪕/ᡋ;->Խ:I

    return-void
.end method

.method public constructor <init>(L㪕/䆛;L㪕/㭈;Ljava/util/Locale;ZL䊋/Ⲩ;L䊋/㫗;Ljava/lang/Integer;I)V
    .registers 9

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, L㪕/ᡋ;->Ⲩ:L㪕/䆛;

    .line 12
    iput-object p2, p0, L㪕/ᡋ;->ᡋ:L㪕/㭈;

    .line 13
    iput-object p3, p0, L㪕/ᡋ;->ⰼ:Ljava/util/Locale;

    .line 14
    iput-boolean p4, p0, L㪕/ᡋ;->㷘:Z

    .line 15
    iput-object p5, p0, L㪕/ᡋ;->䊌:L䊋/Ⲩ;

    .line 16
    iput-object p6, p0, L㪕/ᡋ;->ⱍ:L䊋/㫗;

    .line 17
    iput-object p7, p0, L㪕/ᡋ;->㫗:Ljava/lang/Integer;

    .line 18
    iput p8, p0, L㪕/ᡋ;->Խ:I

    return-void
.end method


# virtual methods
.method public Խ(Ljava/lang/Appendable;L䊋/ܓ;)V
    .registers 5

    .line 1
    invoke-static {p2}, L䊋/ⱍ;->㫗(L䊋/ܓ;)J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {p2}, L䊋/ⱍ;->ⱍ(L䊋/ܓ;)L䊋/Ⲩ;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    invoke-virtual {p0, p1, v0, v1, p2}, L㪕/ᡋ;->㫗(Ljava/lang/Appendable;JL䊋/Ⲩ;)V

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

.method public ᔫ()L㪕/ᡋ;
    .registers 2

    .line 1
    sget-object v0, L䊋/㫗;->ⰼ:L䊋/㫗;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, L㪕/ᡋ;->ᠰ(L䊋/㫗;)L㪕/ᡋ;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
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

.method public ᜩ(Ljava/lang/Appendable;L䊋/䅗;)V
    .registers 5

    .line 1
    invoke-virtual {p0}, L㪕/ᡋ;->㭈()L㪕/䆛;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz p2, :cond_c

    .line 6
    .line 7
    iget-object v1, p0, L㪕/ᡋ;->ⰼ:Ljava/util/Locale;

    .line 8
    .line 9
    invoke-interface {v0, p1, p2, v1}, L㪕/䆛;->㫗(Ljava/lang/Appendable;L䊋/䅗;Ljava/util/Locale;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 14
    .line 15
    const-string p2, "The partial must not be null"

    .line 16
    .line 17
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    throw p1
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

.method public ᠰ(L䊋/㫗;)L㪕/ᡋ;
    .registers 12

    .line 1
    iget-object v0, p0, L㪕/ᡋ;->ⱍ:L䊋/㫗;

    .line 2
    .line 3
    if-ne v0, p1, :cond_5

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_5
    new-instance v1, L㪕/ᡋ;

    .line 7
    .line 8
    iget-object v2, p0, L㪕/ᡋ;->Ⲩ:L㪕/䆛;

    .line 9
    .line 10
    iget-object v3, p0, L㪕/ᡋ;->ᡋ:L㪕/㭈;

    .line 11
    .line 12
    iget-object v4, p0, L㪕/ᡋ;->ⰼ:Ljava/util/Locale;

    .line 13
    .line 14
    iget-object v6, p0, L㪕/ᡋ;->䊌:L䊋/Ⲩ;

    .line 15
    .line 16
    iget-object v8, p0, L㪕/ᡋ;->㫗:Ljava/lang/Integer;

    .line 17
    .line 18
    iget v9, p0, L㪕/ᡋ;->Խ:I

    .line 19
    .line 20
    const/4 v5, 0x0

    .line 21
    move-object v7, p1

    .line 22
    invoke-direct/range {v1 .. v9}, L㪕/ᡋ;-><init>(L㪕/䆛;L㪕/㭈;Ljava/util/Locale;ZL䊋/Ⲩ;L䊋/㫗;Ljava/lang/Integer;I)V

    .line 23
    .line 24
    .line 25
    return-object v1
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

.method public ᡋ()L㪕/㭈;
    .registers 2

    .line 1
    iget-object v0, p0, L㪕/ᡋ;->ᡋ:L㪕/㭈;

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

.method public ⰼ()L㪕/䆛;
    .registers 2

    .line 1
    iget-object v0, p0, L㪕/ᡋ;->Ⲩ:L㪕/䆛;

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

.method public ⱍ(L䊋/䅗;)Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-virtual {p0}, L㪕/ᡋ;->㭈()L㪕/䆛;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-interface {v1}, L㪕/䆛;->䊌()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 12
    .line 13
    .line 14
    :try_start_d
    invoke-virtual {p0, v0, p1}, L㪕/ᡋ;->ᜩ(Ljava/lang/Appendable;L䊋/䅗;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_10

    .line 15
    .line 16
    .line 17
    :catch_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    return-object p1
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

.method public Ⲩ()L㪕/㷘;
    .registers 2

    .line 1
    iget-object v0, p0, L㪕/ᡋ;->ᡋ:L㪕/㭈;

    .line 2
    .line 3
    invoke-static {v0}, L㪕/㿊;->Ⲩ(L㪕/㭈;)L㪕/㷘;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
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

.method public final 㫗(Ljava/lang/Appendable;JL䊋/Ⲩ;)V
    .registers 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v1, p2

    .line 4
    .line 5
    invoke-virtual {v0}, L㪕/ᡋ;->㭈()L㪕/䆛;

    .line 6
    .line 7
    .line 8
    move-result-object v3

    .line 9
    move-object/from16 v4, p4

    .line 10
    .line 11
    invoke-virtual {v0, v4}, L㪕/ᡋ;->㿊(L䊋/Ⲩ;)L䊋/Ⲩ;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    invoke-virtual {v4}, L䊋/Ⲩ;->㿊()L䊋/㫗;

    .line 16
    .line 17
    .line 18
    move-result-object v5

    .line 19
    invoke-virtual {v5, v1, v2}, L䊋/㫗;->わ(J)I

    .line 20
    .line 21
    .line 22
    move-result v6

    .line 23
    int-to-long v7, v6

    .line 24
    add-long v9, v1, v7

    .line 25
    .line 26
    xor-long v11, v1, v9

    .line 27
    .line 28
    const-wide/16 v13, 0x0

    .line 29
    .line 30
    cmp-long v11, v11, v13

    .line 31
    .line 32
    if-gez v11, :cond_2b

    .line 33
    .line 34
    xor-long/2addr v7, v1

    .line 35
    cmp-long v7, v7, v13

    .line 36
    .line 37
    if-ltz v7, :cond_2b

    .line 38
    .line 39
    sget-object v5, L䊋/㫗;->ⰼ:L䊋/㫗;

    .line 40
    .line 41
    const/4 v6, 0x0

    .line 42
    :goto_29
    move-object v7, v5

    .line 43
    goto :goto_2d

    .line 44
    :cond_2b
    move-wide v1, v9

    .line 45
    goto :goto_29

    .line 46
    :goto_2d
    invoke-virtual {v4}, L䊋/Ⲩ;->㨒()L䊋/Ⲩ;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    iget-object v8, v0, L㪕/ᡋ;->ⰼ:Ljava/util/Locale;

    .line 51
    .line 52
    move-wide v15, v1

    .line 53
    move-object v1, v3

    .line 54
    move-wide v3, v15

    .line 55
    move-object/from16 v2, p1

    .line 56
    .line 57
    invoke-interface/range {v1 .. v8}, L㪕/䆛;->Խ(Ljava/lang/Appendable;JL䊋/Ⲩ;IL䊋/㫗;Ljava/util/Locale;)V

    .line 58
    .line 59
    .line 60
    return-void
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
.end method

.method public final 㭈()L㪕/䆛;
    .registers 3

    .line 1
    iget-object v0, p0, L㪕/ᡋ;->Ⲩ:L㪕/䆛;

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 7
    .line 8
    const-string v1, "Printing not supported"

    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw v0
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

.method public 㷘(Ljava/lang/String;)J
    .registers 11

    .line 1
    invoke-virtual {p0}, L㪕/ᡋ;->䅮()L㪕/㭈;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, L㪕/ᡋ;->䊌:L䊋/Ⲩ;

    .line 6
    .line 7
    invoke-virtual {p0, v1}, L㪕/ᡋ;->㿊(L䊋/Ⲩ;)L䊋/Ⲩ;

    .line 8
    .line 9
    .line 10
    move-result-object v5

    .line 11
    new-instance v2, L㪕/䊌;

    .line 12
    .line 13
    iget-object v6, p0, L㪕/ᡋ;->ⰼ:Ljava/util/Locale;

    .line 14
    .line 15
    iget-object v7, p0, L㪕/ᡋ;->㫗:Ljava/lang/Integer;

    .line 16
    .line 17
    iget v8, p0, L㪕/ᡋ;->Խ:I

    .line 18
    .line 19
    const-wide/16 v3, 0x0

    .line 20
    .line 21
    invoke-direct/range {v2 .. v8}, L㪕/䊌;-><init>(JL䊋/Ⲩ;Ljava/util/Locale;Ljava/lang/Integer;I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v2, v0, p1}, L㪕/䊌;->㿊(L㪕/㭈;Ljava/lang/CharSequence;)J

    .line 25
    .line 26
    .line 27
    move-result-wide v0

    .line 28
    return-wide v0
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

.method public final 㿊(L䊋/Ⲩ;)L䊋/Ⲩ;
    .registers 3

    .line 1
    invoke-static {p1}, L䊋/ⱍ;->ⰼ(L䊋/Ⲩ;)L䊋/Ⲩ;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object v0, p0, L㪕/ᡋ;->䊌:L䊋/Ⲩ;

    .line 6
    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    move-object p1, v0

    .line 10
    :cond_9
    iget-object v0, p0, L㪕/ᡋ;->ⱍ:L䊋/㫗;

    .line 11
    .line 12
    if-eqz v0, :cond_11

    .line 13
    .line 14
    invoke-virtual {p1, v0}, L䊋/Ⲩ;->ᯤ(L䊋/㫗;)L䊋/Ⲩ;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    :cond_11
    return-object p1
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

.method public final 䅮()L㪕/㭈;
    .registers 3

    .line 1
    iget-object v0, p0, L㪕/ᡋ;->ᡋ:L㪕/㭈;

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 7
    .line 8
    const-string v1, "Parsing not supported"

    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw v0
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

.method public 䆛(L䊋/Ⲩ;)L㪕/ᡋ;
    .registers 12

    .line 1
    iget-object v0, p0, L㪕/ᡋ;->䊌:L䊋/Ⲩ;

    .line 2
    .line 3
    if-ne v0, p1, :cond_5

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_5
    new-instance v1, L㪕/ᡋ;

    .line 7
    .line 8
    iget-object v2, p0, L㪕/ᡋ;->Ⲩ:L㪕/䆛;

    .line 9
    .line 10
    iget-object v3, p0, L㪕/ᡋ;->ᡋ:L㪕/㭈;

    .line 11
    .line 12
    iget-object v4, p0, L㪕/ᡋ;->ⰼ:Ljava/util/Locale;

    .line 13
    .line 14
    iget-boolean v5, p0, L㪕/ᡋ;->㷘:Z

    .line 15
    .line 16
    iget-object v7, p0, L㪕/ᡋ;->ⱍ:L䊋/㫗;

    .line 17
    .line 18
    iget-object v8, p0, L㪕/ᡋ;->㫗:Ljava/lang/Integer;

    .line 19
    .line 20
    iget v9, p0, L㪕/ᡋ;->Խ:I

    .line 21
    .line 22
    move-object v6, p1

    .line 23
    invoke-direct/range {v1 .. v9}, L㪕/ᡋ;-><init>(L㪕/䆛;L㪕/㭈;Ljava/util/Locale;ZL䊋/Ⲩ;L䊋/㫗;Ljava/lang/Integer;I)V

    .line 24
    .line 25
    .line 26
    return-object v1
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

.method public 䊌(L䊋/ܓ;)Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-virtual {p0}, L㪕/ᡋ;->㭈()L㪕/䆛;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-interface {v1}, L㪕/䆛;->䊌()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 12
    .line 13
    .line 14
    :try_start_d
    invoke-virtual {p0, v0, p1}, L㪕/ᡋ;->Խ(Ljava/lang/Appendable;L䊋/ܓ;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_10

    .line 15
    .line 16
    .line 17
    :catch_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    return-object p1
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
