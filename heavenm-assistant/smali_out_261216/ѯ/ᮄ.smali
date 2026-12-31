.class public final synthetic Lѯ/ᮄ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic ܟ:Lᤑ/㳰;


# direct methods
.method public synthetic constructor <init>(Lᤑ/㳰;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ᮄ;->ܟ:Lᤑ/㳰;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/ᮄ;->ܟ:Lᤑ/㳰;

    invoke-static {v0, p1, p2}, Lѯ/ძ;->ܟ(Lᤑ/㳰;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
