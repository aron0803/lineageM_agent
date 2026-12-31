.class public final synthetic Lଡ଼/ⰼ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lଡ଼/㷘;

.field public final synthetic ⰼ:I


# direct methods
.method public synthetic constructor <init>(Lଡ଼/㷘;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/ⰼ;->ᡋ:Lଡ଼/㷘;

    iput p2, p0, Lଡ଼/ⰼ;->ⰼ:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/ⰼ;->ᡋ:Lଡ଼/㷘;

    iget v1, p0, Lଡ଼/ⰼ;->ⰼ:I

    invoke-static {v0, v1, p1}, Lଡ଼/㷘;->㷘(Lଡ଼/㷘;ILandroid/view/View;)V

    return-void
.end method
