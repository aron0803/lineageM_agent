.class public final synthetic L㒌/ጿ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/ܟ;


# direct methods
.method public synthetic constructor <init>(Lଡ଼/ܟ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ጿ;->ᡋ:Lଡ଼/ܟ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㒌/ጿ;->ᡋ:Lଡ଼/ܟ;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->レ(Lଡ଼/ܟ;Landroid/view/View;)V

    return-void
.end method
