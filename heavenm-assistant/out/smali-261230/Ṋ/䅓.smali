.class public final synthetic LṊ/䅓;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic え:LṊ/䋟;

.field public final synthetic 㟽:Ljava/util/HashMap;


# direct methods
.method public synthetic constructor <init>(LṊ/䋟;Ljava/util/HashMap;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LṊ/䅓;->え:LṊ/䋟;

    iput-object p2, p0, LṊ/䅓;->㟽:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget-object v0, p0, LṊ/䅓;->え:LṊ/䋟;

    iget-object v1, p0, LṊ/䅓;->㟽:Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Long;

    invoke-static {v0, v1, p1, p2}, LṊ/䋟;->㥎(LṊ/䋟;Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/Long;)V

    return-void
.end method
