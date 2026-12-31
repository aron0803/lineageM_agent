.class public final synthetic Lଡ଼/ᤖ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/model/ϖ;

.field public final synthetic ⰼ:Lଡ଼/Ὗ$Ⲩ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/ϖ;Lଡ଼/Ὗ$Ⲩ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/ᤖ;->ᡋ:Lcom/lineagem/botv3/model/ϖ;

    iput-object p2, p0, Lଡ଼/ᤖ;->ⰼ:Lଡ଼/Ὗ$Ⲩ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/ᤖ;->ᡋ:Lcom/lineagem/botv3/model/ϖ;

    iget-object v1, p0, Lଡ଼/ᤖ;->ⰼ:Lଡ଼/Ὗ$Ⲩ;

    invoke-static {v0, v1, p1}, Lଡ଼/Ὗ;->ཝ(Lcom/lineagem/botv3/model/ϖ;Lଡ଼/Ὗ$Ⲩ;Landroid/view/View;)V

    return-void
.end method
