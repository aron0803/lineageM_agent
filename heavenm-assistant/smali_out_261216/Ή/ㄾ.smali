.class public final synthetic LΉ/ㄾ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ҝ:Landroid/widget/EditText;

.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ढ:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public final synthetic ᙝ:Landroid/widget/EditText;

.field public final synthetic Ȿ:Lѯ/㧔;

.field public final synthetic ⵢ:Landroid/widget/EditText;

.field public final synthetic 䀂:Landroid/widget/EditText;

.field public final synthetic 䊑:Landroidx/appcompat/widget/AppCompatSpinner;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Lѯ/㧔;)V
    .registers 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ㄾ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, LΉ/ㄾ;->ⵢ:Landroid/widget/EditText;

    iput-object p3, p0, LΉ/ㄾ;->䀂:Landroid/widget/EditText;

    iput-object p4, p0, LΉ/ㄾ;->䊑:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p5, p0, LΉ/ㄾ;->ҝ:Landroid/widget/EditText;

    iput-object p6, p0, LΉ/ㄾ;->ᙝ:Landroid/widget/EditText;

    iput-object p7, p0, LΉ/ㄾ;->ढ:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p8, p0, LΉ/ㄾ;->Ȿ:Lѯ/㧔;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 11

    .line 1
    iget-object v0, p0, LΉ/ㄾ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, LΉ/ㄾ;->ⵢ:Landroid/widget/EditText;

    iget-object v2, p0, LΉ/ㄾ;->䀂:Landroid/widget/EditText;

    iget-object v3, p0, LΉ/ㄾ;->䊑:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v4, p0, LΉ/ㄾ;->ҝ:Landroid/widget/EditText;

    iget-object v5, p0, LΉ/ㄾ;->ᙝ:Landroid/widget/EditText;

    iget-object v6, p0, LΉ/ㄾ;->ढ:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v7, p0, LΉ/ㄾ;->Ȿ:Lѯ/㧔;

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lcom/lineagem/botv3/service/FloatingViewService;->ఝ(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Lѯ/㧔;Landroid/view/View;)V

    return-void
.end method
