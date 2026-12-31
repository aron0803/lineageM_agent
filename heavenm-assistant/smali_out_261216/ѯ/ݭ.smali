.class public final synthetic Lѯ/ݭ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/ඩ;

.field public final synthetic ⵢ:Landroid/content/Context;

.field public final synthetic 䀂:Landroid/widget/EditText;

.field public final synthetic 䊑:Lcom/lineagem/botv3/model/₼;


# direct methods
.method public synthetic constructor <init>(Lѯ/ඩ;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/₼;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ݭ;->ܟ:Lѯ/ඩ;

    iput-object p2, p0, Lѯ/ݭ;->ⵢ:Landroid/content/Context;

    iput-object p3, p0, Lѯ/ݭ;->䀂:Landroid/widget/EditText;

    iput-object p4, p0, Lѯ/ݭ;->䊑:Lcom/lineagem/botv3/model/₼;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lѯ/ݭ;->ܟ:Lѯ/ඩ;

    iget-object v1, p0, Lѯ/ݭ;->ⵢ:Landroid/content/Context;

    iget-object v2, p0, Lѯ/ݭ;->䀂:Landroid/widget/EditText;

    iget-object v3, p0, Lѯ/ݭ;->䊑:Lcom/lineagem/botv3/model/₼;

    invoke-static {v0, v1, v2, v3, p1}, Lѯ/ඩ;->䊑(Lѯ/ඩ;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/₼;Landroid/view/View;)V

    return-void
.end method
