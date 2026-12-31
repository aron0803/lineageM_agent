.class public final synthetic L䉗/䊑;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic ܟ:Ljava/util/HashMap;

.field public final synthetic ᝠ:L䉗/ढ;


# direct methods
.method public synthetic constructor <init>(L䉗/ढ;Ljava/util/HashMap;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L䉗/䊑;->ᝠ:L䉗/ढ;

    iput-object p2, p0, L䉗/䊑;->ܟ:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget-object v0, p0, L䉗/䊑;->ᝠ:L䉗/ढ;

    iget-object v1, p0, L䉗/䊑;->ܟ:Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Long;

    invoke-static {v0, v1, p1, p2}, L䉗/ढ;->㚎(L䉗/ढ;Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Long;)V

    return-void
.end method
