.class public final synthetic Lଡ଼/ሧ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/㘣;

.field public final synthetic ⰼ:I


# direct methods
.method public synthetic constructor <init>(Lଡ଼/㘣;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/ሧ;->ᡋ:Lଡ଼/㘣;

    iput p2, p0, Lଡ଼/ሧ;->ⰼ:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/ሧ;->ᡋ:Lଡ଼/㘣;

    iget v1, p0, Lଡ଼/ሧ;->ⰼ:I

    invoke-static {v0, v1, p1}, Lଡ଼/㘣;->㷘(Lଡ଼/㘣;ILandroid/view/View;)V

    return-void
.end method
