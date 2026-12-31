.class public abstract Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;
.super Ljava/lang/Object;
.source "mListAdapter_FightMap.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "DoubleClickListener"
.end annotation


# static fields
.field private static final DEFAULT_QUALIFICATION_SPAN:J = 0xc8L


# instance fields
.field private doubleClickQualificationSpanInMillis:J

.field final synthetic this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

.field private timestampLastClick:J


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V
    .locals 2

    .line 282
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0xc8

    .line 283
    iput-wide v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->doubleClickQualificationSpanInMillis:J

    const-wide/16 v0, 0x0

    .line 284
    iput-wide v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->timestampLastClick:J

    return-void
.end method

.method public constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;J)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    iput-wide p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->doubleClickQualificationSpanInMillis:J

    const-wide/16 p1, 0x0

    .line 289
    iput-wide p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->timestampLastClick:J

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 294
    iget-wide v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->timestampLastClick:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->timestampLastClick:J

    sub-long/2addr v0, v4

    iget-wide v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->doubleClickQualificationSpanInMillis:J

    cmp-long v6, v0, v4

    if-gez v6, :cond_0

    .line 295
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->onDoubleClick(Landroid/view/View;)V

    .line 296
    iput-wide v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->timestampLastClick:J

    goto :goto_0

    .line 298
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;->timestampLastClick:J

    :goto_0
    return-void
.end method

.method public abstract onDoubleClick(Landroid/view/View;)V
.end method
