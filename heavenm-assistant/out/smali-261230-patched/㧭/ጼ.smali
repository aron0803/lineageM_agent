.class public final synthetic L㧭/ጼ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ጼ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    # pass16b: UI-thread modal refresh — re-check ᇦ visibility on the UI
    # thread (the bot-thread hook posted us; the modal may have been
    # closed in between), then re-run the ᎌ snapshot populate.
    # pass17d: cycle-rebuild drop repair — when the modal SHOULD be open
    # but the rebuild hid/detached its window chain (panel root 䀂 GONE,
    # 䀂 detached from WindowManager, or the modal detached from 䀂),
    # re-show + re-attach BEFORE refilling.
    iget-object v0, p0, L㧭/ጼ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, v0, Lcom/lineagem/botv3/service/FloatingViewService;->ᇦ:Landroid/view/View;

    if-eqz v1, :Lmlr_end

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :Lmlr_end

    invoke-virtual {v0}, L㓢/䋟;->ᬓ()Landroid/view/ViewGroup;

    move-result-object v3

    if-eqz v3, :Lmlr_fill2

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :Lmlr_win

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    :Lmlr_win
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :Lmlr_cont

    goto :Lmlr_check2

    :Lmlr_cont
    iget-object v4, v0, L㓢/䋟;->㛲:Landroid/view/WindowManager$LayoutParams;

    iget-object v5, v0, L㓢/䋟;->㭋:Landroid/view/WindowManager;

    invoke-interface {v5, v3, v4}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :Lmlr_check2
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :Lmlr_readd

    goto :Lmlr_fill2

    :Lmlr_readd
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :Lmlr_fill2
    invoke-virtual {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->ᎌ(Landroid/view/View;)V

    :Lmlr_end
    return-void
.end method
