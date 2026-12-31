.class public final synthetic L㒌/ࡗ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Landroid/widget/EditText;

.field public final synthetic ⰼ:Landroid/widget/EditText;

.field public final synthetic 㷘:Lଡ଼/ᓶ;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Lଡ଼/ᓶ;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ࡗ;->ᡋ:Landroid/widget/EditText;

    iput-object p2, p0, L㒌/ࡗ;->ⰼ:Landroid/widget/EditText;

    iput-object p3, p0, L㒌/ࡗ;->㷘:Lଡ଼/ᓶ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㒌/ࡗ;->ᡋ:Landroid/widget/EditText;

    iget-object v1, p0, L㒌/ࡗ;->ⰼ:Landroid/widget/EditText;

    iget-object v2, p0, L㒌/ࡗ;->㷘:Lଡ଼/ᓶ;

    invoke-static {v0, v1, v2, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ᛒ(Landroid/widget/EditText;Landroid/widget/EditText;Lଡ଼/ᓶ;Landroid/view/View;)V

    return-void
.end method
