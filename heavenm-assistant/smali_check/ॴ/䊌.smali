.class public final synthetic Lॴ/䊌;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic ᡋ:Ljava/util/HashMap;

.field public final synthetic Ⲩ:Lॴ/Խ;


# direct methods
.method public synthetic constructor <init>(Lॴ/Խ;Ljava/util/HashMap;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lॴ/䊌;->Ⲩ:Lॴ/Խ;

    iput-object p2, p0, Lॴ/䊌;->ᡋ:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lॴ/䊌;->Ⲩ:Lॴ/Խ;

    iget-object v1, p0, Lॴ/䊌;->ᡋ:Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Long;

    invoke-static {v0, v1, p1, p2}, Lॴ/Խ;->ཝ(Lॴ/Խ;Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Long;)V

    return-void
.end method
