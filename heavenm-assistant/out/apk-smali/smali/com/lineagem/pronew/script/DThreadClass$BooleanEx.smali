.class public Lcom/lineagem/pronew/script/DThreadClass$BooleanEx;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BooleanEx"
.end annotation


# instance fields
.field public final False:I

.field public final Null:I

.field public final True:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$BooleanEx;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 35
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$BooleanEx;->True:I

    const/4 p1, 0x0

    .line 36
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$BooleanEx;->False:I

    const/4 p1, -0x1

    .line 37
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$BooleanEx;->Null:I

    return-void
.end method
