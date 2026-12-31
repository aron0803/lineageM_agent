.class public final synthetic Lѯ/㺋;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/ඩ;

.field public final synthetic ⵢ:I


# direct methods
.method public synthetic constructor <init>(Lѯ/ඩ;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/㺋;->ܟ:Lѯ/ඩ;

    iput p2, p0, Lѯ/㺋;->ⵢ:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/㺋;->ܟ:Lѯ/ඩ;

    iget v1, p0, Lѯ/㺋;->ⵢ:I

    invoke-static {v0, v1, p1}, Lѯ/ඩ;->䀂(Lѯ/ඩ;ILandroid/view/View;)V

    return-void
.end method
