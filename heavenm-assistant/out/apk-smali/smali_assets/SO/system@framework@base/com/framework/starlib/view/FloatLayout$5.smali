.class Lcom/framework/starlib/view/FloatLayout$5;
.super Ljava/lang/Object;
.source "FloatLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/FloatLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/framework/starlib/view/FloatLayout;


# direct methods
.method constructor <init>(Lcom/framework/starlib/view/FloatLayout;)V
    .locals 0

    .line 545
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout$5;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 547
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$5;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget p1, p1, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    if-nez p1, :cond_0

    .line 549
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$5;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {p1}, Lcom/framework/starlib/view/FloatLayout;->SendSetPauseImageStart()V

    goto :goto_0

    .line 552
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$5;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {p1}, Lcom/framework/starlib/view/FloatLayout;->SendSetPauseImageStop()V

    :goto_0
    return-void
.end method
