.class public final synthetic L㧭/㬦;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic ᓤ:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public final synthetic ᥤ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 㔜:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic 䅓:Landroid/widget/EditText;

.field public final synthetic 䋟:Landroidx/appcompat/widget/AppCompatSpinner;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatSpinner;)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/㬦;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㧭/㬦;->ࠀ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, L㧭/㬦;->ᥤ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p4, p0, L㧭/㬦;->䅓:Landroid/widget/EditText;

    iput-object p5, p0, L㧭/㬦;->㔜:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p6, p0, L㧭/㬦;->ᓤ:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p7, p0, L㧭/㬦;->䋟:Landroidx/appcompat/widget/AppCompatSpinner;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    .line 1
    iget-object v0, p0, L㧭/㬦;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㧭/㬦;->ࠀ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, L㧭/㬦;->ᥤ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v3, p0, L㧭/㬦;->䅓:Landroid/widget/EditText;

    iget-object v4, p0, L㧭/㬦;->㔜:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v5, p0, L㧭/㬦;->ᓤ:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v6, p0, L㧭/㬦;->䋟:Landroidx/appcompat/widget/AppCompatSpinner;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lcom/lineagem/botv3/service/FloatingViewService;->䏾(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/View;)V

    return-void
.end method
