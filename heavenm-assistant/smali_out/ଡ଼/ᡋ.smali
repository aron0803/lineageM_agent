.class public final synthetic Lଡ଼/ᡋ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Landroid/content/Context;

.field public final synthetic ⰼ:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/ᡋ;->ᡋ:Landroid/content/Context;

    iput-object p2, p0, Lଡ଼/ᡋ;->ⰼ:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/ᡋ;->ᡋ:Landroid/content/Context;

    iget-object v1, p0, Lଡ଼/ᡋ;->ⰼ:Landroid/widget/EditText;

    invoke-static {v0, v1, p1}, Lଡ଼/㷘;->ⱍ(Landroid/content/Context;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method
