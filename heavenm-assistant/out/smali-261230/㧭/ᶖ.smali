.class public final synthetic L㧭/ᶖ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:Landroid/view/WindowManager;

.field public final synthetic 㟽:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/view/WindowManager;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ᶖ;->㟽:Landroid/widget/TextView;

    iput-object p2, p0, L㧭/ᶖ;->ࠀ:Landroid/view/WindowManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㧭/ᶖ;->㟽:Landroid/widget/TextView;

    iget-object v1, p0, L㧭/ᶖ;->ࠀ:Landroid/view/WindowManager;

    invoke-static {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->Ḉ(Landroid/widget/TextView;Landroid/view/WindowManager;)V

    return-void
.end method
