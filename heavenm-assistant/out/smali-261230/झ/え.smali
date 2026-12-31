.class public final synthetic Lझ/え;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:I

.field public final synthetic 㟽:Lcom/gamebot/sdk/core/CoreService;


# direct methods
.method public synthetic constructor <init>(Lcom/gamebot/sdk/core/CoreService;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lझ/え;->㟽:Lcom/gamebot/sdk/core/CoreService;

    iput p2, p0, Lझ/え;->ࠀ:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lझ/え;->㟽:Lcom/gamebot/sdk/core/CoreService;

    iget v1, p0, Lझ/え;->ࠀ:I

    invoke-static {v0, v1}, Lcom/gamebot/sdk/core/CoreService;->え(Lcom/gamebot/sdk/core/CoreService;I)V

    return-void
.end method
