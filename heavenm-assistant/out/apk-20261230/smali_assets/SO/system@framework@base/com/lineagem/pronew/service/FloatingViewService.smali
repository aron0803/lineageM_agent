.class public Lcom/lineagem/pronew/service/FloatingViewService;
.super Lcom/framework/starlib/service/FloatMonkService;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;,
        Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;,
        Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;,
        Lcom/lineagem/pronew/service/FloatingViewService$SetupViewTask;,
        Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;,
        Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;,
        Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;,
        Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;,
        Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final NOTIFICATION_ID:I


# instance fields
.field AddFightMapListViewHandler:Landroid/view/View$OnClickListener;

.field AddListViewHandler:Landroid/view/View$OnClickListener;

.field AddListViewHandler_Adv:Landroid/view/View$OnClickListener;

.field AddListViewHandler_Adv2:Landroid/view/View$OnClickListener;

.field AddListViewHandler_EnhanceItem:Landroid/view/View$OnClickListener;

.field AddListViewHandler_MakeItem:Landroid/view/View$OnClickListener;

.field public AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

.field public BOTNowSettingFileName:Ljava/lang/String;

.field public BOTNowSettingFilePath:Ljava/lang/String;

.field public BuffBonusData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;",
            ">;"
        }
    .end annotation
.end field

.field public BuffCardData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;",
            ">;"
        }
    .end annotation
.end field

.field public BuffData:Lorg/json/JSONObject;

.field public ChangeSettinglist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

.field CloudBackUpHandler:Landroid/view/View$OnClickListener;

.field public CombineSkillIconType1:I

.field public CombineSkillOnClickHandler:Landroid/view/View$OnClickListener;

.field public CombineSkillView:Landroid/widget/ImageView;

.field DeleteDailyRecordHandler:Landroid/view/View$OnClickListener;

.field public DeletePathBackUpHandler:Landroid/view/View$OnClickListener;

.field DeleteSettingHandler:Landroid/view/View$OnClickListener;

.field public Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

.field Enhance_mylist:Ljava/util/ArrayList;

.field public EverAuthCard:Ljava/lang/String;

.field final GameGuestDataFileName:Ljava/lang/String;

.field public GameLoginDataFilePath:Ljava/lang/String;

.field public GlobalLayoutInflater:Landroid/view/LayoutInflater;

.field final GuestDataPath:Ljava/lang/String;

.field public HeartBeatTime:I

.field public IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

.field public IsCloudBackUping:Z

.field public IsEquipNow:Z

.field public IsEverAuth:Z

.field public IsEverHideCombineSkillIcon1:Z

.field public IsEverHidemopingIcon:Z

.field public IsGettedDeviceInfo:Z

.field public IsReadDataFinish:Z

.field public IsReadingChangeSetting:Z

.field public IsResponseed:Z

.field public IsScriptStarted:Ljava/lang/Boolean;

.field public IsShowingMsg:Z

.field public IsYesNoReturn:Z

.field public ItemCatageryData:Lorg/json/JSONObject;

.field public ItemGradeData:Lorg/json/JSONObject;

.field public LastExamErrorMsg:Ljava/lang/String;

.field public MakeItemData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;",
            ">;"
        }
    .end annotation
.end field

.field public Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

.field Make_mylist:Ljava/util/ArrayList;

.field public MyPlayerName:Ljava/lang/String;

.field public NeedUseCombineSkill1:I

.field public NowAuthresult:Lcom/fauth/library/entity/AuthResult;

.field NowChooseingEditText:Landroid/widget/EditText;

.field public NowFightViewJson:Ljava/lang/String;

.field public NowPopUpView:Landroid/view/View;

.field public NowShowingViewJson:Landroid/widget/EditText;

.field public Nowalert:Landroid/app/AlertDialog;

.field OnComboBoxClick:Landroid/widget/AdapterView$OnItemSelectedListener;

.field public OnComboBoxClick2:Landroid/view/View$OnClickListener;

.field public OnSetMutiPathClick:Landroid/view/View$OnClickListener;

.field public OpenEnhanceItemSettingHandler:Landroid/view/View$OnClickListener;

.field public OpenHolyStuffAdventureSettingHandler:Landroid/view/View$OnClickListener;

.field public OpenItemSettingHandler:Landroid/view/View$OnClickListener;

.field public OpenMagicAdventureSettingHandler:Landroid/view/View$OnClickListener;

.field public OpenMakeItemSettingHandler:Landroid/view/View$OnClickListener;

.field public PackageName:Ljava/lang/String;

.field public Page0:Landroid/view/View;

.field public Page1:Landroid/view/View;

.field public Page2:Landroid/view/View;

.field public Page3:Landroid/view/View;

.field public Page_Defense:Landroid/view/View;

.field public Page_Enhanceitem:Landroid/view/View;

.field public Page_FightMapSetting:Landroid/view/View;

.field public Page_FightMapSettingheader:Landroid/view/View;

.field public Page_Makeitem:Landroid/view/View;

.field public Page_TimeSet:Landroid/view/View;

.field public Page_accessoryskill1:Landroid/view/View;

.field public Page_accessoryskill2:Landroid/view/View;

.field public Page_backcity:Landroid/view/View;

.field public Page_backcityitem:Landroid/view/View;

.field public Page_other:Landroid/view/View;

.field public Page_other2:Landroid/view/View;

.field public Page_team:Landroid/view/View;

.field public Page_testpage:Landroid/view/View;

.field final PathSettingPath:Ljava/lang/String;

.field public PathSettinglist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public PhoneIMEI:Ljava/lang/String;

.field public PhoneIMSI:Ljava/lang/String;

.field public PhoneScreenX:I

.field public PhoneScreenY:I

.field final PicturePath:Ljava/lang/String;

.field public QuestActionData:Lorg/json/JSONArray;

.field public QuestData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;",
            ">;"
        }
    .end annotation
.end field

.field public ReadGuildHandler:Landroid/view/View$OnClickListener;

.field public ReadItemListHandler:Landroid/view/View$OnClickListener;

.field public ReadObjectHandler:Landroid/view/View$OnClickListener;

.field public ReadOnOffSkillHandlerHandler:Landroid/view/View$OnClickListener;

.field public ReadPlayerHandler:Landroid/view/View$OnClickListener;

.field public ReadSettingHandler:Landroid/view/View$OnClickListener;

.field public ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

.field public RecordPathState:Z

.field public RecordWidth:I

.field public RecordWindowManager:Landroid/view/WindowManager;

.field public RecoverSettinglist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public ResetNewSettingHandler:Landroid/view/View$OnClickListener;

.field public SaveSettingHandler:Landroid/view/View$OnClickListener;

.field public ServerNameData:Lorg/json/JSONObject;

.field final SettingPath:Ljava/lang/String;

.field public ShowCombineSkillLayOut1:Landroid/view/WindowManager$LayoutParams;

.field public ShowContent:Ljava/lang/String;

.field public ShowmopingLayOut:Landroid/view/WindowManager$LayoutParams;

.field public Territories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$TerritoriesClass;",
            ">;"
        }
    .end annotation
.end field

.field public TestPageHandler:Landroid/view/View$OnClickListener;

.field public ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

.field public ThisFloatingView:Landroid/content/Context;

.field public ThisPackageName:Ljava/lang/String;

.field public TmpHeartBeatRetCall:Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;

.field public TmpRetCall:Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;

.field final TmpSavePath:Ljava/lang/String;

.field public TmpSettingJson:Ljava/lang/String;

.field public TmpStr1:Ljava/lang/String;

.field public TmpStr2:Ljava/lang/String;

.field public UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

.field public UseProxy:Z

.field public YesNoReturn:Z

.field private _InterruptingscriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

.field private _scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

.field public adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

.field public adapter_title:Landroid/widget/ListAdapter;

.field public adp1:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public adp2:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public adp6:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

.field adv_mylist:Ljava/util/ArrayList;

.field public authService:Lcom/fauth/library/core/AuthService;

.field public densityDpi:I

.field public fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

.field public fadapter_title:Landroid/widget/ListAdapter;

.field fmylist:Ljava/util/ArrayList;

.field public handler:Landroid/os/Handler;

.field private isAccessoryViewAdded:Z

.field public mopingIconType:I

.field public mopingOnClickHandler:Landroid/view/View$OnClickListener;

.field public mopingView:Landroid/widget/ImageView;

.field mygetItemlist:Ljava/util/ArrayList;

.field mylist:Ljava/util/ArrayList;

.field mysaveitemlist:Ljava/util/ArrayList;

.field public sItemData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;",
            ">;"
        }
    .end annotation
.end field

.field public serverApp:Lcom/fauth/library/core/ServerApp;

.field public 主线数据:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;",
            ">;"
        }
    .end annotation
.end field

.field public 主线道具数据Str:Ljava/lang/String;

.field public 儲存腳本Log开关:Z

.field public 地图数据:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;",
            ">;"
        }
    .end annotation
.end field

.field public 大陆数据:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;",
            ">;"
        }
    .end annotation
.end field

.field public 技能数据:Lorg/json/JSONObject;

.field public 技能数据2:Lorg/json/JSONObject;

.field public 技能数据3:Lorg/json/JSONObject;

.field public 文字数据:Lorg/json/JSONObject;

.field public 文字数据2:Lorg/json/JSONObject;

.field public 文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

.field public 文字数据Str:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 247
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    add-int/lit16 v0, v0, 0x7d0

    sput v0, Lcom/lineagem/pronew/service/FloatingViewService;->NOTIFICATION_ID:I

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 109
    invoke-direct {p0}, Lcom/framework/starlib/service/FloatMonkService;-><init>()V

    const/4 v0, 0x0

    .line 113
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->UseProxy:Z

    .line 115
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpRetCall:Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;

    .line 116
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpHeartBeatRetCall:Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;

    .line 117
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsResponseed:Z

    const-string v1, ""

    .line 118
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->LastExamErrorMsg:Ljava/lang/String;

    const/16 v2, 0x384

    .line 119
    iput v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->HeartBeatTime:I

    .line 122
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->isAccessoryViewAdded:Z

    const/4 v2, 0x0

    .line 126
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    .line 127
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingIconType:I

    .line 129
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->NeedUseCombineSkill1:I

    .line 130
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillIconType1:I

    .line 132
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->儲存腳本Log开关:Z

    .line 133
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->MyPlayerName:Ljava/lang/String;

    .line 135
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    .line 137
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHidemopingIcon:Z

    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    .line 138
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowmopingLayOut:Landroid/view/WindowManager$LayoutParams;

    .line 139
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowCombineSkillLayOut1:Landroid/view/WindowManager$LayoutParams;

    .line 146
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEquipNow:Z

    .line 147
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpSettingJson:Ljava/lang/String;

    const/4 v3, 0x1

    .line 150
    iput-boolean v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsShowingMsg:Z

    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsCloudBackUping:Z

    .line 153
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisPackageName:Ljava/lang/String;

    .line 156
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsScriptStarted:Ljava/lang/Boolean;

    .line 157
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsReadDataFinish:Z

    .line 161
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->大陆数据:Ljava/util/List;

    .line 162
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->地图数据:Ljava/util/List;

    .line 163
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Territories:Ljava/util/List;

    .line 164
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->sItemData:Ljava/util/List;

    .line 165
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->QuestData:Ljava/util/List;

    .line 166
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->主线数据:Ljava/util/List;

    .line 167
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    .line 168
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->BuffBonusData:Ljava/util/List;

    .line 171
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->MakeItemData:Ljava/util/List;

    .line 174
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->主线道具数据Str:Ljava/lang/String;

    .line 175
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowContent:Ljava/lang/String;

    .line 176
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->QuestActionData:Lorg/json/JSONArray;

    .line 178
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Str:Ljava/lang/String;

    .line 179
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据Array:[Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;

    .line 180
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iput-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据:Lorg/json/JSONObject;

    .line 181
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据2:Lorg/json/JSONObject;

    .line 182
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->BuffData:Lorg/json/JSONObject;

    .line 183
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据:Lorg/json/JSONObject;

    .line 184
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据2:Lorg/json/JSONObject;

    .line 185
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据3:Lorg/json/JSONObject;

    .line 187
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ItemGradeData:Lorg/json/JSONObject;

    .line 188
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ItemCatageryData:Lorg/json/JSONObject;

    .line 190
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ServerNameData:Lorg/json/JSONObject;

    .line 193
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpStr1:Ljava/lang/String;

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpStr2:Ljava/lang/String;

    const-string v3, "GSM8Bg4DOg=="

    .line 196
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMSI:Ljava/lang/String;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMEI:Ljava/lang/String;

    const/16 v3, 0x500

    .line 197
    iput v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenX:I

    const/16 v3, 0x2d0

    iput v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenY:I

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->densityDpi:I

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWidth:I

    .line 198
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsGettedDeviceInfo:Z

    .line 199
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordPathState:Z

    .line 200
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverAuth:Z

    .line 202
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsReadingChangeSetting:Z

    .line 204
    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->EverAuthCard:Ljava/lang/String;

    .line 206
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    .line 207
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mylist:Ljava/util/ArrayList;

    .line 208
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adv_mylist:Ljava/util/ArrayList;

    .line 209
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Make_mylist:Ljava/util/ArrayList;

    .line 211
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_mylist:Ljava/util/ArrayList;

    .line 214
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mysaveitemlist:Ljava/util/ArrayList;

    .line 215
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mygetItemlist:Ljava/util/ArrayList;

    .line 224
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 225
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->YesNoReturn:Z

    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsYesNoReturn:Z

    const-string v0, "LyI6RgYVOQkLLRRNBwAAAlNXV1w="

    .line 227
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PackageName:Ljava/lang/String;

    const-string v0, "Yz4zCwAGMEc1LRYXHhsLFB0="

    .line 228
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PicturePath:Ljava/lang/String;

    const-string v0, "Yz4zCwAGMEc1LRYXHhsLFB18f2IpOSMBDxM="

    .line 229
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->SettingPath:Ljava/lang/String;

    const-string v0, "Yz4zCwAGMEeA4NyGy+sjgLuJ14bp"

    .line 230
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettingPath:Ljava/lang/String;

    const-string v0, "Yyk2HABbOAcGJRk="

    .line 232
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpSavePath:Ljava/lang/String;

    const-string v0, "Yz4zCwAGMEc1LRYXHhsLFB18f3Y5KCQcIBc3"

    .line 234
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GuestDataPath:Ljava/lang/String;

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Yyk2HABbMAkRJVo="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Yz4/CRMRMDcVNhAFGEY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GameLoginDataFilePath:Ljava/lang/String;

    const-string v0, "AigjBQAGNgQAF1siHh0GSUpdXg=="

    .line 236
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GameGuestDataFileName:Ljava/lang/String;

    const-string v0, "HB8SLj4nETwxDTskRREDCw=="

    .line 237
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFileName:Ljava/lang/String;

    const-string v0, "Yyk2HABbMAkRJVoABARAC1teV1ArKDpGEQY7BgAzWhADCBwCVm9CQykrJEc="

    .line 238
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->BOTNowSettingFilePath:Ljava/lang/String;

    .line 241
    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Nowalert:Landroid/app/AlertDialog;

    .line 243
    new-instance v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    .line 244
    new-instance v0, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    .line 245
    new-instance v0, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    .line 278
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->handler:Landroid/os/Handler;

    .line 539
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$2;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingOnClickHandler:Landroid/view/View$OnClickListener;

    .line 552
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$3;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$3;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillOnClickHandler:Landroid/view/View$OnClickListener;

    .line 2946
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$13;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$13;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadOnOffSkillHandlerHandler:Landroid/view/View$OnClickListener;

    .line 3055
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$14;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$14;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    .line 3361
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$15;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$15;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    .line 3670
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$16;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$16;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadPlayerHandler:Landroid/view/View$OnClickListener;

    .line 3751
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$17;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$17;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenEnhanceItemSettingHandler:Landroid/view/View$OnClickListener;

    .line 3991
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$18;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$18;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenMakeItemSettingHandler:Landroid/view/View$OnClickListener;

    .line 4317
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$19;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$19;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenMagicAdventureSettingHandler:Landroid/view/View$OnClickListener;

    .line 4543
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$20;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$20;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenHolyStuffAdventureSettingHandler:Landroid/view/View$OnClickListener;

    .line 4768
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$21;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$21;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    .line 5242
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$22;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$22;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    .line 5469
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$23;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$23;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadGuildHandler:Landroid/view/View$OnClickListener;

    .line 5621
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$24;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$24;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->DeletePathBackUpHandler:Landroid/view/View$OnClickListener;

    .line 5880
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$29;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$29;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddFightMapListViewHandler:Landroid/view/View$OnClickListener;

    .line 5973
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$30;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$30;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler_EnhanceItem:Landroid/view/View$OnClickListener;

    .line 6021
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$31;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$31;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler_MakeItem:Landroid/view/View$OnClickListener;

    .line 6066
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$32;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$32;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler_Adv:Landroid/view/View$OnClickListener;

    .line 6119
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$33;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$33;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler_Adv2:Landroid/view/View$OnClickListener;

    .line 6172
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$34;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$34;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler:Landroid/view/View$OnClickListener;

    .line 6221
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$35;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$35;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    .line 6344
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$36;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$36;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick:Landroid/widget/AdapterView$OnItemSelectedListener;

    .line 6365
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$37;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$37;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnSetMutiPathClick:Landroid/view/View$OnClickListener;

    .line 6770
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$45;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$45;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->SaveSettingHandler:Landroid/view/View$OnClickListener;

    .line 6850
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$46;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$46;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSettingHandler:Landroid/view/View$OnClickListener;

    .line 7058
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$47;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$47;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->DeleteSettingHandler:Landroid/view/View$OnClickListener;

    .line 7137
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$48;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$48;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->DeleteDailyRecordHandler:Landroid/view/View$OnClickListener;

    .line 7197
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$49;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$49;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TestPageHandler:Landroid/view/View$OnClickListener;

    .line 7384
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$50;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$50;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CloudBackUpHandler:Landroid/view/View$OnClickListener;

    .line 8219
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$52;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$52;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ResetNewSettingHandler:Landroid/view/View$OnClickListener;

    .line 8305
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$53;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$53;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    return-void
.end method

.method private GetCombineSkillLayOut()Landroid/view/WindowManager$LayoutParams;
    .locals 5

    .line 450
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowCombineSkillLayOut1:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 451
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowCombineSkillLayOut1:Landroid/view/WindowManager$LayoutParams;

    .line 453
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowCombineSkillLayOut1:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 455
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 456
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 v1, 0x8

    .line 457
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, -0x3

    .line 458
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 460
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    const/16 v1, 0x7f6

    .line 461
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    .line 462
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_2

    const/4 v1, 0x2

    .line 463
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    .line 464
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/16 v3, 0x7d2

    if-lt v1, v2, :cond_3

    .line 465
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    .line 467
    :cond_3
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 468
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v4, "LSMzGg4dMEYVIQcOAhodDl1eHGIVHgMtLCsVJCAWITw8ICAjfWc="

    .line 469
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_5

    .line 471
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    :cond_5
    const/16 v1, 0x7d5

    .line 473
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_1
    const/16 v1, 0x33

    .line 477
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 478
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 480
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 481
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 482
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v1, 0x177

    .line 484
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/16 v1, 0x23f

    .line 485
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v1, "DyI6CggaMTsOLRkP"

    .line 488
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private GetMoPingLayOut()Landroid/view/WindowManager$LayoutParams;
    .locals 5

    .line 496
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowmopingLayOut:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 497
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowmopingLayOut:Landroid/view/WindowManager$LayoutParams;

    .line 499
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ShowmopingLayOut:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 501
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 502
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 v1, 0x8

    .line 503
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, -0x3

    .line 504
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 506
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    const/16 v1, 0x7f6

    .line 507
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    .line 508
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_2

    const/4 v1, 0x2

    .line 509
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    .line 510
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/16 v3, 0x7d2

    if-lt v1, v2, :cond_3

    .line 511
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    .line 513
    :cond_3
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 514
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v4, "LSMzGg4dMEYVIQcOAhodDl1eHGIVHgMtLCsVJCAWITw8ICAjfWc="

    .line 515
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_5

    .line 517
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    :cond_5
    const/16 v1, 0x7d5

    .line 519
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_1
    const/16 v1, 0x33

    .line 523
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 524
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 526
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 527
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 528
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 530
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/16 v1, 0x203

    .line 531
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v1, "ISInAQ8T"

    .line 534
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private ReadSetting(Landroid/view/View;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_5

    .line 6660
    instance-of v0, p1, Lcom/framework/starlib/control/CheckBoxEx;

    if-eqz v0, :cond_1

    .line 6661
    check-cast p1, Lcom/framework/starlib/control/CheckBoxEx;

    .line 6663
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 6664
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 6665
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6666
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "DyUyCwo2OxA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6667
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 6668
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_0

    .line 6677
    :cond_1
    instance-of v0, p1, Lcom/framework/starlib/control/EditTextEx;

    if-eqz v0, :cond_3

    .line 6678
    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 6681
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 6682
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "qenQjNrJvMbbodv5jvnjgJWA"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 6683
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 6684
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6685
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "CSk+HDURLBw="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6686
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 6687
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 6695
    :cond_3
    instance-of v0, p1, Lcom/framework/starlib/control/SpinnerEx;

    if-eqz v0, :cond_5

    .line 6696
    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 6698
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 6699
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "qsz1jcX5sczioM7ej9TjgI+e"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "pMr9jerhseDiovr4js3pg4mN16HB"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 6700
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 6701
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 6702
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "DyI6Cg42OxA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 6703
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->CLng(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 6704
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->CLng(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/framework/starlib/control/SpinnerEx;->setSelection(I)V

    .line 6705
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->CLng(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putInt(Ljava/lang/String;I)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method private ReformFightMapSettingList()V
    .locals 19

    move-object/from16 v0, p0

    .line 5791
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v2, 0x7f080020

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 5792
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v4, 0x7f080023

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ListView;

    .line 5794
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 5795
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const-string v5, "ACQkHCIbOB0IKkQ="

    .line 5797
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "q9nIjvT8"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "ACQkHCIbOB0IKkc="

    .line 5798
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "qdHnjf3ivcn7oevo"

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v8, "ACQkHCIbOB0IKkY="

    .line 5799
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "qdHnjf3i"

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v9, "ACQkHCIbOB0IKkE="

    .line 5800
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "pdvcjcb/svHnrePw"

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v11, "ACQkHCIbOB0IKkA="

    .line 5801
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "q/jHjvzrsvHnrePw"

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v12, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v12, "ACQkHCIbOB0IKk0="

    .line 5802
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "qtTVgffn"

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v13, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v13, "ACQkHCIbOB0IKkw="

    .line 5803
    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v14, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v10, "ACQkHCIbOB0IKkRT"

    .line 5804
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v14, "qtryjv3r"

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v10, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v10, "Kg44BBQZOj0VFBoQ"

    .line 5805
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, ""

    invoke-virtual {v4, v14, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5807
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5810
    :try_start_0
    new-instance v14, Landroid/widget/SimpleAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v16

    const v17, 0x7f0a0026

    const/16 v4, 0x8

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v18, 0x0

    aput-object v5, v2, v18

    invoke-static {v13}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v13, 0x1

    aput-object v5, v2, v13

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x2

    aput-object v5, v2, v7

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x3

    aput-object v5, v2, v8

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x4

    aput-object v5, v2, v9

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x5

    aput-object v5, v2, v11

    const/4 v5, 0x6

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v2, v5

    const/4 v5, 0x7

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v2, v5

    new-array v10, v4, [I

    const v4, 0x7f0800eb

    aput v4, v10, v18

    const v4, 0x7f0800f3

    aput v4, v10, v13

    const v4, 0x7f0800ec

    aput v4, v10, v7

    const v4, 0x7f0800ed

    aput v4, v10, v8

    const v4, 0x7f0800ee

    aput v4, v10, v9

    const v4, 0x7f0800ef

    aput v4, v10, v11

    const/4 v4, 0x6

    const v5, 0x7f0800f2

    aput v5, v10, v4

    const/4 v4, 0x7

    const v5, 0x7f0800de

    aput v5, v10, v4

    move-object v4, v14

    move-object/from16 v5, v16

    move/from16 v7, v17

    move-object v8, v2

    move-object v9, v10

    invoke-direct/range {v4 .. v9}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    iput-object v14, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter_title:Landroid/widget/ListAdapter;

    .line 5813
    invoke-virtual {v3, v14}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    const-string v2, "Yyk2HABbOAcGJRlMJyQ+FV12W1YkORoJEScxHBEtGwRFEQML"

    .line 5818
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "e3pg"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 5819
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    if-nez v2, :cond_0

    .line 5822
    iput-object v15, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    .line 5826
    :cond_0
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 5827
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v3, 0x7f080020

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 5828
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "BTkyBSIbOB0IKkQ="

    .line 5829
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "fQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKkc="

    .line 5830
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "qcPIjf3Esub+otz8"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKkY="

    .line 5831
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKkE="

    .line 5832
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "fH1tWFE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKkA="

    .line 5833
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKk0="

    .line 5834
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "fH1tWFFUeUhVdE9TWw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKkI="

    .line 5835
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKkw="

    .line 5836
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ZKjZ94To5I7r35PK9EBkgryv1638q9nzh93L"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "BTkyBSIbOB0IKkRT"

    .line 5837
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "qPXXRIXO2ESB/PxPjvL1S9aKph2pyPpEh+Px"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5839
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5841
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    .line 5847
    :cond_1
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    new-instance v4, Lcom/lineagem/pronew/service/FloatingViewService$28;

    invoke-direct {v4, v0}, Lcom/lineagem/pronew/service/FloatingViewService$28;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v4}, Lcom/lineagem/pronew/service/FloatingViewService$28;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    iput-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    .line 5848
    new-instance v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;-><init>(Landroid/content/Context;Ljava/util/List;Landroid/view/WindowManager;Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    .line 5852
    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020059

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 5855
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v4, 0x7f080372

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    if-nez v2, :cond_2

    .line 5859
    filled-new-array {v15}, [Ljava/lang/String;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_3

    .line 5862
    new-instance v4, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f0a0055

    invoke-direct {v4, v5, v6, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 5863
    invoke-virtual {v4, v6}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 5864
    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const-string v2, "F2YK"

    .line 5865
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "F2YKGxEdOgYANlsQDh0vA1NARlQ+"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 5870
    :cond_3
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    .line 5871
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ListViewPage:Landroid/view/View;

    .line 5872
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iput-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const/4 v2, 0x0

    .line 5873
    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 5874
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 5875
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic access$000(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 109
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformFightMapSettingList()V

    return-void
.end method

.method static synthetic access$100(Lcom/lineagem/pronew/service/FloatingViewService;Landroid/view/View;Ljava/util/List;)V
    .locals 0

    .line 109
    invoke-direct {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSetting(Landroid/view/View;Ljava/util/List;)V

    return-void
.end method

.method private getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 6615
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 6616
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6617
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 6620
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6622
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    .line 6623
    :goto_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 6625
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 6627
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 6628
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6629
    invoke-direct {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 6631
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private startMyOwnForeground()V
    .locals 4

    const-string v0, "LyI6Rg0dOg0EIxAORRkcCFxVRQ=="

    .line 2042
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ATR3KgAXPw8XKwAND0k9AkBGW1Ip"

    .line 2043
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2044
    new-instance v2, Landroid/app/NotificationChannel;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const v1, -0xffff01

    .line 2045
    invoke-virtual {v2, v1}, Landroid/app/NotificationChannel;->setLightColor(I)V

    .line 2046
    invoke-virtual {v2, v3}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    const-string v1, "IiIjAQcdNwkRLRoN"

    .line 2047
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 2049
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 2051
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {v1, p0, v0}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 2052
    invoke-virtual {v1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const v1, 0x7f0b0008

    .line 2053
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v1, "DT0nSAgHdBoQKhsKBQ5ODlwQUFAvJjAaDgE6DA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2054
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x5

    .line 2055
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v1, "PyglHggXMQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2056
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 2057
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 2058
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x2

    if-lt v1, v2, :cond_0

    const/16 v1, 0x20

    .line 2059
    invoke-virtual {p0, v3, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->startForeground(ILandroid/app/Notification;I)V

    .line 2063
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 2064
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->setupPendingProjection()V

    goto :goto_0

    .line 2067
    :cond_0
    invoke-virtual {p0, v3, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->startForeground(ILandroid/app/Notification;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public Abs(D)D
    .locals 0

    .line 8046
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public AddBlackGuildList(Ljava/lang/String;)V
    .locals 1

    .line 681
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpStr2:Ljava/lang/String;

    .line 682
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 683
    new-instance v0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$7EwXFxxTDrx5p2ZDDxNKp1YJdtU;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$7EwXFxxTDrx5p2ZDDxNKp1YJdtU;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public AddBlackPlayerList(Ljava/lang/String;)V
    .locals 1

    .line 670
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpStr1:Ljava/lang/String;

    .line 671
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 672
    new-instance v0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$FdwTL-qVXBoVZLW1Ob8ItXgna-U;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$FdwTL-qVXBoVZLW1Ob8ItXgna-U;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public AddButton_OnClick()V
    .locals 5

    .line 1144
    iput-object p0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    .line 1147
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$6;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$6;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 1209
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$7;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$7;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 1370
    new-instance v2, Lcom/lineagem/pronew/service/FloatingViewService$8;

    invoke-direct {v2, p0}, Lcom/lineagem/pronew/service/FloatingViewService$8;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 1431
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v4, 0x7f080359

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 1432
    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1433
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v4, 0x7f08035a

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 1434
    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1438
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v3, 0x7f0802fb

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1439
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->SaveSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1440
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v3, 0x7f080352

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1441
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1442
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v3, 0x7f080299

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1443
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->DeleteSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1444
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v3, 0x7f0803d8

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1445
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->DeleteDailyRecordHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1448
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v3, 0x7f080276

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1449
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CloudBackUpHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1450
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v3, 0x7f0804b0

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1451
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CloudBackUpHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1454
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f0804c0

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1455
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1456
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f080300

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1457
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1458
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f0802e5

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1459
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1461
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f080451

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1462
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1463
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f080455

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1464
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1465
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f08027f

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1466
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1467
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f08036e

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1468
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1470
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f08059f

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1471
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenMagicAdventureSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1473
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f080418

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1474
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenHolyStuffAdventureSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1477
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f08046d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1478
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenMakeItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1480
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f080462

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1481
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenMakeItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1483
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v3, 0x7f080460

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1484
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OpenEnhanceItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1489
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f0804af

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1490
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadPlayerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1492
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f080579

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1493
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1494
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f080577

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1495
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1496
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f08057b

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 1497
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1499
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v2, 0x7f0803b0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1500
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ResetNewSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1502
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v2, 0x7f080557

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1503
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1506
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080235

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1507
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1509
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1510
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1511
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803e5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1512
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1513
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0805aa

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1514
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1515
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08033f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1516
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1519
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080270

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1520
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1521
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080224

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1522
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1523
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0802bc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1524
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1528
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0802b1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1529
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1530
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v1, 0x7f080281

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1531
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1532
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f08036b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1533
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1535
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0802ec

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1536
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1537
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080367

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1538
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1539
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08021f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1540
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1546
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08041e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1547
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1548
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080420

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1549
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1550
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080263

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1551
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1552
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080264

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1553
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1555
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08058b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1556
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1557
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08058f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1558
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1559
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08058d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1560
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1563
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080594

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1564
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1565
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080433

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1566
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1567
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080439

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1568
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1569
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08042d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1570
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1571
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08033d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1572
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1574
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080278

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1575
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadOnOffSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1579
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0803bd

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1580
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1581
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0803bc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1582
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1584
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08000e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1585
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1587
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803fb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1588
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1589
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803fd

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1590
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1591
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803ff

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1592
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1593
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080401

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1594
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1597
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08039e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1598
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1599
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802ca

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1600
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1601
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802c8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1602
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1603
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802d7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1604
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1605
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802d3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1606
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1607
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080540

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1608
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1610
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0804a2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1611
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1612
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0802c0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1613
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1616
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08049f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 1617
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$9;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$9;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 1637
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f08029d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1638
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1639
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080074

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1640
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1641
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080072

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1642
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1645
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->TransferOldSetting()V

    .line 1648
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080237

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1649
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadGuildHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1650
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803af

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1651
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadGuildHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1653
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f08022a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1654
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1655
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080227

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1656
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1657
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080493

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1658
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1659
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f0803d3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1660
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1663
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080494

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1664
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1665
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f0803d4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1666
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1669
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08026f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1670
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1671
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080223

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1672
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1673
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080366

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1674
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1675
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0802eb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1676
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1677
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08021e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1678
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1681
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08026d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1682
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1683
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080221

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1684
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1685
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0802e9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1686
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1687
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080364

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1688
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1689
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08021c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1690
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1693
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080236

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1694
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1695
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f080234

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1696
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1697
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0802e3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1698
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1699
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0805a7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1700
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1701
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803ae

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1702
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1703
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1704
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x0

    .line 1707
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddPathSettingList(Landroid/widget/Spinner;)V

    .line 1708
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v2, 0x7f080393

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 1709
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1710
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v2, 0x7f080241

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 1711
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1714
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 1715
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080312

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1716
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1717
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080313

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1718
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1719
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080314

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1720
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1721
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080315

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1722
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1723
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other2:Landroid/view/View;

    const v1, 0x7f08054d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1724
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1729
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f08028a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1730
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1731
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f08028c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1732
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1733
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f08028d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1734
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1737
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080290

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1738
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1739
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080292

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1740
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1741
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080293

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1742
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1746
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0803dd

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1747
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1749
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f08029a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1750
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->DeletePathBackUpHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public AddComboBoxList()V
    .locals 2

    .line 1072
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v1, 0x7f080353

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 1073
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    return-void
.end method

.method public AddPathSettingList(Landroid/widget/Spinner;)V
    .locals 6

    const-string v0, "CiQ7DRI="

    .line 7939
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKKQUQBg0GKwMGGToLE0ZZXFYAJCQcQQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7941
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettingPath:Ljava/lang/String;

    const-string v1, "Yz4zCwAGMEc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 7942
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettingPath:Ljava/lang/String;

    const-string v1, "e3pg"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 7943
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    .line 7945
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettingPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7946
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 7949
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_3

    const/4 v0, 0x0

    .line 7953
    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 7954
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HCwjAEw="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v4, -0x1

    if-le v2, v4, :cond_1

    .line 7955
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    aget-object v4, v1, v0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, ""

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 7956
    :cond_1
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HCwjAA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-le v2, v4, :cond_2

    .line 7957
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    aget-object v3, v1, v0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    .line 7963
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090003

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PathSettinglist:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adp2:Landroid/widget/ArrayAdapter;

    .line 7964
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    :cond_4
    return-void
.end method

.method public AddRecoverSettingList(Landroid/widget/Spinner;)V
    .locals 7

    const-string v0, "CiQ7DRI="

    .line 7343
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKKQUQBg0GKwMGGToLE0ZZXFYAJCQcQQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "KCwjCU4YOwsEKA=="

    .line 7347
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "e3pg"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Yz4zCwAGMEc1LRYXHhsLFA=="

    .line 7348
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Yz4zCwAGMEc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Yz4zCwAGMEcpCSUxJA=="

    .line 7349
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 7350
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->SettingPath:Ljava/lang/String;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PicturePath:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 7354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    .line 7356
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->SettingPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7357
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 7360
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_3

    const/4 v0, 0x0

    .line 7364
    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_3

    const-string v2, "CiE4CRUdOg82IQcVAgoL"

    .line 7365
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YKOgQXOx4ANgxDLQACAnxRX1R2"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v1, v0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 7366
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HygjHAgaM0U="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v4, -0x1

    if-le v2, v4, :cond_2

    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v5, "YjU6BA=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-le v2, v4, :cond_2

    .line 7367
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {p0, v2, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->Right(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, ""

    if-eqz v2, :cond_1

    .line 7368
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    aget-object v6, v1, v0

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 7370
    :cond_1
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    aget-object v5, v1, v0

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_3
    if-eqz p1, :cond_4

    .line 7378
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090003

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecoverSettinglist:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adp1:Landroid/widget/ArrayAdapter;

    .line 7379
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    :cond_4
    return-void
.end method

.method public ByteArrToStr([B)Ljava/lang/String;
    .locals 2

    .line 2854
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "GRkRRVk="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 2857
    :catch_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    return-object v0
.end method

.method public CLNG(Ljava/lang/String;)I
    .locals 0

    .line 2128
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public CLng(Ljava/lang/String;)I
    .locals 0

    .line 6732
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public CSTR(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 2891
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 2892
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2893
    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 2894
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->CStr(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2895
    :cond_1
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_2

    .line 2896
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2897
    :cond_2
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    .line 2898
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2899
    :cond_3
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 2900
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_4
    const-string p1, ""

    return-object p1
.end method

.method public CStr(I)Ljava/lang/String;
    .locals 0

    .line 2907
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ChangeSettingByScript(Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x1

    .line 8068
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsReadingChangeSetting:Z

    .line 8070
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8072
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "GCww"

    .line 8082
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YK"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 8083
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKOgQVMDsAMAEKBQ4oDl5VCB4/KTQJExB7OAwnARYZDB1Ifn1hVDg5PgYGWwcNETAcDQxE"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "YjU6BA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 8088
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v2, 0x7f080588

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/EditTextEx;

    .line 8089
    invoke-virtual {v1}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 8093
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Yz4zCwAGMEc1LRYXHhsLFB18f2IpOSMBDxN7OwAwAQoFDkM="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "e3pg"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 8094
    new-instance v4, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 8095
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 8097
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "bix1UkM="

    .line 8098
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v0, v3, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_0

    const-string v5, "bi91UkM="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v0, v3, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_0

    const-string v7, "bi51UkM="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v0, v3, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_0

    .line 8099
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v8, "bgM2BQRWbko="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v3, v4, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 8100
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "bhkuGARWbko="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 8101
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "bhs2BBQRdlJH"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 8103
    :cond_0
    new-instance v4, Lcom/lineagem/pronew/service/FloatingViewService$51;

    invoke-direct {v4, p0}, Lcom/lineagem/pronew/service/FloatingViewService$51;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v4}, Lcom/lineagem/pronew/service/FloatingViewService$51;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    const/4 v5, 0x0

    .line 8106
    :try_start_0
    new-instance v7, Lcom/google/gson/Gson;

    invoke-direct {v7}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v7, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 8108
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v7, 0x7f0802ef

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    .line 8109
    invoke-virtual {v4, v5}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 8110
    invoke-virtual {v4}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lcom/framework/starlib/SettingPreference;->putBoolean(Ljava/lang/String;Z)V

    .line 8112
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v7, 0x7f08035c

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    .line 8113
    invoke-virtual {v4, v5}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 8115
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetAllControl()Ljava/util/List;

    move-result-object v4

    .line 8117
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 8118
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    .line 8119
    invoke-direct {p0, v8, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSetting(Landroid/view/View;Ljava/util/List;)V

    goto :goto_0

    .line 8123
    :cond_2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    .line 8124
    iget-object v7, v4, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v8, "AiIgLggTPBwzLRAUIRoBCQ=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 8125
    iget-object v7, v4, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    const-string v8, "Bj44Bg=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 8126
    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    iput-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    const-string v4, "AiIgLggTPBwzLRAUIRoBCXxfRXclKj8cNx0xHy83Gg0="

    .line 8127
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const-string v3, "Yyk2HABbOAcGJRlMJyQ+FV12W1YkORoJEScxHBEtGwRFEQML"

    .line 8131
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 8132
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v4, "Yyk2HABbOAcGJRlM"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "AAAHGg4yPQ8NMDgCGzoLE0ZZXFZiNToE"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    invoke-virtual {v3, v4, v6, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 8134
    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 8135
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v4, 0x7f080353

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    .line 8136
    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->AddRecoverSettingList(Landroid/widget/Spinner;)V

    .line 8139
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v4, 0x7f0802fc

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 8140
    invoke-virtual {v3, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 8141
    invoke-virtual {v3}, Landroid/widget/EditText;->requestFocus()Z

    .line 8145
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 8146
    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 8147
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 8150
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformFightMapSettingList()V

    .line 8151
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->TransferOldSetting()V

    .line 8153
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->RefreshViewPagerView()V

    .line 8155
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f0d005d

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "dg=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 8157
    :catch_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "qsz1jd/dvMDIodv5js3fgaenCA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YKX844jz2Y7z9JDn2YzD/9eyq9X38L/AzJH68g=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 8163
    :goto_2
    iput-boolean v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsReadingChangeSetting:Z

    :cond_5
    return-void
.end method

.method public CheckAndMakeFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 8003
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 8004
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "e3pg"

    .line 8007
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    .line 8010
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Pzh3RQJUcwUOIBwRSw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "aw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 8012
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->ChmodEx(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public CheckFightMapSetting()V
    .locals 5

    .line 5764
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    if-eqz v0, :cond_3

    const-string v0, "KiwzCREAMRo="

    .line 5765
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 5766
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    if-eqz v0, :cond_3

    const-string v0, "KiwzCREAMRpLKTwXDgQiDkFE"

    .line 5767
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 5768
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_2

    .line 5769
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "KiwzCREAMRpLKTwXDgQiDkFEDw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 5770
    :goto_0
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 5771
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 5772
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "BTkyBSIbOB0IKkQ="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 5773
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v0

    :cond_2
    if-nez v1, :cond_3

    const-string v0, "ZKjzwYTU1iWCzcyG3MxHgYGY1LXDd7PVwZLIwoPY/IvDxIvJqBAdEarR/Y79/bP8+qLg64/S1YOPpdS/16v+94jPyklE"

    .line 5781
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    .line 5782
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1388

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowMessageAfterms(Ljava/lang/String;I)V

    :cond_3
    return-void
.end method

.method public CheckIsNum(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string v1, ""

    if-eq p1, v1, :cond_0

    const-string v1, "fX9kXFRCY1BcdA=="

    .line 2321
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    return v2

    :cond_0
    return v0
.end method

.method public ChmodEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 8016
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LyU6BwVU"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public ControlToElementClass(Landroid/view/View;)Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;
    .locals 2

    .line 6637
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 6638
    instance-of v1, p1, Lcom/framework/starlib/control/CheckBoxEx;

    if-eqz v1, :cond_0

    .line 6639
    check-cast p1, Lcom/framework/starlib/control/CheckBoxEx;

    .line 6640
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v1, "DyUyCwo2OxA="

    .line 6641
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    .line 6642
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    goto :goto_0

    .line 6643
    :cond_0
    instance-of v1, p1, Lcom/framework/starlib/control/EditTextEx;

    if-eqz v1, :cond_1

    .line 6644
    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 6645
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v1, "CSk+HDURLBw="

    .line 6646
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    .line 6647
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    goto :goto_0

    .line 6648
    :cond_1
    instance-of v1, p1, Lcom/framework/starlib/control/SpinnerEx;

    if-eqz v1, :cond_2

    .line 6649
    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 6650
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v1, "DyI6Cg42OxA="

    .line 6651
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    .line 6652
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    :cond_2
    :goto_0
    return-object v0
.end method

.method public Execute(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 8022
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8023
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 8024
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const-string p1, ""

    .line 6721
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 6722
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "YA=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 6724
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    return-object p2
.end method

.method public GetAllControl()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation

    .line 6741
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6744
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6745
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6746
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6747
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6748
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_team:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6749
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6750
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6751
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6752
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other2:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6753
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6757
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6758
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6759
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6760
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6761
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6762
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6763
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 6764
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public GetArrayListByDungeonName(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 968
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "qffCjs7gsv7Kov7qjf/B"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "pMTpjs7gvMPbo+7ljvXe"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "pMTpjszksNDkoertjsnP"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "pe//jv3csNHuoertjvXegKmT"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "qvz2jt71s834o9Psj9Dlgq6A"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "pM/4j+jNsffroenTjPLN"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "pcztjd7ssNHuocbV"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "pOXPjufCsNHuocbV"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "pOzKj8v1sNHuodT3"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "q87fj+XEstnFodT7"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "qvnsjerhsfTVo+7A"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "qtn4geT5sNHuodT3"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "qtfAjdzFs837otvc"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "qsbcjsLwsNHuoenT"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "qen1gczssNHuocbV"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "qen1jdjPsNHuocbV"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "qc/ljuTWsNHuodT3"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "qPL2jd7BsNHuodT3"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_12
    const-string v2, "qPXXgOnYsfTVo+7A"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "qdLUjvfbseXEosH4jf/B"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "pPz2j+jtscnx"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "qvjggNL+sdvT"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "peDDjvb7sNHuoenTjuDBga6c"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_17
    const-string v0, "qcLzjNrXs9rbrejrjsv9gJuE"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_18
    const-string v0, "qcLzjNrXsd/NoM/Zjsv9gJuE"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_19
    const-string v0, "qvXpjtP4s/LhocLLg/bVgYau1Zj4"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x1b

    goto :goto_1

    :sswitch_1a
    const-string v0, "qsLHjezVs+DbodrZgvDM"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x10

    goto :goto_1

    :sswitch_1b
    const-string v0, "qsbejvfbscnxocLXjtfZ"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_1c
    const-string v0, "qPfJj+jNvPDIovrzjf/B"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0x18

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    .line 1054
    :pswitch_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020053

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1051
    :pswitch_1
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020037

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1048
    :pswitch_2
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020038

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1045
    :pswitch_3
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020034

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1042
    :pswitch_4
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020001

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1039
    :pswitch_5
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020005

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1036
    :pswitch_6
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020017

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1033
    :pswitch_7
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02004a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1030
    :pswitch_8
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02004f

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1027
    :pswitch_9
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020029

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1024
    :pswitch_a
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020014

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1021
    :pswitch_b
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020035

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1018
    :pswitch_c
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020027

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1015
    :pswitch_d
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020057

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1012
    :pswitch_e
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02005d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1009
    :pswitch_f
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020045

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1006
    :pswitch_10
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020033

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1003
    :pswitch_11
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02001e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 1000
    :pswitch_12
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02004c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 997
    :pswitch_13
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02005f

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 994
    :pswitch_14
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020024

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_2

    .line 991
    :pswitch_15
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02002e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 988
    :pswitch_16
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020054

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 985
    :pswitch_17
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020007

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 982
    :pswitch_18
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02000d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 979
    :pswitch_19
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02000e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 976
    :pswitch_1a
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020016

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 973
    :pswitch_1b
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020025

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 970
    :pswitch_1c
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02001d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    :goto_2
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7616b6af -> :sswitch_1c
        -0x605fce2f -> :sswitch_1b
        -0x59d68acb -> :sswitch_1a
        -0x55a87961 -> :sswitch_19
        -0x5528aa6e -> :sswitch_18
        -0x4613e3f6 -> :sswitch_17
        -0x31ed08e3 -> :sswitch_16
        0x1ac5523 -> :sswitch_15
        0x21d293c -> :sswitch_14
        0x4386149 -> :sswitch_13
        0x25689edf -> :sswitch_12
        0x25c1a29d -> :sswitch_11
        0x2625fe59 -> :sswitch_10
        0x29f0ff64 -> :sswitch_f
        0x2ad57901 -> :sswitch_e
        0x2e7bbf5e -> :sswitch_d
        0x3017e35b -> :sswitch_c
        0x302a1de7 -> :sswitch_b
        0x32e93c2d -> :sswitch_a
        0x34fad760 -> :sswitch_9
        0x3fd2702d -> :sswitch_8
        0x403ec329 -> :sswitch_7
        0x431e8729 -> :sswitch_6
        0x4ac08217 -> :sswitch_5
        0x50b72117 -> :sswitch_4
        0x51e0cf56 -> :sswitch_3
        0x60d6f202 -> :sswitch_2
        0x61fba3d2 -> :sswitch_1
        0x676331b6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public GetMyOOmAdjLv(I)I
    .locals 2

    .line 1081
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LywjSE4EJgcGaw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YyI4BT4VMAI="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 1083
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 1084
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->CLNG(Ljava/lang/String;)I

    move-result v1

    :cond_0
    return v1
.end method

.method public GetMyVersionFullName()Ljava/lang/String;
    .locals 3

    .line 953
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 954
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 958
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 959
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 962
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public GetMyVersionName()Ljava/lang/String;
    .locals 4

    .line 939
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 940
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 944
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 945
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 946
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x8

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Ew=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xe

    const/16 v3, 0x11

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 948
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public GetNumStr(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 2305
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->Len(Ljava/lang/String;)I

    move-result v0

    const-string v1, ""

    if-gt p2, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->Len(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 2306
    :goto_0
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->Len(Ljava/lang/String;)I

    move-result v0

    if-gt p2, v0, :cond_0

    const/4 v0, 0x1

    .line 2307
    invoke-static {p1, p2, v0}, Lcom/framework/starlib/core/ScreenService;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckIsNum(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2308
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2, v0}, Lcom/framework/starlib/core/ScreenService;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public HideMoping()V
    .locals 2

    .line 648
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 649
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$2lUrREoYO6_P1l5dgNPWW6DiH7s;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$2lUrREoYO6_P1l5dgNPWW6DiH7s;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 8054
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-gt p1, v1, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    if-lez p1, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 8057
    invoke-virtual {p2, p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public IndividualDefenseSettingHandle()V
    .locals 2

    .line 2917
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->RefreshShowIndividualDefenseSetting()V

    const-string v0, "HigxGgQHPDsNKwIqBQ0HEVtUR1AgCTIOBBonDTYhARcCBwk="

    .line 2919
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2922
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f0803e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/CheckBoxEx;

    .line 2923
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$12;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$12;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Lcom/framework/starlib/control/CheckBoxEx;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public IsFileExist(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 4

    .line 8032
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ID53"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "bDF3DxMRJEhC"

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "aw=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 8033
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 8034
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 8035
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 8036
    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-le v2, v3, :cond_0

    const-string v1, "BT4RAQ0RERAMNwE="

    .line 8037
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "KTU+GxU="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    goto :goto_0

    .line 8043
    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public Left(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 2147
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    const/4 v0, 0x0

    .line 2148
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public Len(Ljava/lang/String;)I
    .locals 0

    .line 2911
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public LogD(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public NewgetProcessID(Ljava/lang/String;)I
    .locals 6

    .line 1099
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "aGo="

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x1a

    if-lt v0, v4, :cond_0

    new-array v0, v2, [Ljava/lang/String;

    .line 1100
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PD53RSBUKEgCNhATS04="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-array v0, v2, [Ljava/lang/String;

    .line 1102
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PD53FEETJg0VZFI="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    .line 1104
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1105
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "ED58"

    .line 1106
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1107
    array-length v0, p1

    const/4 v1, 0x7

    if-le v0, v1, :cond_1

    .line 1108
    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_1
    return v3
.end method

.method protected OnScriptRun()V
    .locals 2

    .line 1906
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->startService()Z

    .line 1908
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->startScript()V

    .line 1910
    new-instance v0, Lcom/lineagem/pronew/script/ZScriptThread;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/lineagem/pronew/script/ZScriptThread;-><init>(Landroid/content/Context;Lcom/lineagem/pronew/service/FloatingViewService;)V

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    .line 1911
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread;->BotPackageName:Ljava/lang/String;

    .line 1912
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMSI:Ljava/lang/String;

    iput-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread;->PhoneIMSI:Ljava/lang/String;

    .line 1913
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMEI:Ljava/lang/String;

    iput-object v1, v0, Lcom/lineagem/pronew/script/ZScriptThread;->PhoneIMEI:Ljava/lang/String;

    .line 1914
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenX:I

    iput v1, v0, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenX:I

    .line 1915
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenY:I

    iput v1, v0, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenY:I

    const/4 v0, 0x1

    .line 1916
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsScriptStarted:Ljava/lang/Boolean;

    .line 1918
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    iput-object p0, v0, Lcom/lineagem/pronew/script/ZScriptThread;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 1919
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ZScriptThread;->start()V

    return-void
.end method

.method protected OnScriptStop()V
    .locals 3

    .line 1926
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    if-eqz v0, :cond_0

    const-string v0, "F2YKJw8nNxoMNAEwHwYe"

    .line 1927
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKUkE="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    invoke-virtual {v2}, Lcom/lineagem/pronew/script/ZScriptThread;->isInterrupted()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "F2YKJw8nNxoMNAEwHwYeVQ=="

    .line 1928
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKJw8nNxoMNAEwHwYeXRI="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1930
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_InterruptingscriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    .line 1931
    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ZScriptThread;->interrupt()V

    :cond_0
    const/4 v0, 0x0

    .line 1938
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsScriptStarted:Ljava/lang/Boolean;

    return-void
.end method

.method public OnSettingLoad()V
    .locals 2

    const-string v0, "F2YKJw8nMRwRLRsEOAgYAg=="

    .line 1969
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKJw8nMRwRLRsEJwYPAwgQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1973
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v1, 0x7f080022

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1976
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformFightMapSettingList()V

    .line 1977
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->RefreshViewPagerView()V

    .line 1979
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckFightMapSetting()V

    return-void
.end method

.method public OnSettingSave()V
    .locals 5

    const-string v0, "F2YKJw8nMRwRLRsEOAgYAg=="

    .line 1957
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKJw8nMRwRLRsEOAgYAggQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "CiQwABU5NRgpLQYXIRoBCQ=="

    .line 1958
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1960
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v2, "Yyk2HABbOAcGJRlM"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "AAAHGg4yPQ8NMDgCGzoLE0ZZXFZiNToE"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1961
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v2, 0x7f080022

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1963
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckFightMapSetting()V

    return-void
.end method

.method public Printf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 7970
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Printf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    .line 7974
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ReFormEnhanceItemList(Ljava/lang/String;)V
    .locals 2

    .line 6513
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 6517
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$41;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$41;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService$41;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_mylist:Ljava/util/ArrayList;

    .line 6518
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    .line 6519
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 6522
    :catch_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_mylist:Ljava/util/ArrayList;

    .line 6523
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    :goto_0
    return-void
.end method

.method public ReFormFightMapList(Ljava/lang/String;)V
    .locals 2

    .line 5747
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 5751
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$27;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$27;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService$27;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    .line 5752
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    .line 5753
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5756
    :catch_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    .line 5757
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->fmylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    :goto_0
    return-void
.end method

.method public ReFormItemList(Ljava/lang/String;)V
    .locals 2

    .line 6461
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 6465
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$38;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$38;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService$38;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mylist:Ljava/util/ArrayList;

    if-nez p1, :cond_0

    .line 6467
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mylist:Ljava/util/ArrayList;

    .line 6469
    :cond_0
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    .line 6470
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 6473
    :catch_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mylist:Ljava/util/ArrayList;

    .line 6474
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    :goto_0
    return-void
.end method

.method public ReFormMagicAdventureList(Ljava/lang/String;)V
    .locals 2

    .line 6480
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 6484
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$39;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$39;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService$39;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adv_mylist:Ljava/util/ArrayList;

    .line 6485
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adv_mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    .line 6486
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 6489
    :catch_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adv_mylist:Ljava/util/ArrayList;

    .line 6490
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adv_mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    :goto_0
    return-void
.end method

.method public ReFormMakeItemList(Ljava/lang/String;)V
    .locals 2

    .line 6497
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 6501
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$40;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$40;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService$40;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Make_mylist:Ljava/util/ArrayList;

    .line 6502
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Make_mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    .line 6503
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 6506
    :catch_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Make_mylist:Ljava/util/ArrayList;

    .line 6507
    new-instance p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Make_mylist:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    :goto_0
    return-void
.end method

.method public ReadAssertFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 2783
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 2788
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2789
    array-length v1, v0

    .line 2790
    array-length v1, v0

    if-nez v1, :cond_0

    const-string p1, "AiJ3KRIHMRoRZDMKBwxOIV1FXFU="

    .line 2791
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 2793
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 2794
    aget-object v2, v0, v1

    if-eqz v2, :cond_1

    .line 2795
    aget-object v2, v0, v1

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2797
    aget-object p2, v0, v1

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2798
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Yw=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, v0, v1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadAssertJsonFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "Hig2DCAHJw0XMDMKBww="

    .line 2805
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "BWIYSCQMNw0VMBwMBQ=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public ReadAssertJsonFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 2813
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 2817
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 2818
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKOgQVMCkWNxARHyMdCFx2W10pcA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 2820
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/16 v3, 0x400

    new-array v3, v3, [C

    .line 2826
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    const-string v6, "GRkRRVk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v0, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2827
    :goto_0
    invoke-virtual {v4, v3}, Ljava/io/BufferedReader;->read([C)I

    move-result v5

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-eq v5, v6, :cond_1

    .line 2828
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-nez v6, :cond_0

    .line 2829
    invoke-virtual {v1, v3, v7, v5}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2831
    :cond_0
    invoke-virtual {v1, v3, v7, v5}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2835
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 2836
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2839
    :cond_2
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 2841
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "F2YKHAAT"

    .line 2844
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YK"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 2847
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "F2YKLQ8QdDoAJREiGBoLFUZ6QV4iCz4EBEk="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    return-object v2
.end method

.method public ReadMakeItemData(Ljava/lang/String;)Ljava/util/List;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 2353
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2358
    new-instance v2, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v2}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    const-string v3, "\n"

    move-object/from16 v4, p1

    .line 2367
    invoke-virtual {v0, v4, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 2368
    array-length v4, v3

    const-string v5, ""

    const/4 v6, 0x0

    move-object v8, v5

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v4, :cond_7

    aget-object v9, v3, v7

    const-string v10, "GDQnDVw="

    .line 2369
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v0, v12, v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v11

    if-lez v11, :cond_1

    .line 2370
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v9, v8, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_0
    move-object/from16 v16, v3

    move/from16 v18, v4

    move-object/from16 v19, v5

    goto/16 :goto_5

    .line 2372
    :cond_1
    new-instance v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v10, v2}, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const-string v11, "dw=="

    .line 2374
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v9, v11}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 2375
    invoke-virtual {v0, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result v11

    const/4 v13, 0x2

    if-le v11, v13, :cond_0

    .line 2376
    iput-object v8, v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->UpType:Ljava/lang/String;

    .line 2377
    aget-object v11, v9, v6

    iput-object v11, v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->MainType:Ljava/lang/String;

    .line 2378
    aget-object v11, v9, v12

    iput-object v11, v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->SubType:Ljava/lang/String;

    .line 2379
    aget-object v11, v9, v13

    iput-object v11, v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->ItemName:Ljava/lang/String;

    .line 2381
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 2382
    iput-object v11, v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->Raw:Ljava/util/List;

    .line 2383
    iget-object v11, v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->Raw:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->clear()V

    const/4 v11, 0x3

    .line 2385
    :goto_1
    invoke-virtual {v0, v9}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result v13

    if-gt v11, v13, :cond_6

    .line 2387
    new-instance v13, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawListClass;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v13, v2}, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawListClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2388
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 2389
    iput-object v14, v13, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawListClass;->Item:Ljava/util/List;

    .line 2390
    invoke-interface {v14}, Ljava/util/List;->clear()V

    .line 2392
    aget-object v15, v9, v11

    const-string v16, "MDE="

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v12, v15, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v6

    const-string v15, "YA=="

    if-lez v6, :cond_4

    .line 2393
    aget-object v6, v9, v11

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v6, v12}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 2394
    array-length v12, v6

    move-object/from16 v16, v3

    const/4 v3, 0x0

    :goto_2
    move/from16 v18, v4

    if-ge v3, v12, :cond_3

    aget-object v4, v6, v3

    move-object/from16 v19, v5

    .line 2395
    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 2396
    array-length v5, v4

    move-object/from16 v20, v6

    const/4 v6, 0x1

    if-le v5, v6, :cond_2

    .line 2397
    new-instance v5, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v5, v2}, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const/16 v17, 0x0

    .line 2398
    aget-object v6, v4, v17

    invoke-virtual {v0, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformMakeItemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;->Name:Ljava/lang/String;

    const/4 v6, 0x1

    .line 2399
    aget-object v4, v4, v6

    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformMakeItemMoney(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->CLNG(Ljava/lang/String;)I

    move-result v4

    iput v4, v5, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;->num:I

    .line 2400
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    move/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    goto :goto_2

    :cond_3
    move-object/from16 v19, v5

    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    move-object/from16 v16, v3

    move/from16 v18, v4

    move-object/from16 v19, v5

    .line 2405
    aget-object v3, v9, v11

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 2406
    array-length v4, v3

    const/4 v5, 0x1

    if-le v4, v5, :cond_5

    .line 2407
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v2}, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const/4 v6, 0x0

    .line 2408
    aget-object v12, v3, v6

    invoke-virtual {v0, v12}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformMakeItemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v4, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;->Name:Ljava/lang/String;

    .line 2409
    aget-object v3, v3, v5

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformMakeItemMoney(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->CLNG(Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawDataClass;->num:I

    .line 2410
    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_5
    :goto_3
    const/4 v6, 0x0

    .line 2414
    :goto_4
    iget-object v3, v10, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->Raw:Ljava/util/List;

    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, v16

    move/from16 v4, v18

    move-object/from16 v5, v19

    const/4 v12, 0x1

    goto/16 :goto_1

    :cond_6
    move-object/from16 v16, v3

    move/from16 v18, v4

    move-object/from16 v19, v5

    .line 2418
    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, v16

    move/from16 v4, v18

    move-object/from16 v5, v19

    goto/16 :goto_0

    :cond_7
    return-object v1
.end method

.method public ReadPopUpSetting(Landroid/view/View;Ljava/lang/String;)V
    .locals 3

    .line 6588
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6590
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6592
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$44;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$44;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v1}, Lcom/lineagem/pronew/service/FloatingViewService$44;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 6594
    :try_start_0
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, p2, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p2, 0x0

    .line 6599
    :goto_0
    invoke-direct {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object p1

    .line 6600
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_1

    .line 6604
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 6605
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 6606
    invoke-direct {p0, v1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSetting(Landroid/view/View;Ljava/util/List;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public ReadQuestActionData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;",
            ">;"
        }
    .end annotation

    .line 2431
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2433
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_2

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 2435
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 2436
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v4, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 2438
    new-instance v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v5, v1}, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2439
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "BQk="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->ID:I

    .line 2440
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "ASwnISU="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->MapID:I

    .line 2441
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "BTkyBSgw"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->ItemID:I

    .line 2442
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "GDQnDQ=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Type:Ljava/lang/String;

    .line 2443
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "BTkyBS8VOQ0="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->ItemName:Ljava/lang/String;

    .line 2444
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "Aj00JgAZMQ=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->NpcName:Ljava/lang/String;

    .line 2445
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "Hz0yCwgVODwEIw=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->SpecialTag:Ljava/lang/String;

    .line 2446
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "GCwlDwQAGhgG"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->TargetNpc:Ljava/lang/String;

    .line 2447
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "HCIk"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Pos:Lorg/json/JSONArray;

    .line 2448
    iget-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Pos:Lorg/json/JSONArray;

    if-eqz v6, :cond_0

    .line 2449
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v7, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Pos:Lorg/json/JSONArray;

    invoke-virtual {v6, v7, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayInt(Lorg/json/JSONArray;I)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->PosX:I

    .line 2450
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    iget-object v7, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Pos:Lorg/json/JSONArray;

    const/4 v8, 0x1

    invoke-virtual {v6, v7, v8}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayInt(Lorg/json/JSONArray;I)I

    move-result v6

    iput v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->PosY:I

    .line 2452
    :cond_0
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "DyI7HQwaZQ=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Column1:Ljava/lang/String;

    .line 2453
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "DyI7HQwaZg=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Column2:Ljava/lang/String;

    .line 2454
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "AigyDCcdOgwrFDY3DgULF11CRg=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonBoolean(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v5, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->NeedFindNPCTeleport:Z

    .line 2455
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_2
    return-object v0
.end method

.method public ReadQuestData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;",
            ">;"
        }
    .end annotation

    .line 2633
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2635
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2637
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2638
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2640
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2641
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;->ID:I

    .line 2642
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "GDQnDSgw"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;->TypeID:I

    .line 2643
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;->Name:Ljava/lang/String;

    .line 2644
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadResFileStr(I)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x2000

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 8194
    :try_start_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    .line 8195
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "GRkRRVk="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 8198
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    const/4 v4, 0x0

    if-nez v1, :cond_0

    .line 8200
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v5, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 8202
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v6, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 8209
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 8210
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 8214
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    return-object v1
.end method

.method public ReadSettingAfterFixedms(Landroid/view/View;I)V
    .locals 3

    .line 6564
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 6565
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$42;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$42;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    int-to-long v1, p2

    .line 6571
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public ReadsBuffBonusData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;",
            ">;"
        }
    .end annotation

    .line 2605
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2607
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2609
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2610
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2612
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2614
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;->ID:I

    .line 2615
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v3, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;->Name:Ljava/lang/String;

    .line 2617
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;->Name:Ljava/lang/String;

    .line 2618
    iget-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;->Name:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 2619
    iget-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffBonusClass;->Name:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 2621
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadsBuffCardData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;",
            ">;"
        }
    .end annotation

    .line 2575
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2577
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    .line 2578
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据:Lorg/json/JSONObject;

    .line 2579
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据2:Lorg/json/JSONObject;

    .line 2580
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据3:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2582
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2583
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2585
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2586
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "DjgxDiIVJgwhIRYIIi0="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->BuffCardDeckID:I

    .line 2587
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Cz82DAQ9EA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->GradeID:I

    .line 2588
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Hz0yBA03OAkWNzwn"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->SpellClassID:I

    .line 2589
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->ID:I

    .line 2590
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->Name:Ljava/lang/String;

    .line 2593
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据:Lorg/json/JSONObject;

    iget v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->ID:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->Name:Ljava/lang/String;

    invoke-virtual {p0, v3, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2594
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据2:Lorg/json/JSONObject;

    iget v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->ID:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget v6, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->SpellClassID:I

    invoke-virtual {p0, v3, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2595
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->技能数据3:Lorg/json/JSONObject;

    iget v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->SpellClassID:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->Name:Ljava/lang/String;

    invoke-virtual {p0, v3, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2597
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadsBuffData(Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 7

    .line 2492
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2494
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2496
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2497
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2499
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$BufferDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$BufferDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2500
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$BufferDataClass;->ID:I

    .line 2501
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$BufferDataClass;->Name:Ljava/lang/String;

    .line 2503
    iget v3, v4, Lcom/lineagem/pronew/script/DThreadClass$BufferDataClass;->ID:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v4, Lcom/lineagem/pronew/script/DThreadClass$BufferDataClass;->Name:Ljava/lang/String;

    invoke-virtual {p0, v0, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadsDescData(Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 8

    const-string v0, "F2YKSDMRNQwWABAQCC0PE1M="

    .line 2703
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2704
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2707
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    .line 2709
    new-instance v2, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v2, v1}, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2710
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKSCUVIAkkNgcCEkcCAlxXRllkZGo="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2711
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    .line 2712
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    .line 2716
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据:Lorg/json/JSONObject;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 2718
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2720
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "BQk="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    .line 2721
    iget-object v6, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v7, "CCgkCxMdJBwMKxs="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v3, v7}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 2724
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->文字数据:Lorg/json/JSONObject;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string p1, "F2YKLQ8QdDoAJREQLwwdBHZRRlA="

    .line 2732
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    return-object v0
.end method

.method public ReadsDescData2(Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 7

    const-string v0, "F2YKSDMRNQwWABAQCC0PE1MC"

    .line 2737
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2738
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2741
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    .line 2743
    new-instance v2, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v2, v1}, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2744
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YKSCUVIAkkNgcCEkcCAlxXRllkZGo="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2745
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const v2, 0x186a0

    if-le v1, v2, :cond_1

    .line 2746
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_1

    .line 2747
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v1, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2749
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v4, "BQk="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v3

    .line 2750
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "CCgkCxMdJBwMKxs="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2753
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string p1, "F2YKLQ8QdDoAJREQLwwdBHZRRlB+"

    .line 2761
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    return-object v0
.end method

.method public ReadsNewDescData(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    const-string v0, "F2YKSDMRNQwWChAULwwdBHZRRlA="

    .line 2691
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2692
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2695
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "F2YKLQ8QdDoAJREQJQwZI1dDUXUtOTY="

    .line 2697
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    return-object p1
.end method

.method public ReadsServerNameData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ServerNameClass;",
            ">;"
        }
    .end annotation

    .line 2553
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2555
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    .line 2556
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ServerNameData:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2558
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2559
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2561
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$ServerNameClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$ServerNameClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2562
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "GyIlBAU6Ow=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$ServerNameClass;->WorldNo:I

    .line 2563
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$ServerNameClass;->Name:Ljava/lang/String;

    .line 2565
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ServerNameData:Lorg/json/JSONObject;

    iget v5, v4, Lcom/lineagem/pronew/script/DThreadClass$ServerNameClass;->WorldNo:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, Lcom/lineagem/pronew/script/DThreadClass$ServerNameClass;->Name:Ljava/lang/String;

    invoke-virtual {p0, v3, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2567
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadsSkillData(Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 6

    .line 2671
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2673
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    .line 2675
    new-instance v2, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v2, v1}, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    const/4 v1, 0x0

    .line 2676
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 2677
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2679
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "BQk="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iput v4, v2, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;->ID:I

    .line 2680
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v5, "Aiw6DQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;->Description:Ljava/lang/String;

    .line 2681
    iget v3, v2, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;->ID:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Lcom/lineagem/pronew/script/DThreadClass$DescDataClass;->Description:Ljava/lang/String;

    invoke-virtual {p0, v0, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadsTerritoriesData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$TerritoriesClass;",
            ">;"
        }
    .end annotation

    .line 2652
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2654
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2656
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2657
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2659
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$TerritoriesClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$TerritoriesClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2660
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$TerritoriesClass;->ID:I

    .line 2661
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$TerritoriesClass;->Name:Ljava/lang/String;

    .line 2662
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadsUIMapAreaData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;",
            ">;"
        }
    .end annotation

    .line 2532
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2534
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2536
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2537
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2539
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2540
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;->ID:I

    .line 2541
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "GCglGggAOxocDTE="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;->TerritoryID:I

    .line 2542
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "ACw5DDUROA0VKwcXIi0="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;->LandTeleportID:I

    .line 2543
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapAreaDataClass;->Name:Ljava/lang/String;

    .line 2544
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadsUIMapWorldData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;",
            ">;"
        }
    .end annotation

    .line 2512
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2514
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2516
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2517
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2519
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2520
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->ID:I

    .line 2521
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "ACw5DCgw"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->LandID:I

    .line 2522
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/lineagem/pronew/script/DThreadClass$UIMapWorldDataClass;->Name:Ljava/lang/String;

    .line 2523
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReadssItemData(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;",
            ">;"
        }
    .end annotation

    .line 2465
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2466
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ItemCatageryData:Lorg/json/JSONObject;

    .line 2467
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ItemGradeData:Lorg/json/JSONObject;

    .line 2470
    new-instance v1, Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/DThreadClass;-><init>()V

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    .line 2472
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2473
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {v3, p1, v2}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonArrayItem(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2475
    new-instance v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v1}, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;-><init>(Lcom/lineagem/pronew/script/DThreadClass;)V

    .line 2476
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "BQk="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->ID:I

    .line 2477
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Aiw6DQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->Name:Ljava/lang/String;

    .line 2478
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "Cz82DAQ9EA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->GradeID:I

    .line 2479
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v6, "DywjDQYbJhEsAA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->CategoryID:I

    .line 2480
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2482
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ItemCatageryData:Lorg/json/JSONObject;

    iget v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->ID:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget v6, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->CategoryID:I

    invoke-virtual {p0, v3, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2483
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ItemGradeData:Lorg/json/JSONObject;

    iget v5, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->ID:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget v4, v4, Lcom/lineagem/pronew/script/DThreadClass$sItemDataClass;->GradeID:I

    invoke-virtual {p0, v3, v5, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->TryPutJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ReformMakeItemMoney(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "pN37"

    .line 2343
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 2346
    invoke-virtual {p0, p1, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->GetNumStr(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->CLNG(Ljava/lang/String;)I

    move-result p1

    mul-int/lit16 p1, p1, 0x2710

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public ReformMakeItemName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "bBY="

    .line 2334
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2, p1, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0, p1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->Right(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "bBA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2335
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 2336
    aget-object p1, p1, v0

    :cond_0
    return-object p1
.end method

.method public RefreshShowIndividualDefenseSetting()V
    .locals 4

    .line 2933
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f0803e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/CheckBoxEx;

    .line 2934
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08003f

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 2935
    invoke-virtual {v0}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v0, :cond_0

    .line 2936
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2937
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 2939
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2940
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    return-void
.end method

.method public RefreshViewPagerView()V
    .locals 6

    .line 8171
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getViewAdapter()Lcom/framework/starlib/util/ViewPagerAdapter;

    move-result-object v0

    .line 8172
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    .line 8173
    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    .line 8176
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "pcrajvfEseLFrMnqg8HDgpyq1onh"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    const/4 v3, 0x0

    .line 8177
    invoke-virtual {v1, v3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 8178
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "pcrajvfEseLFrMnqg8HDgpyq"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 8179
    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    if-ltz v2, :cond_0

    .line 8182
    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_0
    return-void
.end method

.method public Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 8063
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ResetPackageName()V
    .locals 2

    const-string v0, "LyI6RgYVOQkLLRRNBwAAAlNXV1w="

    .line 389
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PackageName:Ljava/lang/String;

    .line 390
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    .line 392
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iput-object p0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Yyk2HABbMAkRJVo="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Yz4/CRMRMDcVNhAFGEY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GameLoginDataFilePath:Ljava/lang/String;

    return-void
.end method

.method public RestartScript()V
    .locals 3

    const-string v0, "F2YKOgQHIAkXMCYAGQAeEw=="

    .line 1091
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 1092
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    check-cast v1, Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {v0, p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 1093
    new-instance v1, Ljava/lang/Thread;

    const-string v2, "HigkHAAGIDsGNhwTHz0GFVdRVhEYJSUNABA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1094
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public Right(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 2295
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 2296
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public SavePopUpSettingJson(Landroid/view/View;Landroid/widget/EditText;)Ljava/lang/String;
    .locals 5

    .line 6540
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6543
    invoke-direct {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object p1

    .line 6544
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6546
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 6548
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 6549
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 6550
    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->ControlToElementClass(Landroid/view/View;)Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;

    move-result-object v2

    .line 6551
    iget-object v3, v2, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 6552
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 6556
    :cond_2
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 6557
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 6558
    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public SetArrayToSpinner(Landroid/widget/Spinner;[Ljava/lang/String;)V
    .locals 3

    .line 6532
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0a0055

    invoke-direct {v0, v1, v2, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 6533
    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 6535
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public SetClipText(Ljava/lang/String;)V
    .locals 2

    const-string v0, "LyE+GAMbNRoB"

    .line 7995
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "OCgvHA=="

    .line 7998
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 7999
    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

.method public SetListToSpinner(Landroid/widget/Spinner;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/Spinner;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 4309
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 4310
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0a0055

    invoke-direct {v0, v1, v2, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 4311
    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 4313
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public SetUpAccessoryView(Landroid/view/LayoutInflater;)V
    .locals 5

    .line 400
    iget-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->isAccessoryViewAdded:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 401
    :try_start_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill1:Landroid/view/View;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 402
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 403
    :catch_1
    iput-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->isAccessoryViewAdded:Z

    :cond_0
    const v0, 0x7f0a0045

    const/4 v2, 0x0

    .line 406
    invoke-virtual {p1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill1:Landroid/view/View;

    const v3, 0x7f0801c0

    .line 407
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    .line 408
    iput v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingIconType:I

    .line 410
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMoPingLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 411
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill1:Landroid/view/View;

    invoke-interface {v3, v4, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingOnClickHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0a0046

    .line 416
    invoke-virtual {p1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    const v0, 0x7f0800c8

    .line 417
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    .line 419
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetCombineSkillLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 420
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    invoke-interface {v0, v2, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillOnClickHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 424
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->HideMoping()V

    .line 427
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    const v0, 0x7f0b000b

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 428
    iput v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingIconType:I

    const/4 p1, 0x1

    .line 429
    iput-boolean p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->isAccessoryViewAdded:Z

    return-void
.end method

.method public ShowChooseList(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 3334
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    .line 3335
    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 3336
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0e0002

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$OQNKC_g8Xy-ePpmD2KLgUSsUPc4;

    invoke-direct {v2, p0, p1}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$OQNKC_g8Xy-ePpmD2KLgUSsUPc4;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Ljava/util/List;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3340
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 3342
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x7f6

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    .line 3343
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 3344
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_1

    .line 3345
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 3346
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_2

    .line 3347
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 3349
    :cond_2
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d5

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 3352
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 3353
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x50

    .line 3354
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 3355
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v2, v2, -0x3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 3356
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 3357
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public ShowCombineSkill()V
    .locals 2

    .line 568
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 569
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$1X7xdGwlOFYTZb33oPnCK0cZi3Q;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$1X7xdGwlOFYTZb33oPnCK0cZi3Q;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ShowCombineSkillStart1()V
    .locals 2

    .line 583
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 584
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$dI77iMwAVJl1281VVvdKT_Rx-vg;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$dI77iMwAVJl1281VVvdKT_Rx-vg;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ShowCombineSkillStop1()V
    .locals 2

    .line 599
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 600
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$9qyRvA2ASXhyK8KmdrpMQgUNJjE;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$9qyRvA2ASXhyK8KmdrpMQgUNJjE;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ShowMessageAfterms(Ljava/lang/String;I)V
    .locals 2

    .line 6577
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 6578
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$43;

    invoke-direct {v1, p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$43;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Ljava/lang/String;)V

    int-to-long p1, p2

    .line 6584
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public ShowMopingStart()V
    .locals 2

    .line 632
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 633
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$r5AXeRMhBACEPmoi9zFRwRWu06c;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$r5AXeRMhBACEPmoi9zFRwRWu06c;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ShowMopingStop()V
    .locals 2

    .line 616
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 617
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RvUQOQOH75a16GrNdIXyu_VboVY;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RvUQOQOH75a16GrNdIXyu_VboVY;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ShowYesNoDialog(Ljava/lang/String;)V
    .locals 3

    .line 5678
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0e0002

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f0d0033

    .line 5679
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5680
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p1, 0x108009b

    .line 5681
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f0d0072

    .line 5682
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$25;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$25;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f0d0055

    .line 5691
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->getResStr(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$26;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$26;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 p1, 0x0

    .line 5700
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 5701
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 5703
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 5704
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7f6

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 5706
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 5708
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x106000b

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 5710
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    .line 5711
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05003e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v0, -0x2

    .line 5712
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050044

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 5713
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Nowalert:Landroid/app/AlertDialog;

    return-void
.end method

.method public Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 2135
    invoke-static {p1, p2}, Lorg/apache/commons/lang3/StringUtils;->splitByWholeSeparatorPreserveAllTokens(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ThreadSetClipText(Ljava/lang/String;)V
    .locals 2

    .line 7987
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 7988
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RdMbZ-1XPO6gwLIUiFzNBdTSaWk;

    invoke-direct {v1, p0, p1}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RdMbZ-1XPO6gwLIUiFzNBdTSaWk;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ThreadshowOtherDialog(ILjava/lang/String;)V
    .locals 1

    .line 7978
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 7980
    new-instance v0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$BMWsgyO6JVaOJa63_YU2tyCAt6Y;

    invoke-direct {v0, p0, p2}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$BMWsgyO6JVaOJa63_YU2tyCAt6Y;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public TracePrint(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public TracePrintLarge(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public TransferOldSetting()V
    .locals 5

    .line 1756
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08035c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/CheckBoxEx;

    .line 1757
    invoke-virtual {v0}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1759
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02002a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 1762
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v3, 0x7f080593

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1763
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v4, 0x7f080595

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1764
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1765
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1767
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v3, 0x7f080432

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1768
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v4, 0x7f080435

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1769
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1770
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1772
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v3, 0x7f080438

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1773
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v4, 0x7f08043b

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1774
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1775
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1777
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v3, 0x7f08042c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1778
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v4, 0x7f08042e

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1779
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1780
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1782
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f08029c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1783
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v4, 0x7f08029f

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1784
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1785
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1787
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v3, 0x7f080073

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1788
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v4, 0x7f080076

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1789
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1790
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1792
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02002d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 1794
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v3, 0x7f0803ba

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1795
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v4, 0x7f0803b8

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1796
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1797
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1799
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v3, 0x7f0803bb

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1800
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v4, 0x7f0803b9

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1801
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1802
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1805
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02000c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 1806
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v3, 0x7f08039d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1807
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v4, 0x7f08039c

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1808
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1809
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1811
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v3, 0x7f0802c9

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1812
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v4, 0x7f0802cb

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1813
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1814
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1816
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v3, 0x7f0802c7

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1817
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v4, 0x7f0802cc

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1818
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1819
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1821
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02000b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 1822
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v3, 0x7f0802d6

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 1823
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v4, 0x7f0802d5

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 1824
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 1825
    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 1828
    invoke-virtual {v0, v1}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 1829
    invoke-virtual {v0}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/framework/starlib/SettingPreference;->putBoolean(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public TryPutJsonInt(Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 0

    .line 2775
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public TryPutJsonStr(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 2767
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p1
.end method

.method public UBOUND([Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 2142
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public UpdateMyOOmAdjLv()V
    .locals 4

    .line 1120
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisPackageName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewgetProcessID(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 1122
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMyOOmAdjLv(I)I

    move-result v1

    if-lez v1, :cond_1

    .line 1123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OB8yGxQYIFU="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMyOOmAdjLv(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 1124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Pzh3RQJUcw0GLBpDRlhZRwwQHUE+IjRH"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "YyI4BT4VMAJC"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1125
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HigkHQ0AGAELIUg="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "CiQ5DEE5LUg1NhoADhodLnYQd0M+IiU="

    .line 1134
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public WaitYesNoMsgBox(Ljava/lang/String;Z)Z
    .locals 2

    .line 5717
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 5718
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsYesNoReturn:Z

    .line 5719
    iput-boolean p2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->YesNoReturn:Z

    .line 5721
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 5722
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$gwEj00m4BTyrrrYh3s-9aH-ioto;

    invoke-direct {v1, p0, p1}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$gwEj00m4BTyrrrYh3s-9aH-ioto;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    const/16 p1, 0x64

    if-ge v0, p1, :cond_2

    .line 5728
    iget-boolean p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsYesNoReturn:Z

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 p1, 0x64

    .line 5732
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    const/16 p1, 0x63

    if-lt v0, p1, :cond_1

    .line 5737
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Nowalert:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 5738
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Nowalert:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 5742
    :cond_2
    :goto_2
    iget-boolean p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->YesNoReturn:Z

    return p1
.end method

.method public createSettingView(Landroid/view/LayoutInflater;)V
    .locals 4

    const-string v0, "F2YK"

    .line 693
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKIAQYOAc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    .line 696
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bAg5HggGOwYIIRsXRQ4LE3dIRlQ+IzYEMgA7GgQjECcCGwsERl9ASGRkag=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 699
    iput-object p0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const v0, 0x7f0a0050

    const/4 v1, 0x0

    .line 702
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const-string v0, "Lz8yCRURBw0RMBwNDD8HAkUCAw=="

    .line 705
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 706
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0051

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    .line 707
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0052

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    .line 708
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0053

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    .line 709
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0049

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    .line 710
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0047

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    .line 711
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a005b

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_testpage:Landroid/view/View;

    .line 712
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0054

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_team:Landroid/view/View;

    .line 713
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a004e

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    .line 714
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->GlobalLayoutInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0a004f

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other2:Landroid/view/View;

    const-string v0, "qPDoj/XcvMLPou3t"

    .line 717
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "qPXXgOnYvMDIodv5"

    .line 718
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "HAZ4gdrlsfjooePN"

    .line 719
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "qsPMjsjrsfTVoen1"

    .line 720
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "qsTEjuHevMDIodv5"

    .line 721
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "qdbJjf76vMDIodv5"

    .line 722
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "q/jTgfv+vMDIodv5"

    .line 723
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_team:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "qc/OjNrJseXvrPLJjuL7"

    .line 724
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "qcjhjNrivMDIodv5"

    .line 725
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other2:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->addView(Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "Lz8yCRURBw0RMBwNDD8HAkUC"

    .line 762
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 765
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page0:Landroid/view/View;

    const v1, 0x7f08006e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0d0032

    .line 766
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ZBsWOkg="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMyVersionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 769
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v1, "OyQ5DA4D"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    .line 773
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020059

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 774
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0a0055

    invoke-direct {v1, v2, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 775
    invoke-virtual {v1, v3}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 776
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v2, 0x7f080372

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 777
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 779
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v1, 0x7f08037b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 780
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$4;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$4;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 825
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 826
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$5;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/FloatingViewService$5;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const-string v0, "Lz8yCRURBw0RMBwNDD8HAkUD"

    .line 851
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 854
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    const v1, 0x7f080379

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 855
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->AddFightMapListViewHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 857
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->ReformFightMapSettingList()V

    const-string v0, "Lz8yCRURBw0RMBwNDD8HAkUE"

    .line 859
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 862
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddButton_OnClick()V

    const-string v0, "Lz8yCRURBw0RMBwNDD8HAkUG"

    .line 863
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 864
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->AddComboBoxList()V

    const-string v0, "Lz8yCRURBw0RMBwNDD8HAkUF"

    .line 865
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    const-string v0, "Lz8yCRURBw0RMBwNDD8HAkUB"

    .line 868
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 876
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->SetUpAccessoryView(Landroid/view/LayoutInflater;)V

    .line 878
    new-instance p1, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    check-cast v0, Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p1, p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService$ReadFileThread;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 879
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "Hig2DEEyPQQAZCELGQwPAw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 880
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 882
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckFightMapSetting()V

    return-void
.end method

.method public getResStr(I)Ljava/lang/String;
    .locals 1

    .line 5674
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSettingLayoutResId()I
    .locals 1

    const v0, 0x7f0a005c

    return v0
.end method

.method public getSettingVisible()I
    .locals 1

    .line 2115
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getSettingWindow()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    return v0
.end method

.method public synthetic lambda$AddBlackGuildList$7$FloatingViewService()V
    .locals 2

    .line 684
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803ad

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/EditTextEx;

    .line 685
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpStr2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 687
    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$AddBlackPlayerList$6$FloatingViewService()V
    .locals 2

    .line 673
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f0803e3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/EditTextEx;

    .line 674
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->TmpStr1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 675
    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/framework/starlib/SettingPreference;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$HideMoping$5$FloatingViewService()V
    .locals 5

    .line 650
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 651
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMoPingLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v2, 0xb8

    .line 652
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 654
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill1:Landroid/view/View;

    invoke-interface {v3, v4, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 656
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 657
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMoPingLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 658
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 660
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 662
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHidemopingIcon:Z

    .line 663
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    return-void
.end method

.method public synthetic lambda$ShowChooseList$9$FloatingViewService(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    if-ltz p3, :cond_0

    .line 3338
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$ShowCombineSkill$0$FloatingViewService()V
    .locals 4

    const/4 v0, 0x0

    .line 570
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillIconType1:I

    .line 571
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 572
    iget-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    if-eqz v1, :cond_0

    .line 573
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetCombineSkillLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 574
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    invoke-interface {v2, v3, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 577
    :cond_0
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    return-void
.end method

.method public synthetic lambda$ShowCombineSkillStart1$1$FloatingViewService()V
    .locals 4

    .line 585
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    const v1, 0x7f0b000e

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 586
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillIconType1:I

    .line 587
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 588
    iget-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    if-eqz v0, :cond_0

    .line 589
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetCombineSkillLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 590
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    invoke-interface {v2, v3, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    :cond_0
    iput-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    const-string v0, "pdvcjfTrvejGo8/vjePuVg=="

    .line 594
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$ShowCombineSkillStop1$2$FloatingViewService()V
    .locals 4

    .line 601
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    const v1, 0x7f0b000d

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x0

    .line 602
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillIconType1:I

    .line 603
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->CombineSkillView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 604
    iget-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    if-eqz v1, :cond_0

    .line 605
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetCombineSkillLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 606
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    invoke-interface {v2, v3, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 609
    :cond_0
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHideCombineSkillIcon1:Z

    const-string v0, "qPX6jszWvejGo8/vjePuVg=="

    .line 610
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$ShowMopingStart$4$FloatingViewService()V
    .locals 4

    .line 634
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    const v1, 0x7f0b000b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 635
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingIconType:I

    .line 636
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 637
    iget-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHidemopingIcon:Z

    if-eqz v0, :cond_0

    .line 638
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMoPingLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 639
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill1:Landroid/view/View;

    invoke-interface {v2, v3, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 642
    :cond_0
    iput-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHidemopingIcon:Z

    const-string v0, "pMr9jerhvcXxocTsgv/lgqev"

    .line 643
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$ShowMopingStop$3$FloatingViewService()V
    .locals 4

    .line 618
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    const v1, 0x7f0b0009

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x0

    .line 619
    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingIconType:I

    .line 620
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mopingView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 622
    iget-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHidemopingIcon:Z

    if-eqz v1, :cond_0

    .line 623
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMoPingLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 624
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill1:Landroid/view/View;

    invoke-interface {v2, v3, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 626
    :cond_0
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEverHidemopingIcon:Z

    const-string v0, "pMr9jerhvcXxocTsjfPFgrOs"

    .line 627
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$ThreadSetClipText$12$FloatingViewService(Ljava/lang/String;)V
    .locals 0

    .line 7989
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->SetClipText(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$ThreadshowOtherDialog$11$FloatingViewService(Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    .line 7981
    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->showOtherDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$WaitYesNoMsgBox$10$FloatingViewService(Ljava/lang/String;)V
    .locals 0

    .line 5723
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 5724
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowYesNoDialog(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$onScriptEnd$8$FloatingViewService()V
    .locals 2

    const-string v0, "F2YKBw8nNxoMNAEmBQ0="

    .line 1948
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKBw8nNxoMNAEmBQ1URw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1949
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->stopScript()V

    const/4 v0, 0x0

    .line 1950
    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_InterruptingscriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    .line 1951
    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->_scriptThread:Lcom/lineagem/pronew/script/ZScriptThread;

    return-void
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 2882
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "F2YK"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 2883
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2884
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 2886
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onCreate()V
    .locals 13

    const v0, 0x7f0e00c2

    .line 1990
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->setTheme(I)V

    .line 1994
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 1995
    invoke-direct {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->startMyOwnForeground()V

    goto :goto_0

    .line 1997
    :cond_0
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    const-string v1, "ACQ5DQATMSU1NhotDh4="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "qen+jcH2GY/s/ZDUzkGI8YIZ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1998
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v1, "qen+jcH2GY/s/ZDUzkGI8YIZ27DHpfbk"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1999
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x2

    .line 2000
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const v1, 0x7f0b0008

    .line 2001
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 2003
    iget v1, v0, Landroid/app/Notification;->flags:I

    or-int/lit8 v1, v1, 0x20

    iput v1, v0, Landroid/app/Notification;->flags:I

    .line 2004
    sget v1, Lcom/lineagem/pronew/service/FloatingViewService;->NOTIFICATION_ID:I

    invoke-virtual {p0, v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->startForeground(ILandroid/app/Notification;)V

    .line 2007
    :goto_0
    invoke-super {p0}, Lcom/framework/starlib/service/FloatMonkService;->onCreate()V

    .line 2009
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisPackageName:Ljava/lang/String;

    .line 2010
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GCU+GzEVNwMEIxAtCgQLWg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2012
    iput-object p0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 2014
    new-instance v0, Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;

    invoke-direct {v0}, Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;-><init>()V

    .line 2015
    iput-object p0, v0, Lcom/lineagem/pronew/script/ErrorHandlePlugin/HandleErrorHandleClass;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 2016
    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    const-string v0, "F2YKOwQGIgEGIQ=="

    .line 2019
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "F2YKBw83Jg0EMBBZSw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2022
    invoke-static {}, Lcom/fauth/library/core/AuthService;->getInstance()Lcom/fauth/library/core/AuthService;

    move-result-object v3

    iput-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->authService:Lcom/fauth/library/core/AuthService;

    const-string v1, "JDkjGFtbexwRKQEERQAJBEJDHFIjIA=="

    .line 2023
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->HeartBeatTime:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetMyVersionName()Ljava/lang/String;

    move-result-object v9

    const-string v2, "fiw2DAcSMlxWdhQAD1xbUQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "Ki4xCQIXNgkBJhYCDw0PAQ=="

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v5, ""

    const-string v6, ""

    move-object v4, p0

    invoke-virtual/range {v3 .. v11}, Lcom/fauth/library/core/AuthService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 2026
    iput-boolean v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->UseProxy:Z

    .line 2027
    iget-object v4, p0, Lcom/lineagem/pronew/service/FloatingViewService;->authService:Lcom/fauth/library/core/AuthService;

    invoke-virtual {v4, v3}, Lcom/fauth/library/core/AuthService;->setProxyRadio(Z)V

    .line 2029
    invoke-static {}, Lcom/fauth/library/core/ServerApp;->getInstance()Lcom/fauth/library/core/ServerApp;

    move-result-object v3

    iput-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService;->serverApp:Lcom/fauth/library/core/ServerApp;

    .line 2030
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v1, v2, v5}, Lcom/fauth/library/core/ServerApp;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2031
    new-instance v1, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;

    invoke-direct {v1, p0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;Lcom/lineagem/pronew/service/FloatingViewService;)V

    .line 2032
    new-instance v2, Ljava/lang/Thread;

    const-string v3, "q9b0gODJvffWrfLsguTbgIWq1ZnH"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2033
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 2036
    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->UpdateMyOOmAdjLv()V

    .line 2037
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKBw83Jg0EMBBQUUk="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 436
    invoke-super {p0}, Lcom/framework/starlib/service/FloatMonkService;->onDestroy()V

    .line 437
    iget-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->isAccessoryViewAdded:Z

    if-eqz v0, :cond_0

    .line 438
    :try_start_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill1:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 439
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_accessoryskill2:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v0, 0x0

    .line 440
    iput-boolean v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->isAccessoryViewAdded:Z

    .line 442
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onScriptEnd()V
    .locals 2

    .line 1946
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1947
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$5Qktq0WDVtMQEWyxWUCaBuqMJWU;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$5Qktq0WDVtMQEWyxWUCaBuqMJWU;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    const-string v0, "Pzk2GhUnNxoMNAE="

    .line 1838
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKBw8nIAkXMDYMBgQPCVY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1841
    :try_start_0
    iget-boolean v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsGettedDeviceInfo:Z

    if-nez v2, :cond_0

    const-string v2, "BQAEIQ=="

    .line 1842
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMSI:Ljava/lang/String;

    const-string v2, "BQASIQ=="

    .line 1843
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMEI:Ljava/lang/String;

    const-string v2, "Hy4lDQQaDA=="

    .line 1844
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenX:I

    const-string v2, "Hy4lDQQaDQ=="

    .line 1845
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenY:I

    const-string v2, "KCg5GwgALSwVLQ=="

    .line 1846
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->densityDpi:I

    .line 1847
    iput-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsGettedDeviceInfo:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_0

    :catch_0
    const-string v2, "Pzk2GhUnNxoMNAFDBAc9E1NCRnIjIDoJDxA="

    .line 1850
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "F2YKSCQGJgcX"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 1855
    :goto_0
    invoke-super {p0, p1, p2, p3}, Lcom/framework/starlib/service/FloatMonkService;->onStartCommand(Landroid/content/Intent;II)I

    if-ne v2, v1, :cond_2

    .line 1864
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string p2, "Yz4zCwAGMEcpCSUxJEY9HkFEV1wFIzEHTx06AQ=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p2, "EwMEGAgYIDc="

    .line 1869
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1870
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result p2

    const/4 p3, 0x2

    if-le p2, p3, :cond_1

    .line 1871
    aget-object p2, p1, v0

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMSI:Ljava/lang/String;

    .line 1872
    aget-object p2, p1, v1

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMEI:Ljava/lang/String;

    .line 1873
    aget-object p2, p1, p3

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->CLNG(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenX:I

    const/4 p2, 0x3

    .line 1874
    aget-object p2, p1, p2

    invoke-virtual {p0, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->CLNG(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenY:I

    const/4 p2, 0x4

    .line 1875
    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService;->CLNG(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->densityDpi:I

    .line 1876
    iput-boolean v1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IsGettedDeviceInfo:Z

    .line 1881
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string p2, "Yz4zCwAGMEcpCSUxJEY+FVdjV0UeODlGCBo9"

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string p2, "fQ=="

    .line 1883
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_2
    const-string p1, "GCgkHCMdOgxFDTgwIg=="

    .line 1890
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "F2YK"

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMSI:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "GCgkHCMdOgxFDTgmIg=="

    .line 1891
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneIMEI:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "GCgkHCMdOgxFFB0MBQw9BEBVV18U"

    .line 1892
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenX:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "GCgkHCMdOgxFFB0MBQw9BEBVV18V"

    .line 1893
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->PhoneScreenY:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "GCgkHCMdOgxFIBANGAAaHnZAWw=="

    .line 1894
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->densityDpi:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "Djg+BAVaAi03FzwsJUc8In51c2IJ"

    .line 1896
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public setRedDotVisibility(Z)V
    .locals 1

    .line 313
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/view/FloatLayout;->setRedDotVisibility(Z)V

    return-void
.end method

.method public showErrorDialog(ILjava/lang/String;)V
    .locals 1

    const-string p1, "PyglHggXMQ=="

    .line 2072
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "PyU4H0EQPQkJKxJDDRwABEZZXV8="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2074
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "qen+jcH2GY/s/ZDUzo/419W5uhmlwfiAy9B9"

    .line 2075
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2076
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string p2, "q+/tgMv5"

    .line 2077
    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$10;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$10;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2082
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 2083
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_0

    .line 2084
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7f6

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 2086
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7d3

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    .line 2088
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public showOtherDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string p1, "PyglHggXMQ=="

    .line 2093
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "PyU4H0EQPQkJKxJDDRwABEZZXV8="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2094
    new-instance p1, Landroid/app/AlertDialog$Builder;

    const v0, 0x7f0e0002

    invoke-direct {p1, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const v0, 0x7f0d0039

    .line 2095
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 2096
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2097
    new-instance p2, Lcom/lineagem/pronew/service/FloatingViewService$11;

    invoke-direct {p2, p0}, Lcom/lineagem/pronew/service/FloatingViewService$11;-><init>(Lcom/lineagem/pronew/service/FloatingViewService;)V

    const v0, 0x7f0d0041

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2102
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 2103
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_0

    .line 2104
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7f6

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 2106
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7d3

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    .line 2108
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const v0, 0x106000b

    invoke-virtual {p2, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 2109
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 p2, -0x1

    .line 2110
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lineagem/pronew/service/FloatingViewService;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f050040

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method
