.class Lcom/lineagem/pronew/service/FloatingViewService$12;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->IndividualDefenseSettingHandle()V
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

    .line 2923
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$12;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2925
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$12;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v0, "HigxGgQHPDsNKwIqBQ0HEVtUR1AgCTIOBBonDTYhARcCBwlV"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->TracePrint(Ljava/lang/String;)V

    .line 2926
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$12;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->RefreshShowIndividualDefenseSetting()V

    return-void
.end method
