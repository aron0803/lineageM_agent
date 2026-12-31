.class public final synthetic LΉ/ጽ;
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

    iput-object p1, p0, LΉ/ጽ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    # pass17c companion: post-teardown modal restore — static Ḃ says the
    # previous generation died (onDestroy) with the 運行日誌 modal open;
    # 䃐 re-shows + re-populates the freshly built modal (onCreate).
    iget-object v0, p0, LΉ/ጽ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    sget-boolean v1, Lcom/lineagem/botv3/service/FloatingViewService;->Ḃ:Z

    if-eqz v1, :Lmd_restore_end

    iget-object v1, v0, Lcom/lineagem/botv3/service/FloatingViewService;->ݭ:Landroid/view/View;

    if-eqz v1, :Lmd_restore_end

    invoke-virtual {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->䃐(Landroid/view/View;)V

    :Lmd_restore_end
    return-void
.end method
