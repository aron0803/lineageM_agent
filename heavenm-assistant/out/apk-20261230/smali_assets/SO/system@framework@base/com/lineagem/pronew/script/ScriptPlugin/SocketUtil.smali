.class public Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;
.super Ljava/lang/Object;
.source "SocketUtil.java"


# static fields
.field public static final BUFFER_SIZE:I = 0x2000


# instance fields
.field private ConnectPort:I

.field public Sbuffer:[C

.field public TeamSocket:Ljava/net/Socket;

.field public TeamSocketbr:Ljava/io/BufferedReader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [C

    .line 28
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Sbuffer:[C

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    .line 31
    iput-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;

    return-void
.end method


# virtual methods
.method public AddStrToByteArray([BLjava/lang/String;)[B
    .locals 3

    .line 1325
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 1326
    array-length v1, p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr v1, p2

    new-array p2, v1, [B

    .line 1327
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, p2, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1328
    array-length p1, p1

    array-length v1, v0

    invoke-static {v0, v2, p2, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2
.end method

.method public BackupSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    const-string v2, "Hig0HjMRJx0JMEBWXlw="

    const/16 v3, 0x2000

    new-array v3, v3, [C

    const/16 v4, 0xfa0

    new-array v5, v4, [B

    const/4 v6, 0x0

    .line 1049
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    .line 1056
    :try_start_0
    invoke-static/range {p1 .. p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v9

    .line 1059
    new-instance v10, Ljava/net/Socket;

    invoke-direct {v10}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    const/16 v11, 0x2710

    .line 1060
    :try_start_1
    invoke-virtual {v10, v11}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 1061
    new-instance v12, Ljava/net/InetSocketAddress;

    move/from16 v13, p2

    invoke-direct {v12, v9, v13}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v10, v12, v11}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 1064
    array-length v9, v0

    if-le v9, v4, :cond_0

    const/4 v9, 0x0

    .line 1065
    :goto_0
    array-length v11, v0

    if-ge v9, v11, :cond_1

    .line 1066
    array-length v11, v0

    sub-int/2addr v11, v9

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 1067
    invoke-static {v0, v9, v5, v6, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1068
    invoke-virtual {v10}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12

    invoke-virtual {v12, v5, v6, v11}, Ljava/io/OutputStream;->write([BII)V

    .line 1069
    invoke-virtual {v10}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/OutputStream;->flush()V

    const-wide/16 v11, 0xc8

    .line 1070
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit16 v9, v9, 0xfa0

    goto :goto_0

    .line 1074
    :cond_0
    array-length v4, v0

    invoke-static {v0, v6, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1075
    invoke-virtual {v10}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    array-length v0, v0

    invoke-virtual {v4, v5, v6, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 1076
    invoke-virtual {v10}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 1089
    :cond_1
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {v10}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    .line 1094
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v11
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 1099
    :cond_2
    :try_start_3
    invoke-virtual {v10}, Ljava/net/Socket;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_b

    .line 1102
    invoke-virtual {v4}, Ljava/io/BufferedReader;->ready()Z

    move-result v9

    const-wide/16 v13, 0x1

    if-eqz v9, :cond_9

    .line 1107
    :cond_3
    invoke-virtual {v4, v3}, Ljava/io/BufferedReader;->read([C)I

    move-result v9

    const/4 v11, -0x1

    if-eq v9, v11, :cond_8

    const/4 v11, 0x1

    const/16 v12, 0x8

    if-nez v5, :cond_5

    .line 1109
    new-instance v15, Ljava/lang/String;

    invoke-direct {v15, v3}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v15, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 1110
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_7

    .line 1111
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v12, :cond_4

    .line 1112
    invoke-virtual {v5, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->CLng(Ljava/lang/String;)I

    move-result v0

    .line 1113
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v12, :cond_4

    .line 1114
    invoke-virtual {v5, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1117
    :cond_4
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    goto :goto_1

    .line 1122
    :cond_5
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v3}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v8, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1124
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-nez v8, :cond_7

    .line 1125
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v12, :cond_6

    .line 1126
    invoke-virtual {v5, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->CLng(Ljava/lang/String;)I

    move-result v0

    .line 1127
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v12, :cond_6

    .line 1128
    invoke-virtual {v5, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1131
    :cond_6
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    :cond_7
    :goto_1
    if-eqz v5, :cond_3

    .line 1139
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    .line 1140
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v8, v0, :cond_3

    .line 1148
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v11

    if-eqz v5, :cond_2

    .line 1158
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v8, v0, :cond_2

    goto :goto_2

    :cond_9
    if-eqz v5, :cond_a

    .line 1168
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v8, v0, :cond_a

    goto :goto_2

    .line 1174
    :cond_a
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    .line 1175
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v8

    sub-long/2addr v8, v11

    const-wide/16 v13, 0x8

    cmp-long v15, v8, v13

    if-lez v15, :cond_2

    .line 1191
    :cond_b
    :goto_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 1192
    invoke-virtual {v10}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    const/4 v8, 0x0

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v8, v10

    goto :goto_5

    :catch_1
    move-exception v0

    move-object v8, v10

    goto :goto_6

    :catch_2
    move-exception v0

    move-object v8, v10

    goto :goto_3

    :catch_3
    move-exception v0

    move-object v8, v10

    goto :goto_4

    :catch_4
    move-exception v0

    move-object v8, v10

    const/4 v4, 0x0

    :goto_3
    const/4 v5, 0x0

    goto :goto_5

    :catch_5
    move-exception v0

    move-object v8, v10

    const/4 v4, 0x0

    :goto_4
    const/4 v5, 0x0

    goto :goto_6

    :catch_6
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 1202
    :goto_5
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "F2YKLRkXMRgRLRoNVg=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :catch_7
    move-exception v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 1197
    :goto_6
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "F2YKIS4xLAsANAEKBAdT"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7
    if-eqz v8, :cond_c

    .line 1212
    :try_start_4
    invoke-virtual {v8}, Ljava/net/Socket;->close()V

    goto :goto_8

    :catch_8
    move-exception v0

    goto :goto_9

    :cond_c
    :goto_8
    if-eqz v4, :cond_d

    .line 1222
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_8

    goto :goto_a

    .line 1227
    :goto_9
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "OCgvHA=="

    .line 1228
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YKOw4XPw0RouPUgv/ljrKT1YbWcA=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    :goto_a
    return-object v5
.end method

.method public BackupSendAndRecv_old(Ljava/lang/String;I[B)Ljava/lang/String;
    .locals 12

    const-string v0, "OCgvHA=="

    const/16 v1, 0x2000

    new-array v1, v1, [C

    const/16 v2, 0xfa0

    new-array v3, v2, [B

    const/4 v4, 0x0

    .line 918
    :try_start_0
    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    .line 921
    new-instance v5, Ljava/net/Socket;

    invoke-direct {v5}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    const/16 v6, 0x2710

    .line 922
    :try_start_1
    invoke-virtual {v5, v6}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 923
    new-instance v7, Ljava/net/InetSocketAddress;

    invoke-direct {v7, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v5, v7, v6}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 926
    array-length p1, p3

    const/4 p2, 0x0

    if-le p1, v2, :cond_0

    const/4 p1, 0x0

    .line 927
    :goto_0
    array-length v6, p3

    if-ge p1, v6, :cond_1

    .line 928
    array-length v6, p3

    sub-int/2addr v6, p1

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 929
    invoke-static {p3, p1, v3, p2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 930
    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    invoke-virtual {v7, v3, p2, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 931
    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    const-wide/16 v6, 0xc8

    .line 932
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit16 p1, p1, 0xfa0

    goto :goto_0

    .line 936
    :cond_0
    array-length p1, p3

    invoke-static {p3, p2, v3, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 937
    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    array-length p3, p3

    invoke-virtual {p1, v3, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 938
    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 951
    :cond_1
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p3, Ljava/io/InputStreamReader;

    invoke-virtual {v5}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {p3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 956
    :try_start_2
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object p3, v4

    .line 959
    :cond_2
    :try_start_3
    invoke-virtual {v5}, Ljava/net/Socket;->isConnected()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 962
    invoke-virtual {p1}, Ljava/io/BufferedReader;->ready()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 967
    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/BufferedReader;->read([C)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_4

    if-nez p3, :cond_3

    .line 969
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v3, p2, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    .line 971
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v6, p2, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    .line 975
    :cond_4
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v2

    if-eqz p3, :cond_2

    goto :goto_2

    :cond_5
    const-wide/16 v6, 0x1

    .line 990
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 991
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v6

    sub-long/2addr v6, v2

    const-wide/16 v8, 0x8

    cmp-long v10, v6, v8

    if-lez v10, :cond_2

    .line 1002
    :cond_6
    :goto_2
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 1003
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_5

    :catch_0
    move-exception p2

    goto :goto_3

    :catch_1
    move-exception p2

    move-object p3, v4

    :goto_3
    move-object v4, v5

    move-object v11, p2

    move-object p2, p1

    move-object p1, v11

    goto :goto_4

    :catch_2
    move-exception p1

    move-object p2, v4

    move-object p3, p2

    move-object v4, v5

    goto :goto_4

    :catch_3
    move-exception p1

    move-object p2, v4

    move-object p3, p2

    .line 1007
    :goto_4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1008
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HyI0AwQAvejGo8L5Vg=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p1, p2

    :goto_5
    if-eqz v4, :cond_7

    .line 1014
    :try_start_4
    invoke-virtual {v4}, Ljava/net/Socket;->close()V

    goto :goto_6

    :catch_4
    move-exception p1

    goto :goto_7

    :cond_7
    :goto_6
    if-eqz p1, :cond_8

    .line 1024
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_8

    .line 1029
    :goto_7
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1030
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "F2YKOw4XPw0RouPUgv/ljrKT1YbWcA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_8
    return-object p3
.end method

.method public ByteArrToStr([B)Ljava/lang/String;
    .locals 2

    .line 1294
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "GRkRRVk="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1297
    :catch_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    return-object v0
.end method

.method public CLng(Ljava/lang/String;)I
    .locals 0

    .line 894
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public FullMakeCode(Ljava/lang/String;[I)[B
    .locals 3

    .line 1304
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 v0, 0x0

    .line 1309
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 1311
    aget-byte v1, p1, v0

    rem-int/lit8 v2, v0, 0x5

    aget v2, p2, v2

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const-string p2, "YWAyBgVZeQ=="

    .line 1318
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->AddStrToByteArray([BLjava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method public GetPort()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->ConnectPort:I

    return v0
.end method

.method public MakeCode(Ljava/lang/String;[I)Ljava/lang/String;
    .locals 3

    .line 1259
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 1263
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 1264
    aget-byte v1, p1, v0

    rem-int/lit8 v2, v0, 0x5

    aget v2, p2, v2

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1269
    :cond_0
    :try_start_0
    new-instance p2, Ljava/lang/String;

    const-string v0, "GRkRRVk="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 1271
    :catch_0
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([B)V

    :goto_1
    return-object p2
.end method

.method public MakeCodeinArr(Ljava/lang/String;[I)[B
    .locals 3

    .line 1278
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 1280
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 1281
    aget-byte v1, p1, v0

    rem-int/lit8 v2, v0, 0x5

    aget v2, p2, v2

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public NoMakeCode(Ljava/lang/String;)[B
    .locals 5

    .line 1237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "aX1vDA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Pzkl"

    .line 1238
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YK"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1239
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const-string v0, "YWAyBgVZeQ=="

    .line 1241
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->AddStrToByteArray([BLjava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method public NoMakeCode_old(Ljava/lang/String;)[B
    .locals 1

    .line 1249
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const-string v0, "YWAyBgVZeQ=="

    .line 1251
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->AddStrToByteArray([BLjava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method public Right(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 753
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 755
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public SendAndRecv(ILjava/lang/String;)Ljava/lang/String;
    .locals 11

    const-string v0, "OCgvHA=="

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "fX9gRlFaZEZU"

    .line 57
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 60
    new-instance v4, Ljava/net/Socket;

    invoke-direct {v4}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    const/16 v5, 0x1388

    .line 61
    :try_start_1
    invoke-virtual {v4, v5}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 62
    new-instance v6, Ljava/net/InetSocketAddress;

    invoke-direct {v6, v3, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v4, v6, v5}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 64
    new-instance p1, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-virtual {v4}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p1, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 65
    :try_start_2
    invoke-virtual {p1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->flush()V

    .line 71
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v4}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 76
    :try_start_3
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v5

    .line 79
    :cond_0
    invoke-virtual {v4}, Ljava/net/Socket;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 82
    invoke-virtual {p2}, Ljava/io/BufferedReader;->ready()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 85
    :goto_0
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Sbuffer:[C

    invoke-virtual {p2, v3}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    const/4 v5, -0x1

    if-eq v3, v5, :cond_2

    .line 86
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_1

    .line 88
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Sbuffer:[C

    invoke-virtual {v1, v5, v6, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 91
    :cond_1
    iget-object v5, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Sbuffer:[C

    invoke-virtual {v1, v5, v6, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 95
    :cond_2
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v5

    .line 97
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 98
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    const-wide/16 v7, 0xa

    .line 105
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    .line 108
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v7
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    sub-long/2addr v7, v5

    const-wide/16 v9, 0x7

    cmp-long v3, v7, v9

    if-lez v3, :cond_0

    :cond_4
    move-object v1, v2

    .line 116
    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V

    .line 117
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V

    .line 118
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move-object p1, v2

    move-object p2, p1

    goto :goto_5

    :catch_0
    move-exception v2

    move-object v3, v1

    move-object v1, v2

    goto :goto_3

    :catch_1
    move-exception v1

    move-object v3, v2

    goto :goto_3

    :catch_2
    move-exception v1

    move-object p2, v2

    goto :goto_2

    :catch_3
    move-exception v1

    move-object p1, v2

    move-object p2, p1

    :goto_2
    move-object v3, p2

    :goto_3
    move-object v2, v4

    goto :goto_4

    :catch_4
    move-exception v1

    move-object p1, v2

    move-object p2, p1

    move-object v3, p2

    .line 124
    :goto_4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 125
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "HyI0AwQAvejGo8L5Vg=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v3

    :goto_5
    if-eqz v2, :cond_5

    .line 131
    :try_start_5
    invoke-virtual {v2}, Ljava/net/Socket;->close()V

    goto :goto_6

    :catch_5
    move-exception p1

    goto :goto_7

    :cond_5
    :goto_6
    if-eqz p1, :cond_6

    .line 136
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V

    :cond_6
    if-eqz p2, :cond_7

    .line 141
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_8

    .line 146
    :goto_7
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 147
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKOw4XPw0RouPUgv/ljrKT1YbWcA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_8
    return-object v1
.end method

.method public SendAndRecvinByte(I[B)Ljava/lang/String;
    .locals 12

    const-string v0, "OCgvHA=="

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "fX9gRlFaZEZU"

    .line 169
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 172
    new-instance v4, Ljava/net/Socket;

    invoke-direct {v4}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    const/16 v5, 0x1388

    .line 173
    :try_start_1
    invoke-virtual {v4, v5}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 174
    new-instance v6, Ljava/net/InetSocketAddress;

    invoke-direct {v6, v3, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v4, v6, v5}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 176
    invoke-virtual {v4}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 177
    invoke-virtual {v4}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 181
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/InputStreamReader;

    invoke-virtual {v4}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {p2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 186
    :try_start_2
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v5

    .line 190
    :cond_0
    invoke-virtual {v4}, Ljava/net/Socket;->isConnected()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 193
    invoke-virtual {p1}, Ljava/io/BufferedReader;->ready()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 196
    :goto_0
    iget-object p2, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Sbuffer:[C

    invoke-virtual {p1, p2}, Ljava/io/BufferedReader;->read([C)I

    move-result p2

    const/4 v3, -0x1

    if-eq p2, v3, :cond_2

    .line 197
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_1

    .line 199
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Sbuffer:[C

    invoke-virtual {v1, v3, v5, p2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 202
    :cond_1
    iget-object v3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Sbuffer:[C

    invoke-virtual {v1, v3, v5, p2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 206
    :cond_2
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v5

    .line 208
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-lez p2, :cond_0

    .line 209
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_3
    const-wide/16 v7, 0xa

    .line 216
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    .line 219
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    sub-long/2addr v7, v5

    const-wide/16 v9, 0x8

    cmp-long p2, v7, v9

    if-lez p2, :cond_0

    :cond_4
    move-object p2, v2

    .line 228
    :goto_1
    :try_start_3
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 229
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object p1, v2

    goto :goto_4

    :catch_0
    move-exception v1

    move-object v2, v4

    move-object v11, v1

    move-object v1, p2

    move-object p2, v11

    goto :goto_3

    :catch_1
    move-exception p2

    move-object v1, v2

    goto :goto_2

    :catch_2
    move-exception p2

    move-object p1, v2

    move-object v1, p1

    :goto_2
    move-object v2, v4

    goto :goto_3

    :catch_3
    move-exception p2

    move-object p1, v2

    move-object v1, p1

    .line 235
    :goto_3
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 236
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HyI0AwQAvejGo8L5Vg=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p2, v1

    :goto_4
    if-eqz v2, :cond_5

    .line 242
    :try_start_4
    invoke-virtual {v2}, Ljava/net/Socket;->close()V

    goto :goto_5

    :catch_4
    move-exception p1

    goto :goto_6

    :cond_5
    :goto_5
    if-eqz p1, :cond_6

    .line 252
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_7

    .line 257
    :goto_6
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 258
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKOw4XPw0RouPUgv/ljrKT1YbWcA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_7
    return-object p2
.end method

.method public SendOnly(ILjava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "OCgvHA=="

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "fX9gRlFaZEZU"

    .line 277
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    .line 280
    new-instance v3, Ljava/net/Socket;

    invoke-direct {v3}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    const/16 v4, 0x2710

    .line 281
    :try_start_1
    invoke-virtual {v3, v4}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 282
    new-instance v5, Ljava/net/InetSocketAddress;

    invoke-direct {v5, v2, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v3, v5, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 284
    new-instance p1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 285
    :try_start_2
    invoke-virtual {p1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 287
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->flush()V

    .line 292
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p2, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 297
    :try_start_3
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    .line 303
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V

    .line 304
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V

    .line 305
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object v3, v1

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    move-object p2, v1

    goto :goto_0

    :catch_2
    move-exception v2

    move-object p1, v1

    move-object p2, p1

    goto :goto_0

    :catch_3
    move-exception v2

    move-object p1, v1

    move-object p2, p1

    move-object v3, p2

    .line 309
    :goto_0
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 310
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "HyI0AwQAvejGo8L5Vg=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    if-eqz v3, :cond_0

    .line 316
    :try_start_4
    invoke-virtual {v3}, Ljava/net/Socket;->close()V

    goto :goto_2

    :catch_4
    move-exception p1

    goto :goto_3

    :cond_0
    :goto_2
    if-eqz p1, :cond_1

    .line 321
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V

    :cond_1
    if-eqz p2, :cond_2

    .line 326
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    .line 331
    :goto_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 332
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKOw4XPw0RouPUgv/ljrKT1YbWcA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_4
    return-object v1
.end method

.method public SetPort(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->ConnectPort:I

    return-void
.end method

.method public TeamSendAndRecv(Ljava/lang/String;I[B)Ljava/lang/String;
    .locals 17

    move-object/from16 v1, p0

    const-string v2, "OCgvHA=="

    const-string v3, "F2YKOw4XPw0RrfXAjN70WhJeR10g"

    const-string v4, "HyI0AwQAvejGo8L5"

    const/16 v0, 0x2000

    new-array v5, v0, [C

    const/4 v6, 0x0

    .line 470
    :try_start_0
    invoke-static/range {p1 .. p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 473
    iget-object v7, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    const/16 v8, 0x3a98

    if-nez v7, :cond_0

    .line 474
    new-instance v7, Ljava/net/Socket;

    invoke-direct {v7}, Ljava/net/Socket;-><init>()V

    .line 475
    iput-object v7, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    .line 476
    invoke-virtual {v7, v8}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 477
    new-instance v9, Ljava/net/InetSocketAddress;

    move/from16 v10, p2

    invoke-direct {v9, v0, v10}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v7, v9, v8}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    goto :goto_0

    .line 479
    :cond_0
    iget-object v0, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    .line 480
    invoke-virtual {v0, v8}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 484
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 485
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    iput-object v6, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    :goto_0
    const/4 v0, 0x0

    .line 492
    :try_start_1
    iget-object v7, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    if-eqz v7, :cond_7

    .line 494
    iget-object v7, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    .line 496
    invoke-virtual {v7}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    move-object/from16 v9, p3

    invoke-virtual {v8, v9}, Ljava/io/OutputStream;->write([B)V

    .line 497
    invoke-virtual {v7}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V

    .line 506
    iget-object v8, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;

    if-nez v8, :cond_1

    .line 507
    new-instance v8, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-virtual {v7}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 508
    iput-object v8, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;

    goto :goto_1

    .line 510
    :cond_1
    iget-object v8, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;

    .line 516
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v9
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    move-object v11, v6

    .line 519
    :cond_2
    :try_start_2
    invoke-virtual {v7}, Ljava/net/Socket;->isConnected()Z

    move-result v12

    if-eqz v12, :cond_8

    .line 522
    invoke-virtual {v8}, Ljava/io/BufferedReader;->ready()Z

    move-result v12

    if-eqz v12, :cond_6

    .line 526
    :cond_3
    :goto_2
    invoke-virtual {v8, v5}, Ljava/io/BufferedReader;->read([C)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_5

    if-nez v11, :cond_4

    .line 528
    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v5}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v10, v0, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    :goto_3
    move-object v11, v9

    goto :goto_4

    .line 530
    :cond_4
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v12, Ljava/lang/String;

    invoke-direct {v12, v5}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v12, v0, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    :goto_4
    const/16 v9, 0x1f4

    .line 532
    invoke-virtual {v7, v9}, Ljava/net/Socket;->setSoTimeout(I)V

    if-eqz v11, :cond_3

    const/4 v9, 0x7

    .line 534
    invoke-virtual {v1, v11, v9}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Right(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "YWAyBgVZeQ=="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    const/16 v9, 0x64

    .line 535
    invoke-virtual {v7, v9}, Ljava/net/Socket;->setSoTimeout(I)V

    goto :goto_2

    .line 540
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v9

    if-eqz v11, :cond_2

    goto :goto_6

    :cond_6
    const-wide/16 v12, 0x1

    .line 555
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V

    .line 556
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v12

    sub-long/2addr v12, v9

    const-wide/16 v14, 0xe

    cmp-long v16, v12, v14

    if-lez v16, :cond_2

    .line 557
    iget-object v5, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    invoke-virtual {v5}, Ljava/net/Socket;->close()V

    .line 558
    iput-object v6, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    goto :goto_5

    :catch_2
    nop

    goto :goto_6

    :catch_3
    :cond_7
    move-object v11, v6

    goto :goto_6

    :catch_4
    move-exception v0

    move-object v11, v6

    .line 578
    :goto_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 579
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "F2YKOw4XPw1UMJzjyI7Z/Q8="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    iput-object v6, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    const/4 v0, 0x1

    :cond_8
    :goto_6
    if-eqz v0, :cond_9

    .line 596
    :try_start_3
    iget-object v0, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;

    if-eqz v0, :cond_9

    .line 598
    iget-object v0, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 599
    iput-object v6, v1, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_7

    :catch_5
    move-exception v0

    .line 605
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 606
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YKOw4XPw0RouPUgv/ljrKT1YbWcA=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_7
    return-object v11
.end method

.method public TeamSendAndRecv2(Ljava/lang/String;I[B)Ljava/lang/String;
    .locals 8

    const/16 p1, 0x2000

    new-array p1, p1, [C

    const/4 p2, 0x0

    .line 632
    :try_start_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    if-eqz v0, :cond_5

    .line 635
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    const/16 v1, 0x2710

    .line 636
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 640
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/io/OutputStream;->write([B)V

    .line 641
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V

    .line 650
    iget-object p3, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocketbr:Ljava/io/BufferedReader;

    .line 655
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v1

    .line 658
    :cond_0
    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 661
    invoke-virtual {p3}, Ljava/io/BufferedReader;->ready()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 665
    :cond_1
    :goto_0
    invoke-virtual {p3, p1}, Ljava/io/BufferedReader;->read([C)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x0

    if-nez p2, :cond_2

    .line 667
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 669
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v4, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    const/16 v1, 0x1f4

    .line 671
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    if-eqz p2, :cond_1

    const/4 v1, 0x7

    .line 673
    invoke-virtual {p0, p2, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Right(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "YWAyBgVZeQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x64

    .line 674
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    goto :goto_0

    .line 679
    :cond_3
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v1

    if-eqz p2, :cond_0

    goto :goto_2

    :cond_4
    const-wide/16 v3, 0x1

    .line 694
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 695
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v3
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v3, v1

    const-wide/16 v5, 0x3c

    cmp-long v7, v3, v5

    if-lez v7, :cond_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 714
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p3, "OCgvHA=="

    .line 715
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HyI0AwQAvejGo8L5Vg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :catch_1
    :cond_5
    :goto_2
    return-object p2
.end method

.method public TeamSendAndRecv3(Ljava/lang/String;I[B)Ljava/lang/String;
    .locals 9

    const/16 p1, 0x2000

    new-array p1, p1, [C

    const/4 p2, 0x0

    .line 788
    :try_start_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    if-eqz v0, :cond_4

    const-string v0, "GCg2BTIbNwMAMEY="

    .line 789
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKPAQVOTsKJx4GH1pURw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    iget-object v0, p0, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->TeamSocket:Ljava/net/Socket;

    const/16 v1, 0x2710

    .line 792
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 794
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    array-length v2, p3

    const/4 v3, 0x0

    invoke-virtual {v1, p3, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 795
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V

    .line 806
    new-instance p3, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p3, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 811
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v1

    .line 814
    :cond_0
    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 817
    invoke-virtual {p3}, Ljava/io/BufferedReader;->ready()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 821
    :goto_0
    invoke-virtual {p3, p1}, Ljava/io/BufferedReader;->read([C)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    if-nez p2, :cond_1

    .line 823
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 825
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v4, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    const/16 v1, 0x1f4

    .line 827
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    goto :goto_0

    .line 830
    :cond_2
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v1

    if-eqz p2, :cond_0

    goto :goto_2

    :cond_3
    const-wide/16 v4, 0x1

    .line 845
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 846
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ScriptPlugin/SocketUtil;->Time()J

    move-result-wide v4
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v4, v1

    const-wide/16 v6, 0x8

    cmp-long v8, v4, v6

    if-lez v8, :cond_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 864
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p3, "OCgvHA=="

    .line 865
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HyI0AwQAvejGo8L5Vg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :catch_1
    const-string p1, "HyI0AwQAvejGo8L5"

    .line 861
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "F2YKOw4XPw0RZAEKBgwKR11FRhA="

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-object p2
.end method

.method public Time()J
    .locals 4

    .line 1336
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method
