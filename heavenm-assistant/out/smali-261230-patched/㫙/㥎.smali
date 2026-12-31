.class public final synthetic L㫙/㥎;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:L㫙/ᗝ$ࠀ;

.field public final synthetic 㟽:Lcom/lineagem/botv3/model/㵡;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/㵡;L㫙/ᗝ$ࠀ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/㥎;->㟽:Lcom/lineagem/botv3/model/㵡;

    iput-object p2, p0, L㫙/㥎;->ࠀ:L㫙/ᗝ$ࠀ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㫙/㥎;->㟽:Lcom/lineagem/botv3/model/㵡;

    iget-object v1, p0, L㫙/㥎;->ࠀ:L㫙/ᗝ$ࠀ;

    invoke-static {v0, v1, p1}, L㫙/ᗝ;->ᔗ(Lcom/lineagem/botv3/model/㵡;L㫙/ᗝ$ࠀ;Landroid/view/View;)V

    return-void
.end method
