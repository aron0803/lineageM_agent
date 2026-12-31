.class Lcom/framework/starlib/view/FloatLayout$4;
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

    .line 528
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout$4;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 530
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$4;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget-object p1, p1, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 531
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$4;->this$0:Lcom/framework/starlib/view/FloatLayout;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/framework/starlib/view/FloatLayout;->access$600(Lcom/framework/starlib/view/FloatLayout;Z)V

    return-void
.end method
