.class public final synthetic LⲴ/ᡋ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic ᡋ:LⲴ/Խ;


# direct methods
.method public synthetic constructor <init>(LⲴ/Խ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LⲴ/ᡋ;->ᡋ:LⲴ/Խ;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, LⲴ/ᡋ;->ᡋ:LⲴ/Խ;

    invoke-static {v0, p1, p2}, LⲴ/Խ;->䅗(LⲴ/Խ;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
