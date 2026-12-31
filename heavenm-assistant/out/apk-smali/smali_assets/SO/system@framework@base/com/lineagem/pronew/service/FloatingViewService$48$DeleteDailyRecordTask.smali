.class Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;
.super Landroid/os/AsyncTask;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$48;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DeleteDailyRecordTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field SettingName:Ljava/lang/String;

.field e:Lcom/framework/starlib/control/SpinnerEx;

.field spinner:Landroid/widget/Spinner;

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$48;)V
    .locals 0

    .line 7140
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Integer;)Ljava/lang/Boolean;
    .locals 8

    const/4 v0, 0x0

    .line 7148
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->CalledElementID:I

    const/4 v1, 0x1

    .line 7149
    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->GamePID:I

    .line 7151
    iget p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->CalledElementID:I

    const v2, 0x7f0803d4

    if-eq p1, v2, :cond_0

    .line 7173
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 7154
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$48;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v2, 0x7f080350

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->e:Lcom/framework/starlib/control/SpinnerEx;

    .line 7155
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->SettingName:Ljava/lang/String;

    const/4 p1, 0x5

    new-array v2, p1, [Ljava/lang/String;

    const-string v3, "DiwwJQAMHQYDK1sKBQA="

    .line 7157
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v3, "ASwwAQI1MB4AKgEWGQw6Dl9VHFgiJA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v3, 0x2

    const-string v4, "ASQkGwgbOikGLBwGHQxADlxZ"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "AyM7AQ8RBg0SJQcHPwADAhxZXFg="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "Czg+BAUmMR8ENhE3AgQLSVteWw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const-string v3, ""

    :goto_0
    if-ge v0, p1, :cond_2

    .line 7159
    aget-object v4, v2, v0

    .line 7160
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$48;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bp"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->IsFileExist(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 7161
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$48;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bpYg=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "e3pg"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 7162
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$48;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PiB3RRMSdEcWIBYCGQ1BgpaZ15HOALDh2JHjzUo="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7163
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 7167
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$48;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$48;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$48;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v4, 0x7f0d0064

    invoke-virtual {v2, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7169
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 7140
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->doInBackground([Ljava/lang/Integer;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 7179
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 7140
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
