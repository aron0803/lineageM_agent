.class public Lcom/lineagem/pronew/script/ZScriptThread;
.super Lcom/framework/starlib/BaseScriptThread;
.source "ZScriptThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;
    }
.end annotation


# static fields
.field public static IsPhoneVertical:I


# instance fields
.field public ApiPort:I

.field private BoardnewtoastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

.field public BotPackageName:Ljava/lang/String;

.field ChangeRoleEquipList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private CoorToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;

.field public DensityDpi:I

.field public FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

.field public GetScreenX:I

.field public GetScreenY:I

.field private IsShowedCoor:Z

.field public LastShowContent:Ljava/lang/String;

.field public LastShowLeftTime:J

.field public PhoneIMEI:Ljava/lang/String;

.field public PhoneIMSI:Ljava/lang/String;

.field TPackageName:Ljava/lang/String;

.field 重啟切換角色:Z

.field 重啟切換角色後取倉:Z

.field 顯示外掛操作提示:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 3

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/BaseScriptThread;-><init>(Landroid/content/Context;Lcom/framework/starlib/service/FloatMonkService;)V

    const-string p1, ""

    .line 56
    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->PhoneIMSI:Ljava/lang/String;

    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->PhoneIMEI:Ljava/lang/String;

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenX:I

    iput v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenY:I

    .line 58
    iput v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->ApiPort:I

    const-wide/16 v1, 0x0

    .line 59
    iput-wide v1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->LastShowLeftTime:J

    .line 60
    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->LastShowContent:Ljava/lang/String;

    .line 61
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->重啟切換角色:Z

    .line 62
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->重啟切換角色後取倉:Z

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->顯示外掛操作提示:Z

    .line 64
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->ChangeRoleEquipList:Ljava/util/List;

    .line 68
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->IsShowedCoor:Z

    const-string p1, "LyI6RgYVOQkLLRRNBwAAAlNXV1w="

    .line 69
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->TPackageName:Ljava/lang/String;

    .line 73
    iput-object p2, p0, Lcom/lineagem/pronew/script/ZScriptThread;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    return-void
.end method

.method static synthetic access$000(Lcom/lineagem/pronew/script/ZScriptThread;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->IsShowedCoor:Z

    return p0
.end method

.method static synthetic access$002(Lcom/lineagem/pronew/script/ZScriptThread;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->IsShowedCoor:Z

    return p1
.end method


# virtual methods
.method public BoardshowMessage(Ljava/lang/String;II)V
    .locals 2

    .line 243
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 245
    new-instance v1, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$7Yve48zvu20V_iSieWTQTkJ9WV8;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$7Yve48zvu20V_iSieWTQTkJ9WV8;-><init>(Lcom/lineagem/pronew/script/ZScriptThread;Ljava/lang/String;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public CStr(I)Ljava/lang/String;
    .locals 0

    .line 202
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public CoorshowMessage(Ljava/lang/String;II)V
    .locals 2

    .line 258
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 260
    new-instance v1, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$VjA6fZW-Etap6cpY79zo10bgKd0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/lineagem/pronew/script/-$$Lambda$ZScriptThread$VjA6fZW-Etap6cpY79zo10bgKd0;-><init>(Lcom/lineagem/pronew/script/ZScriptThread;Ljava/lang/String;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public GeCoreType()I
    .locals 5

    const-string v0, "KygjGBMbJEgXK1sTGQYKElFEHFI8OHkJAx0="

    .line 111
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 114
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-lez v1, :cond_1

    .line 116
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v4, "NHVh"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-le v1, v3, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "LT86"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-le v0, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_0
    return v2
.end method

.method public GetScreenSize()Ljava/lang/String;
    .locals 8

    const-string v0, "OyB3GwgOMQ=="

    .line 88
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 90
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, ""

    if-lez v1, :cond_3

    .line 92
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v1, v2

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "NA=="

    .line 93
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const-string v6, " "

    const/4 v7, -0x1

    if-le v5, v7, :cond_1

    const-string v5, "LSF3GwgOMQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-le v5, v7, :cond_1

    .line 94
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "HCUuGwgXNQRFNxwZDlM="

    .line 95
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-virtual {v1, v6, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 98
    :cond_1
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-le v5, v7, :cond_0

    const-string v5, "PiQzDUEHPRIA"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-le v5, v7, :cond_0

    .line 99
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "AzsyGhMdMA1FNxwZDlM="

    .line 100
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 101
    invoke-virtual {v1, v6, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v2, v1

    :cond_3
    return-object v2
.end method

.method public HideCoor()V
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->CoorToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;

    if-nez v0, :cond_0

    goto :goto_0

    .line 274
    :cond_0
    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->hide()V

    :goto_0
    const/4 v0, 0x0

    .line 276
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->IsShowedCoor:Z

    return-void
.end method

.method public KillGame()V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->TPackageName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->killApp(Ljava/lang/String;)V

    return-void
.end method

.method public LogEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ZA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ZXc="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 287
    iget-boolean p2, p0, Lcom/lineagem/pronew/script/ZScriptThread;->顯示外掛操作提示:Z

    if-eqz p2, :cond_0

    .line 288
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    .line 292
    iput-object p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->LastShowContent:Ljava/lang/String;

    const/16 p2, 0x44

    const/16 v0, 0x1f4

    .line 293
    invoke-virtual {p0, p1, p2, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->NewshowMessage(Ljava/lang/String;II)V

    .line 294
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ZScriptThread;->Time()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->LastShowLeftTime:J

    :cond_0
    return-void
.end method

.method public ShowNotify(Ljava/lang/String;)V
    .locals 2

    .line 309
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    const/16 v0, 0x44

    const/16 v1, 0x1f4

    .line 312
    invoke-virtual {p0, p1, v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->NewshowMessage(Ljava/lang/String;II)V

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

.method protected getAppName()Ljava/lang/String;
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0d0031

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResStr(I)Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getTag()Ljava/lang/String;
    .locals 1

    const-string v0, "CCg1HQY="

    .line 78
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$BoardshowMessage$0$ZScriptThread(Ljava/lang/String;II)V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->BoardnewtoastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    if-nez v0, :cond_0

    .line 247
    new-instance v0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->BoardnewtoastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    .line 251
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->BoardnewtoastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    const/16 v1, 0x7d0

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->show(Ljava/lang/CharSequence;III)V

    return-void
.end method

.method public synthetic lambda$CoorshowMessage$1$ZScriptThread(Ljava/lang/String;II)V
    .locals 2

    .line 261
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->CoorToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;

    if-nez v0, :cond_0

    .line 262
    new-instance v0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->CoorToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;

    .line 266
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->CoorToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;

    const/16 v1, 0x7d0

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->show(Ljava/lang/CharSequence;III)V

    return-void
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x3e8

    if-ge v1, v2, :cond_1

    .line 228
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "F2YK"

    const/16 v4, 0x1f4

    if-le v2, v4, :cond_0

    .line 229
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    invoke-virtual {p2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 234
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public run()V
    .locals 6

    const-string v0, "qdjIjerh"

    .line 127
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ZScriptThread;->scriptStart()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "qdjIjerhsczUouD0WQ=="

    .line 130
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "Kis="

    .line 134
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    .line 138
    :try_start_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenSize()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, -0x4a7b84f2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v2, v3, :cond_2

    const v3, 0x788f713c

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "fX9vWFZGZA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const-string v2, "e39nWVNMZA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    :cond_3
    :goto_0
    const-string v0, "q/7sj9TF"

    if-eqz v1, :cond_5

    if-ne v1, v5, :cond_4

    .line 144
    :try_start_1
    sput v4, Lcom/lineagem/pronew/script/ZScriptThread;->IsPhoneVertical:I

    goto :goto_1

    .line 148
    :cond_4
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "q9b5jej5ssXBrNLAjff+goiW3Y3E"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenX:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "NA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenY:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "o/Heh938"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ZScriptThread;->GetScreenSize()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "o/Hege3bvMLBaJLnyo/d8telrdTH2LDh2JHjzQ=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x9c4

    .line 149
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->delay(I)V

    .line 156
    new-instance v0, Ljava/lang/InterruptedException;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 140
    :cond_5
    sput v5, Lcom/lineagem/pronew/script/ZScriptThread;->IsPhoneVertical:I

    const-string v1, "BT4UBA4BMDgNKxsG"

    .line 141
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    .line 161
    :goto_1
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ZScriptThread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "pdvcjcb/"

    .line 162
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    .line 163
    new-instance v1, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;

    invoke-direct {v1, p0, p0}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;-><init>(Lcom/lineagem/pronew/script/ZScriptThread;Lcom/lineagem/pronew/script/ZScriptThread;)V

    .line 164
    invoke-virtual {v1}, Lcom/lineagem/pronew/script/ZScriptThread$ScriptMain;->Start()V

    const-string v1, "qePbjunk"

    .line 165
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    .line 166
    iget-boolean v1, p0, Lcom/lineagem/pronew/script/ZScriptThread;->重啟切換角色:Z

    if-ne v1, v5, :cond_6

    .line 170
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pcrajfTrseDiovr4g878j7uC2pnhqPny"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/script/ZScriptThread;->LogEx(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x3e8

    .line 171
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/script/ZScriptThread;->delay(I)V

    .line 173
    iput-boolean v4, p0, Lcom/lineagem/pronew/script/ZScriptThread;->重啟切換角色:Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 182
    :catch_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "F2YKSChUNQVFLRsXDhscEkJEV1V+Y3lGTw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 185
    :cond_6
    iget-object v0, p0, Lcom/lineagem/pronew/script/ZScriptThread;->FloatingUI:Lcom/lineagem/pronew/service/FloatingViewService;

    if-eqz v0, :cond_7

    .line 186
    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->HideMoping()V

    :cond_7
    const-string v0, "CiQ5ARIc"

    .line 189
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/script/ZScriptThread;->TracePrint(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ZScriptThread;->scriptEnd()V

    return-void
.end method
