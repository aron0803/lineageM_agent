.class public final synthetic L㧭/Ḉ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic 㟽:L㫙/ٷ;


# direct methods
.method public synthetic constructor <init>(L㫙/ٷ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/Ḉ;->㟽:L㫙/ٷ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㧭/Ḉ;->㟽:L㫙/ٷ;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ቤ(L㫙/ٷ;Landroid/view/View;)V

    return-void
.end method
