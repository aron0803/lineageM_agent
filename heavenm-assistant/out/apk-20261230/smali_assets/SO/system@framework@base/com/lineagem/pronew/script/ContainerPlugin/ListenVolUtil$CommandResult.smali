.class public Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResult;
.super Ljava/lang/Object;
.source "ListenVolUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CommandResult"
.end annotation


# instance fields
.field public errorMsg:Ljava/lang/String;

.field public result:I

.field public successMsg:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResult;->result:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResult;->result:I

    .line 225
    iput-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResult;->successMsg:Ljava/lang/String;

    .line 226
    iput-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResult;->errorMsg:Ljava/lang/String;

    return-void
.end method
