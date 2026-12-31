.class public final synthetic L㓢/㟽;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic 㟽:L㓢/䋟;


# direct methods
.method public synthetic constructor <init>(L㓢/䋟;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㓢/㟽;->㟽:L㓢/䋟;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    iget-object v0, p0, L㓢/㟽;->㟽:L㓢/䋟;

    invoke-static {v0, p1, p2}, L㓢/䋟;->䀿(L㓢/䋟;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
