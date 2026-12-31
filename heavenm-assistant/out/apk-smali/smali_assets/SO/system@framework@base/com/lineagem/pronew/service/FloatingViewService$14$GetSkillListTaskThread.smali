.class Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$14;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GetSkillListTaskThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$14;I)V
    .locals 0

    .line 3071
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3072
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$14$GetSkillListTaskThread(Ljava/util/List;)V
    .locals 6

    .line 3100
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x0

    goto/16 :goto_0

    .line 3111
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08058d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3151
    :sswitch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080539

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3181
    :sswitch_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08049d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3117
    :sswitch_3
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080434

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3114
    :sswitch_4
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08042e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3120
    :sswitch_5
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080428

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3220
    :sswitch_6
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803fc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3217
    :sswitch_7
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803fa

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3214
    :sswitch_8
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803f8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3211
    :sswitch_9
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803f6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3123
    :sswitch_a
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0803b6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3133
    :sswitch_b
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0803b7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3136
    :sswitch_c
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080399

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3129
    :sswitch_d
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080339

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3145
    :sswitch_e
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802d3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3148
    :sswitch_f
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802cf

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3139
    :sswitch_10
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802c6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3142
    :sswitch_11
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802c4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3184
    :sswitch_12
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0802bc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3102
    :sswitch_13
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080299

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3206
    :sswitch_14
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08019c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3188
    :sswitch_15
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080196

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3161
    :sswitch_16
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080188

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3164
    :sswitch_17
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080182

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3158
    :sswitch_18
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08017c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3167
    :sswitch_19
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080177

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3171
    :sswitch_1a
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080163

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3191
    :sswitch_1b
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08015c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3177
    :sswitch_1c
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080128

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3174
    :sswitch_1d
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080127

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3200
    :sswitch_1e
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080111

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3203
    :sswitch_1f
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08010e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3194
    :sswitch_20
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080105

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3197
    :sswitch_21
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080103

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3155
    :sswitch_22
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f0800d9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3105
    :sswitch_23
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080073

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3108
    :sswitch_24
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080071

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3126
    :sswitch_25
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08000d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 3229
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_2

    .line 3232
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 3233
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-lez v0, :cond_0

    .line 3235
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    .line 3238
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 3242
    iget v4, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->CalledElementID:I

    const v5, 0x7f0803b9

    .line 3249
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;

    iget-object v4, v4, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->Name:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3250
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 3256
    :cond_0
    iget p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->CalledElementID:I

    const v0, 0x7f020029

    sparse-switch p1, :sswitch_data_1

    .line 3306
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 3292
    :sswitch_26
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02000c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 3270
    :sswitch_27
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 3303
    :sswitch_28
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02000b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 3280
    :sswitch_29
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02002c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 3309
    :goto_2
    array-length v0, p1

    if-ge v2, v0, :cond_1

    .line 3310
    aget-object v0, p1, v2

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 3315
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v0, "HyU4HyIcOwcWITkKGB0="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 3316
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowChooseList(Ljava/util/List;)V

    goto :goto_3

    .line 3319
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v0, "qcXAgMDcveTKrN/H"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f08000e -> :sswitch_25
        0x7f080072 -> :sswitch_24
        0x7f080074 -> :sswitch_23
        0x7f0800da -> :sswitch_22
        0x7f080104 -> :sswitch_21
        0x7f080106 -> :sswitch_20
        0x7f08010f -> :sswitch_1f
        0x7f080112 -> :sswitch_1e
        0x7f080129 -> :sswitch_1d
        0x7f08012a -> :sswitch_1c
        0x7f08015d -> :sswitch_1b
        0x7f080164 -> :sswitch_1a
        0x7f080178 -> :sswitch_19
        0x7f08017d -> :sswitch_18
        0x7f080183 -> :sswitch_17
        0x7f080189 -> :sswitch_16
        0x7f080197 -> :sswitch_15
        0x7f08019d -> :sswitch_14
        0x7f08029a -> :sswitch_13
        0x7f0802bd -> :sswitch_12
        0x7f0802c5 -> :sswitch_11
        0x7f0802c7 -> :sswitch_10
        0x7f0802d0 -> :sswitch_f
        0x7f0802d4 -> :sswitch_e
        0x7f08033a -> :sswitch_d
        0x7f08039a -> :sswitch_c
        0x7f0803b8 -> :sswitch_b
        0x7f0803b9 -> :sswitch_a
        0x7f0803f7 -> :sswitch_9
        0x7f0803f9 -> :sswitch_8
        0x7f0803fb -> :sswitch_7
        0x7f0803fd -> :sswitch_6
        0x7f080429 -> :sswitch_5
        0x7f08042f -> :sswitch_4
        0x7f080435 -> :sswitch_3
        0x7f08049e -> :sswitch_2
        0x7f08053a -> :sswitch_1
        0x7f08058e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x7f08000e -> :sswitch_29
        0x7f080072 -> :sswitch_28
        0x7f080074 -> :sswitch_27
        0x7f0800da -> :sswitch_27
        0x7f080104 -> :sswitch_26
        0x7f080106 -> :sswitch_26
        0x7f08010f -> :sswitch_28
        0x7f080112 -> :sswitch_28
        0x7f080129 -> :sswitch_29
        0x7f08012a -> :sswitch_29
        0x7f08015d -> :sswitch_26
        0x7f080164 -> :sswitch_29
        0x7f080178 -> :sswitch_27
        0x7f08017d -> :sswitch_27
        0x7f080183 -> :sswitch_27
        0x7f080189 -> :sswitch_27
        0x7f080197 -> :sswitch_26
        0x7f08019d -> :sswitch_28
        0x7f08029a -> :sswitch_27
        0x7f0802bd -> :sswitch_26
        0x7f0802c5 -> :sswitch_26
        0x7f0802c7 -> :sswitch_26
        0x7f0802d0 -> :sswitch_28
        0x7f0802d4 -> :sswitch_28
        0x7f08033a -> :sswitch_29
        0x7f08039a -> :sswitch_26
        0x7f0803b8 -> :sswitch_29
        0x7f0803b9 -> :sswitch_29
        0x7f080429 -> :sswitch_27
        0x7f08042f -> :sswitch_27
        0x7f080435 -> :sswitch_27
        0x7f08049e -> :sswitch_26
        0x7f08053a -> :sswitch_28
        0x7f08058e -> :sswitch_27
    .end sparse-switch
.end method

.method public run()V
    .locals 3

    .line 3077
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->GamePID:I

    .line 3078
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3079
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 3082
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v2, "fWFvRFRYYERQ"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 3083
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->GamePID:I

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 3086
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->GamePID:I

    if-eqz v1, :cond_0

    .line 3088
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$14;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$14;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadAllSkill()Ljava/util/List;

    move-result-object v0

    .line 3097
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 3098
    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$14$GetSkillListTaskThread$zuZcvAXhOdQQuDAW3YLN3kMEWPg;

    invoke-direct {v2, p0, v0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$14$GetSkillListTaskThread$zuZcvAXhOdQQuDAW3YLN3kMEWPg;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$14$GetSkillListTaskThread;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
