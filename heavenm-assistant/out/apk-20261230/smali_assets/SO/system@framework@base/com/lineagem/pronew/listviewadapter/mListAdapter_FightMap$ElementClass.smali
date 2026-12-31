.class public Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;
.super Ljava/lang/Object;
.source "mListAdapter_FightMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ElementClass"
.end annotation


# instance fields
.field public Name:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Name"
    .end annotation
.end field

.field public Type:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Type"
    .end annotation
.end field

.field public Value:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Value"
    .end annotation
.end field

.field final synthetic this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 85
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    .line 87
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Type:Ljava/lang/String;

    .line 89
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    return-void
.end method
