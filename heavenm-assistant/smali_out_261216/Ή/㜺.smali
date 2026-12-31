.class public final synthetic LΉ/㜺;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lᕝ/ҝ$ᝠ;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    check-cast p1, Lcom/lineagem/botv3/model/㰚;

    invoke-static {p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ల(Lcom/lineagem/botv3/model/㰚;)Z

    move-result p1

    return p1
.end method
