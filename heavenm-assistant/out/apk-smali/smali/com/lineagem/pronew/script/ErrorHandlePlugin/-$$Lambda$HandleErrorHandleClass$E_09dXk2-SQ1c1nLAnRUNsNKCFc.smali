.class public final synthetic Lcom/lineagem/pronew/script/ErrorHandlePlugin/-$$Lambda$HandleErrorHandleClass$E_09dXk2-SQ1c1nLAnRUNsNKCFc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/script/ErrorHandlePlugin/-$$Lambda$HandleErrorHandleClass$E_09dXk2-SQ1c1nLAnRUNsNKCFc;->f$0:Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/lineagem/pronew/script/ErrorHandlePlugin/-$$Lambda$HandleErrorHandleClass$E_09dXk2-SQ1c1nLAnRUNsNKCFc;->f$0:Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;->lambda$uncaughtException$0$HandleErrorHandleClass()V

    return-void
.end method
