.class public final synthetic Lѯ/Ⱉ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/ڴ;

.field public final synthetic ⵢ:Landroid/content/Context;

.field public final synthetic 䀂:Landroid/widget/EditText;

.field public final synthetic 䊑:Lcom/lineagem/botv3/model/䈕;


# direct methods
.method public synthetic constructor <init>(Lѯ/ڴ;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/䈕;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/Ⱉ;->ܟ:Lѯ/ڴ;

    iput-object p2, p0, Lѯ/Ⱉ;->ⵢ:Landroid/content/Context;

    iput-object p3, p0, Lѯ/Ⱉ;->䀂:Landroid/widget/EditText;

    iput-object p4, p0, Lѯ/Ⱉ;->䊑:Lcom/lineagem/botv3/model/䈕;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lѯ/Ⱉ;->ܟ:Lѯ/ڴ;

    iget-object v1, p0, Lѯ/Ⱉ;->ⵢ:Landroid/content/Context;

    iget-object v2, p0, Lѯ/Ⱉ;->䀂:Landroid/widget/EditText;

    iget-object v3, p0, Lѯ/Ⱉ;->䊑:Lcom/lineagem/botv3/model/䈕;

    invoke-static {v0, v1, v2, v3, p1}, Lѯ/ڴ;->ܟ(Lѯ/ڴ;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/䈕;Landroid/view/View;)V

    return-void
.end method
