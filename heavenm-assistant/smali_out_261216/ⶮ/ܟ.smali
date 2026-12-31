.class public final synthetic Lⶮ/ܟ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic ܟ:Lⶮ/ढ;


# direct methods
.method public synthetic constructor <init>(Lⶮ/ढ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lⶮ/ܟ;->ܟ:Lⶮ/ढ;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lⶮ/ܟ;->ܟ:Lⶮ/ढ;

    invoke-static {v0, p1, p2}, Lⶮ/ढ;->ᢟ(Lⶮ/ढ;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
