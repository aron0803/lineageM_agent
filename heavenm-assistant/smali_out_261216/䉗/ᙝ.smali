.class public final synthetic L䉗/ᙝ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic ܟ:Lᕝ/ⵢ$ᝠ;

.field public final synthetic ᝠ:L䉗/ढ;

.field public final synthetic ⵢ:Lধ/ढ;


# direct methods
.method public synthetic constructor <init>(L䉗/ढ;Lᕝ/ⵢ$ᝠ;Lধ/ढ;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L䉗/ᙝ;->ᝠ:L䉗/ढ;

    iput-object p2, p0, L䉗/ᙝ;->ܟ:Lᕝ/ⵢ$ᝠ;

    iput-object p3, p0, L䉗/ᙝ;->ⵢ:Lধ/ढ;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 4

    .line 1
    iget-object v0, p0, L䉗/ᙝ;->ᝠ:L䉗/ढ;

    iget-object v1, p0, L䉗/ᙝ;->ܟ:Lᕝ/ⵢ$ᝠ;

    iget-object v2, p0, L䉗/ᙝ;->ⵢ:Lধ/ढ;

    invoke-static {v0, v1, v2}, L䉗/ढ;->ᱭ(L䉗/ढ;Lᕝ/ⵢ$ᝠ;Lধ/ढ;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
