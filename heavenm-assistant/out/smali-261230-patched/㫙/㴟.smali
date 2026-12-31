.class public final synthetic L㫙/㴟;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:L㫙/ᘢ$え;

.field public final synthetic 㟽:Lcom/lineagem/botv3/model/㔕;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/㔕;L㫙/ᘢ$え;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/㴟;->㟽:Lcom/lineagem/botv3/model/㔕;

    iput-object p2, p0, L㫙/㴟;->ࠀ:L㫙/ᘢ$え;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㫙/㴟;->㟽:Lcom/lineagem/botv3/model/㔕;

    iget-object v1, p0, L㫙/㴟;->ࠀ:L㫙/ᘢ$え;

    invoke-static {v0, v1, p1}, L㫙/ᘢ;->㥎(Lcom/lineagem/botv3/model/㔕;L㫙/ᘢ$え;Landroid/view/View;)V

    return-void
.end method
