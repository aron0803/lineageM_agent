.class public final synthetic Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$ScriptMain$Oh9_7PUz_tUj6LKznYqcoKyqv8I;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$ScriptMain$Oh9_7PUz_tUj6LKznYqcoKyqv8I;->f$0:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iput-object p2, p0, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$ScriptMain$Oh9_7PUz_tUj6LKznYqcoKyqv8I;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$ScriptMain$Oh9_7PUz_tUj6LKznYqcoKyqv8I;->f$0:Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    iget-object v1, p0, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$ScriptMain$Oh9_7PUz_tUj6LKznYqcoKyqv8I;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->lambda$ShowAlertDiaLog$1$ZScriptThread$ScriptMain(Ljava/lang/String;)V

    return-void
.end method
