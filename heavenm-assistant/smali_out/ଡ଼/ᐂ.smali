.class public final synthetic Lଡ଼/ᐂ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic ᡋ:L㳪/わ;


# direct methods
.method public synthetic constructor <init>(L㳪/わ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/ᐂ;->ᡋ:L㳪/わ;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lଡ଼/ᐂ;->ᡋ:L㳪/わ;

    invoke-static {v0, p1, p2}, Lଡ଼/ϖ;->ᡋ(L㳪/わ;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
