.class public final synthetic L㒌/䆛;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/䆛;->ᡋ:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㒌/䆛;->ᡋ:Landroid/widget/EditText;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ӡ(Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method
