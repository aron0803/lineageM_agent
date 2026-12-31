.class public final synthetic L㒌/በ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 㷘:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/በ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㒌/በ;->ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, L㒌/በ;->㷘:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, L㒌/በ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㒌/በ;->ⰼ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, L㒌/በ;->㷘:Landroid/widget/EditText;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->ῢ(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
