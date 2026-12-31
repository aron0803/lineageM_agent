.class public final synthetic LΉ/㜔;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Landroid/widget/EditText;

.field public final synthetic ⵢ:Landroid/widget/EditText;

.field public final synthetic 䀂:Lѯ/ḵ;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Lѯ/ḵ;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/㜔;->ܟ:Landroid/widget/EditText;

    iput-object p2, p0, LΉ/㜔;->ⵢ:Landroid/widget/EditText;

    iput-object p3, p0, LΉ/㜔;->䀂:Lѯ/ḵ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, LΉ/㜔;->ܟ:Landroid/widget/EditText;

    iget-object v1, p0, LΉ/㜔;->ⵢ:Landroid/widget/EditText;

    iget-object v2, p0, LΉ/㜔;->䀂:Lѯ/ḵ;

    invoke-static {v0, v1, v2, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ᨉ(Landroid/widget/EditText;Landroid/widget/EditText;Lѯ/ḵ;Landroid/view/View;)V

    return-void
.end method
