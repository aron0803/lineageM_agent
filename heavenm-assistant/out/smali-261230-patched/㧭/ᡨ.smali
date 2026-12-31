.class public final synthetic L㧭/ᡨ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic 㟽:L㫙/㛲;


# direct methods
.method public synthetic constructor <init>(L㫙/㛲;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ᡨ;->㟽:L㫙/㛲;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㧭/ᡨ;->㟽:L㫙/㛲;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ឬ(L㫙/㛲;Landroid/view/View;)V

    return-void
.end method
