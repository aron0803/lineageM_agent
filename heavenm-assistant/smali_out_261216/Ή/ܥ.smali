.class public final synthetic LΉ/ܥ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lᣡ/䀂$ᝠ;


# instance fields
.field public final synthetic ܟ:Lcom/gamebot/sdk/view/EditTextEx;

.field public final synthetic ᝠ:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Lcom/gamebot/sdk/view/EditTextEx;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ܥ;->ᝠ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, LΉ/ܥ;->ܟ:Lcom/gamebot/sdk/view/EditTextEx;

    return-void
.end method


# virtual methods
.method public final ᝠ(Lcom/lineagem/botv3/model/ॷ;)V
    .registers 4

    .line 1
    iget-object v0, p0, LΉ/ܥ;->ᝠ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, LΉ/ܥ;->ܟ:Lcom/gamebot/sdk/view/EditTextEx;

    invoke-static {v0, v1, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ᜋ(Lcom/lineagem/botv3/service/FloatingViewService;Lcom/gamebot/sdk/view/EditTextEx;Lcom/lineagem/botv3/model/ॷ;)V

    return-void
.end method
