.class public final synthetic Lcom/framework/starlib/-$$Lambda$BaseScriptThread$ztvvP16Y9ZnL6pnVCaJV_aBbujc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/framework/starlib/BaseScriptThread;


# direct methods
.method public synthetic constructor <init>(Lcom/framework/starlib/BaseScriptThread;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$ztvvP16Y9ZnL6pnVCaJV_aBbujc;->f$0:Lcom/framework/starlib/BaseScriptThread;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$ztvvP16Y9ZnL6pnVCaJV_aBbujc;->f$0:Lcom/framework/starlib/BaseScriptThread;

    invoke-virtual {v0}, Lcom/framework/starlib/BaseScriptThread;->lambda$NewsystemMessage$1$BaseScriptThread()V

    return-void
.end method
