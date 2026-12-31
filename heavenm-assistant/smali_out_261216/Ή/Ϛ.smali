.class public final synthetic LΉ/Ϛ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 䀂:Landroid/view/View;

.field public final synthetic 䊑:Landroidx/appcompat/widget/AppCompatSpinner;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/View;Landroidx/appcompat/widget/AppCompatSpinner;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/Ϛ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, LΉ/Ϛ;->ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, LΉ/Ϛ;->䀂:Landroid/view/View;

    iput-object p4, p0, LΉ/Ϛ;->䊑:Landroidx/appcompat/widget/AppCompatSpinner;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 1
    iget-object v0, p0, LΉ/Ϛ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, LΉ/Ϛ;->ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, LΉ/Ϛ;->䀂:Landroid/view/View;

    iget-object v3, p0, LΉ/Ϛ;->䊑:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ニ(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/View;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/View;)V

    return-void
.end method
