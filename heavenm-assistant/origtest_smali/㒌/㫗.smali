.class public final synthetic L㒌/㫗;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/䆛;


# direct methods
.method public synthetic constructor <init>(Lଡ଼/䆛;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/㫗;->ᡋ:Lଡ଼/䆛;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㒌/㫗;->ᡋ:Lଡ଼/䆛;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ᝫ(Lଡ଼/䆛;Landroid/view/View;)V

    return-void
.end method
