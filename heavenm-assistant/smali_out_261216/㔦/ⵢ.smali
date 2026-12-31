.class public final synthetic L㔦/ⵢ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:L㔦/䀂;

.field public final synthetic ⵢ:L㔦/Ȿ;


# direct methods
.method public synthetic constructor <init>(L㔦/䀂;L㔦/Ȿ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㔦/ⵢ;->ܟ:L㔦/䀂;

    iput-object p2, p0, L㔦/ⵢ;->ⵢ:L㔦/Ȿ;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㔦/ⵢ;->ܟ:L㔦/䀂;

    iget-object v1, p0, L㔦/ⵢ;->ⵢ:L㔦/Ȿ;

    invoke-static {v0, v1}, L㔦/䀂;->䀂(L㔦/䀂;L㔦/Ȿ;)V

    return-void
.end method
