.class public Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;
.super Ljava/lang/Object;
.source "ListenVolUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;,
        Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResult;
    }
.end annotation


# static fields
.field public static final COMMAND_EXIT:Ljava/lang/String;

.field public static final COMMAND_LINE_END:Ljava/lang/String;

.field public static final COMMAND_SH:Ljava/lang/String;

.field public static final COMMAND_SU:Ljava/lang/String;


# instance fields
.field public BotService:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "Pzg="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->COMMAND_SU:Ljava/lang/String;

    const-string v0, "PyU="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->COMMAND_SH:Ljava/lang/String;

    const-string v0, "KTU+HGs="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->COMMAND_EXIT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    return-void
.end method

.method public static execCommand(Ljava/lang/String;)Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;
    .locals 10

    .line 131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eqz p0, :cond_11

    const-string v3, ""

    .line 133
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_1c

    .line 144
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    sget-object v4, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->COMMAND_SU:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_d
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 145
    :try_start_1
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-virtual {v3}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_b
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz p0, :cond_1

    .line 148
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->write([B)V

    const-string p0, "\n"

    .line 149
    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    .line 154
    :cond_1
    sget-object p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->COMMAND_EXIT:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    .line 156
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    move-result v2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_9
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 160
    :try_start_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 161
    :try_start_4
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 162
    :try_start_5
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 164
    :goto_0
    :try_start_6
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 165
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 167
    :cond_2
    :goto_1
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_3

    .line 168
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    .line 178
    :cond_3
    :try_start_7
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    .line 181
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    .line 184
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    goto :goto_2

    :catch_0
    move-exception v4

    .line 187
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    if-eqz v3, :cond_b

    .line 191
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    goto/16 :goto_16

    :catchall_0
    move-exception p0

    goto/16 :goto_7

    :catch_1
    move-exception v7

    move v9, v2

    move-object v2, p0

    move-object p0, v7

    move-object v7, v6

    goto :goto_3

    :catch_2
    move-exception v7

    move v9, v2

    move-object v2, p0

    move-object p0, v7

    move-object v7, v6

    goto :goto_4

    :catchall_1
    move-exception p0

    move-object v6, v1

    goto/16 :goto_7

    :catch_3
    move-exception v6

    move-object v7, v1

    move v9, v2

    move-object v2, p0

    move-object p0, v6

    :goto_3
    move-object v6, v5

    goto :goto_5

    :catch_4
    move-exception v6

    move-object v7, v1

    move v9, v2

    move-object v2, p0

    move-object p0, v6

    :goto_4
    move-object v6, v5

    goto :goto_6

    :catch_5
    move-exception v5

    move-object v6, v1

    move-object v7, v6

    move v9, v2

    move-object v2, p0

    move-object p0, v5

    :goto_5
    move-object v5, v4

    move-object v4, v3

    move v3, v9

    goto/16 :goto_c

    :catch_6
    move-exception v5

    move-object v6, v1

    move-object v7, v6

    move v9, v2

    move-object v2, p0

    move-object p0, v5

    :goto_6
    move-object v5, v4

    move-object v4, v3

    move v3, v9

    goto/16 :goto_11

    :catch_7
    move-exception p0

    move-object v6, v1

    move-object v7, v6

    move-object v5, v4

    move-object v4, v3

    move v3, v2

    move-object v2, v7

    goto/16 :goto_c

    :catch_8
    move-exception p0

    move-object v6, v1

    move-object v7, v6

    move-object v5, v4

    move-object v4, v3

    move v3, v2

    move-object v2, v7

    goto/16 :goto_11

    :catchall_2
    move-exception p0

    move-object v5, v1

    move-object v6, v5

    :goto_7
    move-object v1, v4

    goto/16 :goto_18

    :catch_9
    move-exception p0

    move-object v2, v1

    move-object v6, v2

    move-object v7, v6

    move-object v5, v4

    goto :goto_8

    :catch_a
    move-exception p0

    move-object v2, v1

    move-object v6, v2

    move-object v7, v6

    move-object v5, v4

    goto :goto_9

    :catchall_3
    move-exception p0

    move-object v5, v1

    goto :goto_a

    :catch_b
    move-exception p0

    move-object v2, v1

    move-object v5, v2

    move-object v6, v5

    move-object v7, v6

    :goto_8
    move-object v4, v3

    goto :goto_b

    :catch_c
    move-exception p0

    move-object v2, v1

    move-object v5, v2

    move-object v6, v5

    move-object v7, v6

    :goto_9
    move-object v4, v3

    goto :goto_10

    :catchall_4
    move-exception p0

    move-object v3, v1

    move-object v5, v3

    :goto_a
    move-object v6, v5

    goto/16 :goto_18

    :catch_d
    move-exception p0

    move-object v2, v1

    move-object v4, v2

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    :goto_b
    const/4 v3, -0x1

    .line 174
    :goto_c
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v5, :cond_4

    .line 178
    :try_start_9
    invoke-virtual {v5}, Ljava/io/DataOutputStream;->close()V

    goto :goto_d

    :catch_e
    move-exception p0

    goto :goto_e

    :cond_4
    :goto_d
    if-eqz v6, :cond_5

    .line 181
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V

    :cond_5
    if-eqz v7, :cond_6

    .line 184
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_e

    goto :goto_f

    .line 187
    :goto_e
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_6
    :goto_f
    if-eqz v4, :cond_a

    goto :goto_15

    :catch_f
    move-exception p0

    move-object v2, v1

    move-object v4, v2

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    :goto_10
    const/4 v3, -0x1

    .line 172
    :goto_11
    :try_start_a
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    if-eqz v5, :cond_7

    .line 178
    :try_start_b
    invoke-virtual {v5}, Ljava/io/DataOutputStream;->close()V

    goto :goto_12

    :catch_10
    move-exception p0

    goto :goto_13

    :cond_7
    :goto_12
    if-eqz v6, :cond_8

    .line 181
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V

    :cond_8
    if-eqz v7, :cond_9

    .line 184
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_10

    goto :goto_14

    .line 187
    :goto_13
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_9
    :goto_14
    if-eqz v4, :cond_a

    .line 191
    :goto_15
    invoke-virtual {v4}, Ljava/lang/Process;->destroy()V

    :cond_a
    move-object p0, v2

    move v2, v3

    .line 194
    :cond_b
    :goto_16
    new-instance v3, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;

    if-nez p0, :cond_c

    goto :goto_17

    .line 195
    :cond_c
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_17
    invoke-direct {v3, v2, v0, v1}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;-><init>(ILjava/util/List;Ljava/lang/String;)V

    return-object v3

    :catchall_5
    move-exception p0

    move-object v3, v4

    move-object v1, v5

    move-object v5, v6

    move-object v6, v7

    :goto_18
    if-eqz v1, :cond_d

    .line 178
    :try_start_c
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    goto :goto_19

    :catch_11
    move-exception v0

    goto :goto_1a

    :cond_d
    :goto_19
    if-eqz v5, :cond_e

    .line 181
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    :cond_e
    if-eqz v6, :cond_f

    .line 184
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_11

    goto :goto_1b

    .line 187
    :goto_1a
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_f
    :goto_1b
    if-eqz v3, :cond_10

    .line 191
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 193
    :cond_10
    throw p0

    .line 134
    :cond_11
    :goto_1c
    new-instance p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;

    invoke-direct {p0, v2, v0, v1}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;-><init>(ILjava/util/List;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public ListenVolumeKeyDown(Ljava/lang/String;)Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;
    .locals 9

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eqz p1, :cond_c

    const-string v2, ""

    .line 30
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_c

    .line 46
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    sget-object v3, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->COMMAND_SU:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 47
    :try_start_1
    new-instance v3, Ljava/io/DataOutputStream;

    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 53
    :try_start_2
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v5, 0x1

    :cond_1
    :goto_0
    const/4 v6, 0x1

    .line 58
    :cond_2
    :goto_1
    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->ready()Z

    move-result v7

    if-ne v7, v5, :cond_4

    .line 60
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    const-string v8, "fH1nWUFEZF9XZEVTW1leVwIB"

    .line 64
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 65
    iget-object v6, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v6, :cond_1

    .line 67
    iget-object v6, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->IsScriptStarted:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const-string v7, "Hzk2GhUgPBoAJRE="

    if-nez v6, :cond_3

    .line 69
    :try_start_4
    new-instance v6, Landroid/os/Message;

    invoke-direct {v6}, Landroid/os/Message;-><init>()V

    .line 70
    iput v5, v6, Landroid/os/Message;->what:I

    .line 71
    iget-object v8, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService;->handler:Landroid/os/Handler;

    invoke-virtual {v8, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 72
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "F2YKOxUVJhwxLAcGCg0="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 74
    :cond_3
    new-instance v6, Landroid/os/Message;

    invoke-direct {v6}, Landroid/os/Message;-><init>()V

    const/4 v8, 0x2

    .line 75
    iput v8, v6, Landroid/os/Message;->what:I

    .line 76
    iget-object v8, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService;->handler:Landroid/os/Handler;

    invoke-virtual {v8, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 78
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "F2YKOxUbJDwNNhACDw=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_4
    const-wide/16 v7, 0x1f4

    .line 85
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    if-ne v6, v5, :cond_5

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/DataOutputStream;->write([B)V

    const-string v6, "\n"

    .line 89
    invoke-virtual {v3, v6}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    const-string v6, "Hih6PxMdIA0="

    .line 91
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "F2YK"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :cond_5
    const/4 v6, 0x0

    goto/16 :goto_1

    :catch_0
    move-exception p1

    goto :goto_3

    :catchall_0
    move-exception p1

    move-object v4, v0

    goto :goto_7

    :catch_1
    move-exception p1

    move-object v4, v0

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v4, v0

    goto :goto_8

    :catch_2
    move-exception p1

    move-object v3, v0

    goto :goto_2

    :catchall_2
    move-exception p1

    move-object v2, v0

    move-object v4, v2

    goto :goto_8

    :catch_3
    move-exception p1

    move-object v2, v0

    move-object v3, v2

    :goto_2
    move-object v4, v3

    .line 105
    :goto_3
    :try_start_5
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v3, :cond_6

    .line 109
    :try_start_6
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V

    goto :goto_4

    :catch_4
    move-exception p1

    goto :goto_5

    :cond_6
    :goto_4
    if-eqz v4, :cond_7

    .line 112
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_6

    .line 118
    :goto_5
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_7
    :goto_6
    if-eqz v2, :cond_8

    .line 122
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 125
    :cond_8
    new-instance p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;

    .line 126
    invoke-direct {p1, v1, v0, v0}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;-><init>(ILjava/util/List;Ljava/lang/String;)V

    return-object p1

    :catchall_3
    move-exception p1

    :goto_7
    move-object v0, v3

    :goto_8
    if-eqz v0, :cond_9

    .line 109
    :try_start_7
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    goto :goto_9

    :catch_5
    move-exception v0

    goto :goto_a

    :cond_9
    :goto_9
    if-eqz v4, :cond_a

    .line 112
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_b

    .line 118
    :goto_a
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_a
    :goto_b
    if-eqz v2, :cond_b

    .line 122
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 124
    :cond_b
    throw p1

    .line 31
    :cond_c
    :goto_c
    new-instance p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;

    invoke-direct {p1, v1, v0, v0}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;-><init>(ILjava/util/List;Ljava/lang/String;)V

    return-object p1
.end method
