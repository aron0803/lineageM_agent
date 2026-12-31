.class public final synthetic Lଡ଼/㙼;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/㨒;

.field public final synthetic ⰼ:Lcom/lineagem/botv3/model/ฝ;

.field public final synthetic 㷘:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lଡ଼/㨒;Lcom/lineagem/botv3/model/ฝ;Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/㙼;->ᡋ:Lଡ଼/㨒;

    iput-object p2, p0, Lଡ଼/㙼;->ⰼ:Lcom/lineagem/botv3/model/ฝ;

    iput-object p3, p0, Lଡ଼/㙼;->㷘:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lଡ଼/㙼;->ᡋ:Lଡ଼/㨒;

    iget-object v1, p0, Lଡ଼/㙼;->ⰼ:Lcom/lineagem/botv3/model/ฝ;

    iget-object v2, p0, Lଡ଼/㙼;->㷘:Landroid/content/Context;

    invoke-static {v0, v1, v2, p1}, Lଡ଼/㨒;->㾾(Lଡ଼/㨒;Lcom/lineagem/botv3/model/ฝ;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
