.class public final synthetic LΉ/㚹;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⵢ:Landroid/view/LayoutInflater;

.field public final synthetic 䀂:Lcom/gamebot/sdk/view/EditTextEx;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/view/LayoutInflater;Lcom/gamebot/sdk/view/EditTextEx;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/㚹;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, LΉ/㚹;->ⵢ:Landroid/view/LayoutInflater;

    iput-object p3, p0, LΉ/㚹;->䀂:Lcom/gamebot/sdk/view/EditTextEx;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, LΉ/㚹;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, LΉ/㚹;->ⵢ:Landroid/view/LayoutInflater;

    iget-object v2, p0, LΉ/㚹;->䀂:Lcom/gamebot/sdk/view/EditTextEx;

    invoke-static {v0, v1, v2, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->㦒(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/view/LayoutInflater;Lcom/gamebot/sdk/view/EditTextEx;Landroid/view/View;)V

    return-void
.end method
