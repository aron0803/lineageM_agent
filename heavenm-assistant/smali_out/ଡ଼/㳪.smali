.class public final synthetic Lଡ଼/㳪;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/㨒;

.field public final synthetic ⰼ:Lcom/lineagem/botv3/model/ฝ;


# direct methods
.method public synthetic constructor <init>(Lଡ଼/㨒;Lcom/lineagem/botv3/model/ฝ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/㳪;->ᡋ:Lଡ଼/㨒;

    iput-object p2, p0, Lଡ଼/㳪;->ⰼ:Lcom/lineagem/botv3/model/ฝ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/㳪;->ᡋ:Lଡ଼/㨒;

    iget-object v1, p0, Lଡ଼/㳪;->ⰼ:Lcom/lineagem/botv3/model/ฝ;

    invoke-static {v0, v1, p1}, Lଡ଼/㨒;->ཝ(Lଡ଼/㨒;Lcom/lineagem/botv3/model/ฝ;Landroid/view/View;)V

    return-void
.end method
