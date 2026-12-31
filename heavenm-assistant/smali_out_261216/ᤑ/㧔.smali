.class public final synthetic Lᤑ/㧔;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# instance fields
.field public final synthetic ᝠ:Lᤑ/ᇥ$₼;


# direct methods
.method public synthetic constructor <init>(Lᤑ/ᇥ$₼;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᤑ/㧔;->ᝠ:Lᤑ/ᇥ$₼;

    return-void
.end method


# virtual methods
.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lᤑ/㧔;->ᝠ:Lᤑ/ᇥ$₼;

    invoke-interface {v0, p1, p2}, Lᤑ/ᇥ$₼;->onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
