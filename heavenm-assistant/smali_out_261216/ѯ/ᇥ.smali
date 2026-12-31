.class public final synthetic Lѯ/ᇥ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/model/㣛;

.field public final synthetic ⵢ:Lѯ/㧔$ᝠ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/㣛;Lѯ/㧔$ᝠ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ᇥ;->ܟ:Lcom/lineagem/botv3/model/㣛;

    iput-object p2, p0, Lѯ/ᇥ;->ⵢ:Lѯ/㧔$ᝠ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/ᇥ;->ܟ:Lcom/lineagem/botv3/model/㣛;

    iget-object v1, p0, Lѯ/ᇥ;->ⵢ:Lѯ/㧔$ᝠ;

    invoke-static {v0, v1, p1}, Lѯ/㧔;->ቸ(Lcom/lineagem/botv3/model/㣛;Lѯ/㧔$ᝠ;Landroid/view/View;)V

    return-void
.end method
