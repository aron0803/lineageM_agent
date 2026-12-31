.class public final synthetic LΉ/䅺;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/䅺;->ܟ:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, LΉ/䅺;->ܟ:Landroid/view/View;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ࠕ(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method
