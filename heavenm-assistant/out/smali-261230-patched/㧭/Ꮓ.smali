.class public final synthetic L㧭/Ꮓ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㸹/㔜$え;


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
    check-cast p1, Lcom/lineagem/botv3/model/ኑ;

    invoke-static {p1}, Lcom/lineagem/botv3/service/FloatingViewService;->㥳(Lcom/lineagem/botv3/model/ኑ;)Z

    move-result p1

    return p1
.end method
