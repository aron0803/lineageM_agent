.class public final synthetic Lѯ/ܟ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Landroid/content/Context;

.field public final synthetic ⵢ:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ܟ;->ܟ:Landroid/content/Context;

    iput-object p2, p0, Lѯ/ܟ;->ⵢ:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/ܟ;->ܟ:Landroid/content/Context;

    iget-object v1, p0, Lѯ/ܟ;->ⵢ:Landroid/widget/EditText;

    invoke-static {v0, v1, p1}, Lѯ/䀂;->ҝ(Landroid/content/Context;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method
