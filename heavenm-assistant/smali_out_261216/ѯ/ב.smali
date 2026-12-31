.class public final synthetic Lѯ/ב;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/model/ܥ;

.field public final synthetic ⵢ:Lѯ/ḵ$ᝠ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/ܥ;Lѯ/ḵ$ᝠ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ב;->ܟ:Lcom/lineagem/botv3/model/ܥ;

    iput-object p2, p0, Lѯ/ב;->ⵢ:Lѯ/ḵ$ᝠ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/ב;->ܟ:Lcom/lineagem/botv3/model/ܥ;

    iget-object v1, p0, Lѯ/ב;->ⵢ:Lѯ/ḵ$ᝠ;

    invoke-static {v0, v1, p1}, Lѯ/ḵ;->ቸ(Lcom/lineagem/botv3/model/ܥ;Lѯ/ḵ$ᝠ;Landroid/view/View;)V

    return-void
.end method
