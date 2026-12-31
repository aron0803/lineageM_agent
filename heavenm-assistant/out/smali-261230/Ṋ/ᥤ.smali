.class public final synthetic LṊ/ᥤ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic え:Lcom/lineagem/botv3/model/㪷;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/㪷;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LṊ/ᥤ;->え:Lcom/lineagem/botv3/model/㪷;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1
    iget-object v0, p0, LṊ/ᥤ;->え:Lcom/lineagem/botv3/model/㪷;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Long;

    invoke-static {v0, p1, p2}, LṊ/䋟;->ᡨ(Lcom/lineagem/botv3/model/㪷;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
