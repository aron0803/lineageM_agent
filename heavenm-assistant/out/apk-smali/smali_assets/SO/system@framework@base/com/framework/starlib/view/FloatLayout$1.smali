.class Lcom/framework/starlib/view/FloatLayout$1;
.super Landroid/os/Handler;
.source "FloatLayout.java"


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

    .line 145
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .line 147
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 181
    :pswitch_1
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$200(Lcom/framework/starlib/view/FloatLayout;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 178
    :pswitch_2
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$200(Lcom/framework/starlib/view/FloatLayout;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 174
    :pswitch_3
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->NewshowMessageMain2()V

    goto :goto_0

    .line 171
    :pswitch_4
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->NewshowMessageMain()V

    goto :goto_0

    .line 166
    :pswitch_5
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget-boolean v2, v1, Lcom/framework/starlib/view/FloatLayout;->HPBarSwitch:Z

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget-object v3, v0, Lcom/framework/starlib/view/FloatLayout;->HPBartext:Ljava/lang/String;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget-object v4, v0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeducttext:Ljava/lang/String;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget v5, v0, Lcom/framework/starlib/view/FloatLayout;->HPBarPrecent:I

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget-object v6, v0, Lcom/framework/starlib/view/FloatLayout;->HPBarName:Ljava/lang/String;

    invoke-static/range {v1 .. v6}, Lcom/framework/starlib/view/FloatLayout;->access$100(Lcom/framework/starlib/view/FloatLayout;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 161
    :pswitch_6
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->SetPauseImageStop()V

    goto :goto_0

    .line 158
    :pswitch_7
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->SetPauseImageStart()V

    goto :goto_0

    .line 155
    :pswitch_8
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$000(Lcom/framework/starlib/view/FloatLayout;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 152
    :pswitch_9
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {v0}, Lcom/framework/starlib/view/FloatLayout;->access$000(Lcom/framework/starlib/view/FloatLayout;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 149
    :pswitch_a
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout$1;->this$0:Lcom/framework/starlib/view/FloatLayout;

    const/4 v1, 0x1

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/framework/starlib/view/FloatLayout;->showErrorDialog(ILjava/lang/String;)V

    .line 185
    :goto_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_a
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
