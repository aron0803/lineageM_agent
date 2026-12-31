.class public final synthetic LΉ/㝛;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ҝ:Lѯ/㳰;

.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⵢ:Landroid/widget/EditText;

.field public final synthetic 䀂:Landroid/widget/EditText;

.field public final synthetic 䊑:Landroidx/appcompat/widget/AppCompatCheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Lѯ/㳰;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/㝛;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, LΉ/㝛;->ⵢ:Landroid/widget/EditText;

    iput-object p3, p0, LΉ/㝛;->䀂:Landroid/widget/EditText;

    iput-object p4, p0, LΉ/㝛;->䊑:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p5, p0, LΉ/㝛;->ҝ:Lѯ/㳰;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 1
    iget-object v0, p0, LΉ/㝛;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, LΉ/㝛;->ⵢ:Landroid/widget/EditText;

    iget-object v2, p0, LΉ/㝛;->䀂:Landroid/widget/EditText;

    iget-object v3, p0, LΉ/㝛;->䊑:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v4, p0, LΉ/㝛;->ҝ:Lѯ/㳰;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/lineagem/botv3/service/FloatingViewService;->㔇(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Lѯ/㳰;Landroid/view/View;)V

    return-void
.end method
