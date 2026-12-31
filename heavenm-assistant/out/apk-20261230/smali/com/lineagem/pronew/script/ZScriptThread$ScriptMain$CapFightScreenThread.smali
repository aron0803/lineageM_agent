.class public Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;
.super Ljava/lang/Object;
.source "ZScriptThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CapFightScreenThread"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;)V
    .locals 0

    .line 32351
    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 32355
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const-string v1, "Yz4zCwAGMEc1LRYXHhsLFB1jUUMpKDkbCRsgGw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->CheckFileExist(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "Yj05Dw=="

    const-string v2, "Yz4zCwAGMEc1LRYXHhsLFB1jUUMpKDkbCRsgG0o="

    if-eqz v0, :cond_0

    .line 32358
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->this$0:Lcom/lineagem/pronew/script/ZScriptThread;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->GetDayTimeStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->screenshot(Ljava/lang/String;)V

    goto :goto_0

    .line 32360
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v3, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->AppName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->TracePrint(Ljava/lang/String;)V

    .line 32361
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const-string v3, "Yz4zCwAGMEc1LRYXHhsLFB0="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Yz4zCwAGMEc="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 32362
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 32363
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->this$0:Lcom/lineagem/pronew/script/ZScriptThread;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CapFightScreenThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v2}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->GetDayTimeStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->screenshot(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
