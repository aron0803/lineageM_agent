.class public final synthetic L㒌/㙼;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:[Z


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;[Z)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/㙼;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㒌/㙼;->ⰼ:[Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 1
    iget-object v0, p0, L㒌/㙼;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㒌/㙼;->ⰼ:[Z

    invoke-static {v0, v1, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->ᮋ(Lcom/lineagem/botv3/service/FloatingViewService;[ZLandroid/content/DialogInterface;I)V

    return-void
.end method
