.class public final synthetic L㫙/䎒;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:L㫙/䀕$え;

.field public final synthetic 㟽:Lcom/lineagem/botv3/model/ჴ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/ჴ;L㫙/䀕$え;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/䎒;->㟽:Lcom/lineagem/botv3/model/ჴ;

    iput-object p2, p0, L㫙/䎒;->ࠀ:L㫙/䀕$え;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㫙/䎒;->㟽:Lcom/lineagem/botv3/model/ჴ;

    iget-object v1, p0, L㫙/䎒;->ࠀ:L㫙/䀕$え;

    invoke-static {v0, v1, p1}, L㫙/䀕;->㥎(Lcom/lineagem/botv3/model/ჴ;L㫙/䀕$え;Landroid/view/View;)V

    return-void
.end method
