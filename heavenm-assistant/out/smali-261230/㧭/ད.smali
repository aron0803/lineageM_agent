.class public final synthetic L㧭/ད;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ད;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, L㧭/ད;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    invoke-static {v0, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->䀹(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
