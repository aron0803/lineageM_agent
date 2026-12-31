.class public Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "sQuestDataClass"
.end annotation


# instance fields
.field public ID:I

.field public Name:Ljava/lang/String;

.field public TypeID:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 322
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestDataClass;->Name:Ljava/lang/String;

    return-void
.end method
