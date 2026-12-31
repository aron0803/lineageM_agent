.class public final synthetic L㫙/㾪;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Lcom/lineagem/botv3/model/ኑ;

    check-cast p2, Lcom/lineagem/botv3/model/ኑ;

    invoke-static {p1, p2}, L㫙/ჴ;->ࠀ(Lcom/lineagem/botv3/model/ኑ;Lcom/lineagem/botv3/model/ኑ;)I

    move-result p1

    return p1
.end method
