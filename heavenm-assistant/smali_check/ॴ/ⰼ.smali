.class public final synthetic Lॴ/ⰼ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic Ⲩ:Lcom/lineagem/botv3/model/ᜩ;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/ᜩ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lॴ/ⰼ;->Ⲩ:Lcom/lineagem/botv3/model/ᜩ;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1
    iget-object v0, p0, Lॴ/ⰼ;->Ⲩ:Lcom/lineagem/botv3/model/ᜩ;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Long;

    invoke-static {v0, p1, p2}, Lॴ/Խ;->ϖ(Lcom/lineagem/botv3/model/ᜩ;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
