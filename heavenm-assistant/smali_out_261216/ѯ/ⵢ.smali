.class public final synthetic Lѯ/ⵢ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/䀂;

.field public final synthetic ⵢ:I


# direct methods
.method public synthetic constructor <init>(Lѯ/䀂;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ⵢ;->ܟ:Lѯ/䀂;

    iput p2, p0, Lѯ/ⵢ;->ⵢ:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/ⵢ;->ܟ:Lѯ/䀂;

    iget v1, p0, Lѯ/ⵢ;->ⵢ:I

    invoke-static {v0, v1, p1}, Lѯ/䀂;->䀂(Lѯ/䀂;ILandroid/view/View;)V

    return-void
.end method
