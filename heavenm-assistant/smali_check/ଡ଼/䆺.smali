.class public final synthetic Lଡ଼/䆺;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/ܟ;

.field public final synthetic ⰼ:Landroid/content/Context;

.field public final synthetic 㷘:Landroid/widget/EditText;

.field public final synthetic 䊌:Lcom/lineagem/botv3/model/ⲏ;


# direct methods
.method public synthetic constructor <init>(Lଡ଼/ܟ;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/ⲏ;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/䆺;->ᡋ:Lଡ଼/ܟ;

    iput-object p2, p0, Lଡ଼/䆺;->ⰼ:Landroid/content/Context;

    iput-object p3, p0, Lଡ଼/䆺;->㷘:Landroid/widget/EditText;

    iput-object p4, p0, Lଡ଼/䆺;->䊌:Lcom/lineagem/botv3/model/ⲏ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lଡ଼/䆺;->ᡋ:Lଡ଼/ܟ;

    iget-object v1, p0, Lଡ଼/䆺;->ⰼ:Landroid/content/Context;

    iget-object v2, p0, Lଡ଼/䆺;->㷘:Landroid/widget/EditText;

    iget-object v3, p0, Lଡ଼/䆺;->䊌:Lcom/lineagem/botv3/model/ⲏ;

    invoke-static {v0, v1, v2, v3, p1}, Lଡ଼/ܟ;->ᡋ(Lଡ଼/ܟ;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/ⲏ;Landroid/view/View;)V

    return-void
.end method
