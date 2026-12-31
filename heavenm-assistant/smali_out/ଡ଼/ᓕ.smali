.class public final synthetic Lଡ଼/ᓕ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/㘣;

.field public final synthetic ⰼ:Landroid/content/Context;

.field public final synthetic 㷘:Landroid/widget/EditText;

.field public final synthetic 䊌:Lcom/lineagem/botv3/model/㬸;


# direct methods
.method public synthetic constructor <init>(Lଡ଼/㘣;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/㬸;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/ᓕ;->ᡋ:Lଡ଼/㘣;

    iput-object p2, p0, Lଡ଼/ᓕ;->ⰼ:Landroid/content/Context;

    iput-object p3, p0, Lଡ଼/ᓕ;->㷘:Landroid/widget/EditText;

    iput-object p4, p0, Lଡ଼/ᓕ;->䊌:Lcom/lineagem/botv3/model/㬸;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lଡ଼/ᓕ;->ᡋ:Lଡ଼/㘣;

    iget-object v1, p0, Lଡ଼/ᓕ;->ⰼ:Landroid/content/Context;

    iget-object v2, p0, Lଡ଼/ᓕ;->㷘:Landroid/widget/EditText;

    iget-object v3, p0, Lଡ଼/ᓕ;->䊌:Lcom/lineagem/botv3/model/㬸;

    invoke-static {v0, v1, v2, v3, p1}, Lଡ଼/㘣;->䊌(Lଡ଼/㘣;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/㬸;Landroid/view/View;)V

    return-void
.end method
