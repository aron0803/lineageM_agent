.class public final synthetic L䉗/䀂;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic ᝠ:Lcom/lineagem/botv3/model/Ȿ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/Ȿ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L䉗/䀂;->ᝠ:Lcom/lineagem/botv3/model/Ȿ;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1
    iget-object v0, p0, L䉗/䀂;->ᝠ:Lcom/lineagem/botv3/model/Ȿ;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Long;

    invoke-static {v0, p1, p2}, L䉗/ढ;->ቸ(Lcom/lineagem/botv3/model/Ȿ;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
