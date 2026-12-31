.class public final synthetic L㒌/ᮋ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:Landroid/view/View;

.field public final synthetic 㷘:Landroidx/appcompat/widget/AppCompatSpinner;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/view/View;Landroidx/appcompat/widget/AppCompatSpinner;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ᮋ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㒌/ᮋ;->ⰼ:Landroid/view/View;

    iput-object p3, p0, L㒌/ᮋ;->㷘:Landroidx/appcompat/widget/AppCompatSpinner;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㒌/ᮋ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㒌/ᮋ;->ⰼ:Landroid/view/View;

    iget-object v2, p0, L㒌/ᮋ;->㷘:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-static {v0, v1, v2, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->㰰(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/view/View;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/View;)V

    return-void
.end method
