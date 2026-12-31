.class public final synthetic L㒌/䅪;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Landroid/view/WindowManager;

.field public final synthetic ⰼ:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/view/WindowManager;Landroid/widget/TextView;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/䅪;->ᡋ:Landroid/view/WindowManager;

    iput-object p2, p0, L㒌/䅪;->ⰼ:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㒌/䅪;->ᡋ:Landroid/view/WindowManager;

    iget-object v1, p0, L㒌/䅪;->ⰼ:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->㢝(Landroid/view/WindowManager;Landroid/widget/TextView;)V

    return-void
.end method
