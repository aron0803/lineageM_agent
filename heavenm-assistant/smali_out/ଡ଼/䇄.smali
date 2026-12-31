.class public final synthetic Lଡ଼/䇄;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/㨒;

.field public final synthetic ⰼ:Lଡ଼/㨒$ᡋ;


# direct methods
.method public synthetic constructor <init>(Lଡ଼/㨒;Lଡ଼/㨒$ᡋ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/䇄;->ᡋ:Lଡ଼/㨒;

    iput-object p2, p0, Lଡ଼/䇄;->ⰼ:Lଡ଼/㨒$ᡋ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/䇄;->ᡋ:Lଡ଼/㨒;

    iget-object v1, p0, Lଡ଼/䇄;->ⰼ:Lଡ଼/㨒$ᡋ;

    invoke-static {v0, v1, p1}, Lଡ଼/㨒;->㳪(Lଡ଼/㨒;Lଡ଼/㨒$ᡋ;Landroid/view/View;)V

    return-void
.end method
