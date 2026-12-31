.class public final synthetic LΉ/㹻;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:Landroid/widget/TextView;

.field public final synthetic ⵢ:Landroid/view/WindowManager;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/view/WindowManager;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/㹻;->ܟ:Landroid/widget/TextView;

    iput-object p2, p0, LΉ/㹻;->ⵢ:Landroid/view/WindowManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, LΉ/㹻;->ܟ:Landroid/widget/TextView;

    iget-object v1, p0, LΉ/㹻;->ⵢ:Landroid/view/WindowManager;

    invoke-static {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->㐬(Landroid/widget/TextView;Landroid/view/WindowManager;)V

    return-void
.end method
