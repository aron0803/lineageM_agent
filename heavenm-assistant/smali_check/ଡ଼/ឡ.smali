.class public final synthetic Lଡ଼/ឡ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/model/㾾;

.field public final synthetic ⰼ:Lଡ଼/ᓶ$Ⲩ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/㾾;Lଡ଼/ᓶ$Ⲩ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/ឡ;->ᡋ:Lcom/lineagem/botv3/model/㾾;

    iput-object p2, p0, Lଡ଼/ឡ;->ⰼ:Lଡ଼/ᓶ$Ⲩ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/ឡ;->ᡋ:Lcom/lineagem/botv3/model/㾾;

    iget-object v1, p0, Lଡ଼/ឡ;->ⰼ:Lଡ଼/ᓶ$Ⲩ;

    invoke-static {v0, v1, p1}, Lଡ଼/ᓶ;->㾾(Lcom/lineagem/botv3/model/㾾;Lଡ଼/ᓶ$Ⲩ;Landroid/view/View;)V

    return-void
.end method
