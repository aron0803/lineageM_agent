.class public Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;
.super Ljava/lang/Object;
.source "ShellUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    }
.end annotation


# static fields
.field public static final COMMAND_EXIT:Ljava/lang/String;

.field public static final COMMAND_LINE_END:Ljava/lang/String;

.field public static final COMMAND_SH:Ljava/lang/String;

.field public static final COMMAND_SU:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "Pzg="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->COMMAND_SU:Ljava/lang/String;

    const-string v0, "PyU="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->COMMAND_SH:Ljava/lang/String;

    const-string v0, "KTU+HGs="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->COMMAND_EXIT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkRootPermission()Z
    .locals 3

    const-string v0, "KS4/B0EGOwcR"

    .line 54
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->execCommand(Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    move-result-object v0

    iget v0, v0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;->result:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static execCommand(Ljava/lang/String;Z)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    .line 66
    invoke-static {v1, p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->execCommand([Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand(Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 103
    invoke-static {v0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->execCommand([Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand(Ljava/util/List;Z)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 78
    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    :goto_0
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->execCommand([Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand(Ljava/util/List;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZZ)",
            "Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 116
    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    :goto_0
    invoke-static {p0, p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->execCommand([Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand([Ljava/lang/String;Z)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    .locals 1

    const/4 v0, 0x1

    .line 90
    invoke-static {p0, p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->execCommand([Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand([Ljava/lang/String;ZZ)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    .locals 3

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    .line 132
    array-length v2, p0

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_1

    .line 139
    :try_start_0
    invoke-static {p0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p0

    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p0

    goto :goto_0

    .line 141
    :cond_1
    invoke-static {p0}, Lcom/topjohnwu/superuser/Shell;->sh([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p0

    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p0

    .line 144
    :goto_0
    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell$Result;->isSuccess()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    if-nez p2, :cond_2

    .line 146
    new-instance p0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    invoke-direct {p0, p1, v1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 149
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 150
    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 151
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 153
    :cond_3
    new-instance p0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 155
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 156
    new-instance p1, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v0, v1, p0}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 133
    :cond_4
    :goto_2
    new-instance p0, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    invoke-direct {p0, v0, v1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public ListenVolumeKeyDown(Ljava/lang/String;)Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;
    .locals 8

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    const-string v2, ""

    .line 163
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x1

    :try_start_0
    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    .line 168
    invoke-static {v3}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    .line 169
    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->isSuccess()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x0

    .line 171
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 172
    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 173
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "HyUyBA1UJx0GJxAQGCQdAA=="

    .line 174
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "F2YK"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v5, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 176
    :cond_2
    new-instance p1, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v2, v3, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 178
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 179
    new-instance v2, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v0, v1, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 164
    :cond_3
    :goto_1
    new-instance p1, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;

    invoke-direct {p1, v0, v1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/ShellUtil$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public LogD(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
