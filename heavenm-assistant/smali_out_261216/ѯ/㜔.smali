.class public final synthetic Lѯ/㜔;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/ڴ;

.field public final synthetic ⵢ:I


# direct methods
.method public synthetic constructor <init>(Lѯ/ڴ;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/㜔;->ܟ:Lѯ/ڴ;

    iput p2, p0, Lѯ/㜔;->ⵢ:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/㜔;->ܟ:Lѯ/ڴ;

    iget v1, p0, Lѯ/㜔;->ⵢ:I

    invoke-static {v0, v1, p1}, Lѯ/ڴ;->ᝠ(Lѯ/ڴ;ILandroid/view/View;)V

    return-void
.end method
