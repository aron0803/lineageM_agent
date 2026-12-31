.class Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$13;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GetSkillListTaskThread2"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$13;I)V
    .locals 0

    .line 2962
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2963
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$13$GetSkillListTaskThread2(Ljava/util/List;)V
    .locals 5

    .line 2991
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->CalledElementID:I

    const v1, 0x7f080167

    if-eq v0, v1, :cond_1

    const v1, 0x7f080278

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 2994
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080277

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 2997
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080166

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 3006
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_3

    .line 3009
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 3010
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 3012
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 3015
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 3020
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    iget-object v4, v4, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3021
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 3040
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v0, "HyU4HyIcOwcWITkKGB0="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 3041
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowChooseList(Ljava/util/List;)V

    goto :goto_2

    .line 3044
    :cond_3
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v0, "qcXAgMDcveTKrN/H"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_2
    return-void
.end method

.method public run()V
    .locals 3

    .line 2968
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->GamePID:I

    .line 2969
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2970
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2973
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v2, "fWFvRFRYYERQ"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 2974
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->GamePID:I

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 2977
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->GamePID:I

    if-eqz v1, :cond_0

    .line 2979
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$13;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$13;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadONOFFSkill()Ljava/util/List;

    move-result-object v0

    .line 2988
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2989
    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$13$GetSkillListTaskThread2$yqtbZwy0K0SoeF9NguMxlCfjzb8;

    invoke-direct {v2, p0, v0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$13$GetSkillListTaskThread2$yqtbZwy0K0SoeF9NguMxlCfjzb8;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$13$GetSkillListTaskThread2;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
