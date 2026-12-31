.class public final synthetic L㘋/ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:L㘋/ܟ;

.field public final synthetic ⵢ:I


# direct methods
.method public synthetic constructor <init>(L㘋/ܟ;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㘋/ᝠ;->ܟ:L㘋/ܟ;

    iput p2, p0, L㘋/ᝠ;->ⵢ:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㘋/ᝠ;->ܟ:L㘋/ܟ;

    iget v1, p0, L㘋/ᝠ;->ⵢ:I

    invoke-static {v0, v1}, L㘋/ܟ;->ܟ(L㘋/ܟ;I)V

    return-void
.end method
