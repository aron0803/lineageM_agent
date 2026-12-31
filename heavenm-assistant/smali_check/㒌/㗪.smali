.class public final synthetic L㒌/㗪;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic Խ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic ⱍ:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public final synthetic 㫗:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public final synthetic 㷘:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 䊌:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatSpinner;)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/㗪;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㒌/㗪;->ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, L㒌/㗪;->㷘:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p4, p0, L㒌/㗪;->䊌:Landroid/widget/EditText;

    iput-object p5, p0, L㒌/㗪;->ⱍ:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p6, p0, L㒌/㗪;->㫗:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p7, p0, L㒌/㗪;->Խ:Landroidx/appcompat/widget/AppCompatSpinner;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    .line 1
    iget-object v0, p0, L㒌/㗪;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㒌/㗪;->ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, L㒌/㗪;->㷘:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v3, p0, L㒌/㗪;->䊌:Landroid/widget/EditText;

    iget-object v4, p0, L㒌/㗪;->ⱍ:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v5, p0, L㒌/㗪;->㫗:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v6, p0, L㒌/㗪;->Խ:Landroidx/appcompat/widget/AppCompatSpinner;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lcom/lineagem/botv3/service/FloatingViewService;->ᡄ(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/View;)V

    return-void
.end method
