.class public final synthetic L㒌/ឡ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic ⱍ:Lଡ଼/䅮;

.field public final synthetic 㷘:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public final synthetic 䊌:Landroidx/appcompat/widget/AppCompatCheckBox;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatCheckBox;Lଡ଼/䅮;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ឡ;->ᡋ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p2, p0, L㒌/ឡ;->ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, L㒌/ឡ;->㷘:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p4, p0, L㒌/ឡ;->䊌:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p5, p0, L㒌/ឡ;->ⱍ:Lଡ଼/䅮;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 1
    iget-object v0, p0, L㒌/ឡ;->ᡋ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v1, p0, L㒌/ឡ;->ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, L㒌/ឡ;->㷘:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v3, p0, L㒌/ឡ;->䊌:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v4, p0, L㒌/ឡ;->ⱍ:Lଡ଼/䅮;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/lineagem/botv3/service/FloatingViewService;->㓁(Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatCheckBox;Lଡ଼/䅮;Landroid/view/View;)V

    return-void
.end method
