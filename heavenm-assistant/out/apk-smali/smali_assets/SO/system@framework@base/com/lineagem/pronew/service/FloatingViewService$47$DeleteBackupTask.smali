.class Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;
.super Landroid/os/AsyncTask;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$47;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DeleteBackupTask"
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

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$47;)V
    .locals 0

    .line 7061
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Integer;)Ljava/lang/Boolean;
    .locals 7

    const/4 v0, 0x0

    .line 7069
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->CalledElementID:I

    const/4 v1, 0x1

    .line 7070
    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->GamePID:I

    .line 7072
    iget p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->CalledElementID:I

    const v2, 0x7f080296

    if-eq p1, v2, :cond_0

    goto/16 :goto_1

    .line 7075
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v2, 0x7f080350

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->e:Lcom/framework/starlib/control/SpinnerEx;

    .line 7076
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    .line 7077
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "GCww"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "F2YK"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7078
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YKOgQVMDsAMAEKBQ4oDl5VCB4/KTQJExB7OAwnARYZDB1Ifn1hVDg5PgYGWwcNETAcDQxE"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "YjU6BA=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7080
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v5, 0x7f0d006d

    invoke-virtual {v3, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "cw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->WaitYesNoMsgBox(Ljava/lang/String;Z)Z

    move-result p1

    if-ne p1, v1, :cond_3

    .line 7081
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Yz4zCwAGMEc1LRYXHhsLFB18f2IpOSMBDxN7OwAwAQoFDkM="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "e3pg"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 7083
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v0, "Yz4zCwAGMEc1LRYXHhsLFB18f2IpOSMBDxM="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HygjHAgaM0U="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->IsFileExist(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const v2, 0x7f0d0065

    const-string v3, "PiB3RQdUexsBJxQRD0Y+DlFER0MpPngkLCcxHBEtGwREOgsTRllcVmE="

    if-eqz p1, :cond_1

    .line 7085
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7087
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto :goto_0

    .line 7090
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->IsFileExist(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 7091
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->SettingName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 7093
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    goto :goto_0

    .line 7096
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v2, 0x7f0d0068

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 7101
    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 7109
    :cond_3
    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 7061
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->doInBackground([Ljava/lang/Integer;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 7115
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 7116
    iget p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->CalledElementID:I

    const v0, 0x7f080296

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 7118
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v0, 0x7f080350

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->spinner:Landroid/widget/Spinner;

    .line 7119
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$47;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$47;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 7120
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getCount()I

    move-result p1

    if-lez p1, :cond_1

    .line 7121
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->spinner:Landroid/widget/Spinner;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 7061
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$47$DeleteBackupTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
