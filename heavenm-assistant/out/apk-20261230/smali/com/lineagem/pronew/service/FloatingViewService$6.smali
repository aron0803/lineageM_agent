.class Lcom/lineagem/pronew/service/FloatingViewService$6;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->AddButton_OnClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 1147
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1149
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJxEROjwMKRAwDh0aDlxXelAiKTsNEw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "F2YKBw83OAEGLw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 1150
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "ICwuBxQACwELIhkCHwwc"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 1151
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v2, 0x7f0a0022

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    .line 1153
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    const v1, 0x7f08005e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1154
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f080577

    if-eq p1, v1, :cond_2

    const v1, 0x7f080579

    if-eq p1, v1, :cond_1

    const v1, 0x7f08057b

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "pe3PjuHes+HMoen1gvj/gauy26ffpf/FhNrO"

    .line 1167
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1168
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f08057a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    .line 1169
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->TmpSettingJson:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string p1, "pe3PjN7Vs8bUouzhgv/9j5qd15/W"

    .line 1156
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1157
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080578

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    .line 1158
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->TmpSettingJson:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string p1, "pe3PjNrPseP8o/jtjuLbgauy26ffpf/FhNrO"

    .line 1161
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1162
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080576

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    .line 1163
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->TmpSettingJson:Ljava/lang/String;

    .line 1174
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GCAnOwQAIAELIz8QBAdT"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->TmpSettingJson:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 1176
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    .line 1178
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/4 v1, -0x2

    .line 1180
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v1, 0x258

    .line 1181
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x3

    .line 1182
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 1183
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_3

    const/16 v1, 0x7f6

    .line 1184
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    :cond_3
    const/16 v1, 0x7d2

    .line 1186
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_1
    const/16 v1, 0x11

    .line 1188
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v1, 0x1

    .line 1189
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1190
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1192
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    invoke-interface {p1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1194
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    iput-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowPopUpView:Landroid/view/View;

    .line 1195
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSettingAfterFixedms(Landroid/view/View;I)V

    .line 1197
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    const v1, 0x7f08005f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1198
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$6$1;

    invoke-direct {v1, p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$6$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$6;Landroid/view/WindowManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
