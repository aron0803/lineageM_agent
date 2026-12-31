.class public final synthetic L㫙/ᔗ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic え:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/ᔗ;->え:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㫙/ᔗ;->え:Landroid/content/Context;

    invoke-static {v0, p1}, L㫙/ᗝ;->ম(Landroid/content/Context;Landroid/content/DialogInterface;)V

    return-void
.end method
