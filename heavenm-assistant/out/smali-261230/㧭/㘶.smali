.class public final synthetic L㧭/㘶;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic 㟽:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/㘶;->㟽:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㧭/㘶;->㟽:Landroid/view/View;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->Ӊ(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method
