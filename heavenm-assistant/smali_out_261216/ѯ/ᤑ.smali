.class public final synthetic Lѯ/ᤑ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/Ṡ;

.field public final synthetic ⵢ:Lcom/lineagem/botv3/model/ᬈ;

.field public final synthetic 䀂:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lѯ/Ṡ;Lcom/lineagem/botv3/model/ᬈ;Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ᤑ;->ܟ:Lѯ/Ṡ;

    iput-object p2, p0, Lѯ/ᤑ;->ⵢ:Lcom/lineagem/botv3/model/ᬈ;

    iput-object p3, p0, Lѯ/ᤑ;->䀂:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lѯ/ᤑ;->ܟ:Lѯ/Ṡ;

    iget-object v1, p0, Lѯ/ᤑ;->ⵢ:Lcom/lineagem/botv3/model/ᬈ;

    iget-object v2, p0, Lѯ/ᤑ;->䀂:Landroid/content/Context;

    invoke-static {v0, v1, v2, p1}, Lѯ/Ṡ;->ቸ(Lѯ/Ṡ;Lcom/lineagem/botv3/model/ᬈ;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
