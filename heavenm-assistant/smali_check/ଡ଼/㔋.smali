.class public final synthetic Lଡ଼/㔋;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/model/ฝ;

.field public final synthetic ⰼ:Lଡ଼/㨒$ⰼ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/ฝ;Lଡ଼/㨒$ⰼ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/㔋;->ᡋ:Lcom/lineagem/botv3/model/ฝ;

    iput-object p2, p0, Lଡ଼/㔋;->ⰼ:Lଡ଼/㨒$ⰼ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/㔋;->ᡋ:Lcom/lineagem/botv3/model/ฝ;

    iget-object v1, p0, Lଡ଼/㔋;->ⰼ:Lଡ଼/㨒$ⰼ;

    invoke-static {v0, v1, p1}, Lଡ଼/㨒;->㙼(Lcom/lineagem/botv3/model/ฝ;Lଡ଼/㨒$ⰼ;Landroid/view/View;)V

    return-void
.end method
