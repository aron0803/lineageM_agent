.class public Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CheckBotVersionThread;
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
    name = "CheckBotVersionThread"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;)V
    .locals 0

    .line 1127
    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CheckBotVersionThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1129
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CheckBotVersionThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->CheckBotVersion()Z

    move-result v1

    iput-boolean v1, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->NeedShowVersionUpdate:Z

    .line 1132
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CheckBotVersionThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-boolean v0, v0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->NeedShowVersionUpdate:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1133
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CheckBotVersionThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->ShowRedDot(Z)V

    goto :goto_0

    .line 1135
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain$CheckBotVersionThread;->this$1:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->ShowRedDot(Z)V

    :goto_0
    return-void
.end method
