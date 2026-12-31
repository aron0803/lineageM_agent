.class public final synthetic Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bYBxdeqlD6ttGDNHsEkkPCG4Rpc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/framework/starlib/view/NewToastEx;

.field public final synthetic f$1:Ljava/lang/CharSequence;


# direct methods
.method public synthetic constructor <init>(Lcom/framework/starlib/view/NewToastEx;Ljava/lang/CharSequence;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bYBxdeqlD6ttGDNHsEkkPCG4Rpc;->f$0:Lcom/framework/starlib/view/NewToastEx;

    iput-object p2, p0, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bYBxdeqlD6ttGDNHsEkkPCG4Rpc;->f$1:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bYBxdeqlD6ttGDNHsEkkPCG4Rpc;->f$0:Lcom/framework/starlib/view/NewToastEx;

    iget-object v1, p0, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bYBxdeqlD6ttGDNHsEkkPCG4Rpc;->f$1:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/NewToastEx;->lambda$show$4$NewToastEx(Ljava/lang/CharSequence;)V

    return-void
.end method
