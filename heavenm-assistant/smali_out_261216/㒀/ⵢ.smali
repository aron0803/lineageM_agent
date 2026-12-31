.class public final synthetic L㒀/ⵢ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic ᝠ:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒀/ⵢ;->ᝠ:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㒀/ⵢ;->ᝠ:Landroid/content/Context;

    invoke-static {v0, p1}, L㒀/䀂;->ⵢ(Landroid/content/Context;Landroid/content/DialogInterface;)V

    return-void
.end method
