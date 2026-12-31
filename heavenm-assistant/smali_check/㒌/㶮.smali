.class public final synthetic L㒌/㶮;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:Landroid/widget/EditText;

.field public final synthetic ⱍ:Lଡ଼/わ;

.field public final synthetic 㷘:Landroid/widget/EditText;

.field public final synthetic 䊌:Landroidx/appcompat/widget/AppCompatCheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Lଡ଼/わ;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/㶮;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㒌/㶮;->ⰼ:Landroid/widget/EditText;

    iput-object p3, p0, L㒌/㶮;->㷘:Landroid/widget/EditText;

    iput-object p4, p0, L㒌/㶮;->䊌:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p5, p0, L㒌/㶮;->ⱍ:Lଡ଼/わ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 1
    iget-object v0, p0, L㒌/㶮;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㒌/㶮;->ⰼ:Landroid/widget/EditText;

    iget-object v2, p0, L㒌/㶮;->㷘:Landroid/widget/EditText;

    iget-object v3, p0, L㒌/㶮;->䊌:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v4, p0, L㒌/㶮;->ⱍ:Lଡ଼/わ;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/lineagem/botv3/service/FloatingViewService;->㝨(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;Lଡ଼/わ;Landroid/view/View;)V

    return-void
.end method
