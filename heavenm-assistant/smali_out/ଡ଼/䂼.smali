.class public final synthetic Lଡ଼/䂼;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/model/䇄;

.field public final synthetic ⰼ:Lଡ଼/㻷$Ⲩ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/䇄;Lଡ଼/㻷$Ⲩ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/䂼;->ᡋ:Lcom/lineagem/botv3/model/䇄;

    iput-object p2, p0, Lଡ଼/䂼;->ⰼ:Lଡ଼/㻷$Ⲩ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/䂼;->ᡋ:Lcom/lineagem/botv3/model/䇄;

    iget-object v1, p0, Lଡ଼/䂼;->ⰼ:Lଡ଼/㻷$Ⲩ;

    invoke-static {v0, v1, p1}, Lଡ଼/㻷;->ཝ(Lcom/lineagem/botv3/model/䇄;Lଡ଼/㻷$Ⲩ;Landroid/view/View;)V

    return-void
.end method
