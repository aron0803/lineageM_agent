.class public final synthetic Lѯ/㰚;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/ᢟ;

.field public final synthetic ⵢ:I


# direct methods
.method public synthetic constructor <init>(Lѯ/ᢟ;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/㰚;->ܟ:Lѯ/ᢟ;

    iput p2, p0, Lѯ/㰚;->ⵢ:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/㰚;->ܟ:Lѯ/ᢟ;

    iget v1, p0, Lѯ/㰚;->ⵢ:I

    invoke-static {v0, v1, p1}, Lѯ/ᢟ;->䊑(Lѯ/ᢟ;ILandroid/view/View;)V

    return-void
.end method
