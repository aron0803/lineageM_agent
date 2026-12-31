.class public Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;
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
    name = "TelegramMessageThread"
.end annotation


# instance fields
.field public Content:Ljava/lang/String;

.field public Identity:Ljava/lang/String;

.field public Token:Ljava/lang/String;

.field final synthetic this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 16761
    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16762
    iput-object p2, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->Token:Ljava/lang/String;

    .line 16763
    iput-object p3, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->Identity:Ljava/lang/String;

    .line 16764
    iput-object p4, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->Content:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 16768
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->this$0:Lcom/lineagem/pronew/script/ZScriptThread;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->Token:Ljava/lang/String;

    iget-object v2, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->Identity:Ljava/lang/String;

    iget-object v3, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$TelegramMessageThread;->Content:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/lineagem/pronew/script/ZScriptThread;->TelegramMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
