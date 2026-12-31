.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;
.super Landroid/os/AsyncTask;
.source "mListAdapter_FightMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "YesNoDialogBoxTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field TmpContent:Ljava/lang/String;

.field final synthetic this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V
    .locals 0

    .line 1279
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, ""

    .line 1280
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->TmpContent:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    const/4 v0, 0x0

    .line 1284
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->TmpContent:Ljava/lang/String;

    .line 1285
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "qtX4jfHSs8rfrN/ujuHEjquU1orpqe/jh/rPjszbnNj1VmRt"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->TmpContent:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->WaitYesNoMsgBox(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1279
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->doInBackground([Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2

    .line 1291
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1292
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->RecordPos:I

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1293
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 1297
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    .line 1298
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1279
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
