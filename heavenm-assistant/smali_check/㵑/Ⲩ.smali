.class public final synthetic L㵑/Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Lcom/gamebot/sdk/core/CoreService;

.field public final synthetic ⰼ:I


# direct methods
.method public synthetic constructor <init>(Lcom/gamebot/sdk/core/CoreService;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㵑/Ⲩ;->ᡋ:Lcom/gamebot/sdk/core/CoreService;

    iput p2, p0, L㵑/Ⲩ;->ⰼ:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㵑/Ⲩ;->ᡋ:Lcom/gamebot/sdk/core/CoreService;

    iget v1, p0, L㵑/Ⲩ;->ⰼ:I

    invoke-static {v0, v1}, Lcom/gamebot/sdk/core/CoreService;->Ⲩ(Lcom/gamebot/sdk/core/CoreService;I)V

    return-void
.end method
