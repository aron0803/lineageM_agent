.class public Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MakeItemListClass"
.end annotation


# instance fields
.field public ItemName:Ljava/lang/String;

.field public MainType:Ljava/lang/String;

.field public Raw:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$MakeItemRawListClass;",
            ">;"
        }
    .end annotation
.end field

.field public SubType:Ljava/lang/String;

.field public UpType:Ljava/lang/String;

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 382
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$MakeItemListClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
