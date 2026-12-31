.class public final synthetic LΉ/ۿ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 䀂:Landroid/widget/EditText;

.field public final synthetic 䊑:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ۿ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, LΉ/ۿ;->ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, LΉ/ۿ;->䀂:Landroid/widget/EditText;

    iput-object p4, p0, LΉ/ۿ;->䊑:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 1
    iget-object v0, p0, LΉ/ۿ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, LΉ/ۿ;->ⵢ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, LΉ/ۿ;->䀂:Landroid/widget/EditText;

    iget-object v3, p0, LΉ/ۿ;->䊑:Ljava/lang/String;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/lineagem/botv3/service/FloatingViewService;->ᨤ(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/EditText;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
