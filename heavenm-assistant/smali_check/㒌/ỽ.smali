.class public final synthetic L㒌/ỽ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:Lcom/gamebot/sdk/view/EditTextEx;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Lcom/gamebot/sdk/view/EditTextEx;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ỽ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㒌/ỽ;->ⰼ:Lcom/gamebot/sdk/view/EditTextEx;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㒌/ỽ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㒌/ỽ;->ⰼ:Lcom/gamebot/sdk/view/EditTextEx;

    invoke-static {v0, v1, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->㲄(Lcom/lineagem/botv3/service/FloatingViewService;Lcom/gamebot/sdk/view/EditTextEx;Landroid/view/View;)V

    return-void
.end method
