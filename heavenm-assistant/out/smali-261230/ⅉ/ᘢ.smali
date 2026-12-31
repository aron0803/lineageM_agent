.class public final synthetic Lⅉ/ᘢ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# instance fields
.field public final synthetic え:Lⅉ/㫶$ԋ;


# direct methods
.method public synthetic constructor <init>(Lⅉ/㫶$ԋ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lⅉ/ᘢ;->え:Lⅉ/㫶$ԋ;

    return-void
.end method


# virtual methods
.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lⅉ/ᘢ;->え:Lⅉ/㫶$ԋ;

    invoke-interface {v0, p1, p2}, Lⅉ/㫶$ԋ;->onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
