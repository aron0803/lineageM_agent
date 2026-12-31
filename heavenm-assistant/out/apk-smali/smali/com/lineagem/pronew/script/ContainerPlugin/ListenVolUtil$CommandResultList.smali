.class public Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;
.super Ljava/lang/Object;
.source "ListenVolUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CommandResultList"
.end annotation


# instance fields
.field public errorMsg:Ljava/lang/String;

.field public result:I

.field public successMsg:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;->result:I

    return-void
.end method

.method public constructor <init>(ILjava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;->result:I

    .line 245
    iput-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;->successMsg:Ljava/util/List;

    .line 246
    iput-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;->errorMsg:Ljava/lang/String;

    return-void
.end method
