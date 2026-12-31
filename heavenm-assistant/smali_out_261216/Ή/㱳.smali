.class public final synthetic LΉ/㱳;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 䀂:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 䊑:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/㱳;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, LΉ/㱳;->ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, LΉ/㱳;->䀂:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p4, p0, LΉ/㱳;->䊑:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 1
    iget-object v0, p0, LΉ/㱳;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, LΉ/㱳;->ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, LΉ/㱳;->䀂:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v3, p0, LΉ/㱳;->䊑:Landroid/widget/EditText;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/lineagem/botv3/service/FloatingViewService;->㾲(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
