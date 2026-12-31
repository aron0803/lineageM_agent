.class public final synthetic LṊ/ᓤ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic ࠀ:Lᆞ/䋟;

.field public final synthetic え:LṊ/䋟;

.field public final synthetic 㟽:L㸹/ࠀ$え;


# direct methods
.method public synthetic constructor <init>(LṊ/䋟;L㸹/ࠀ$え;Lᆞ/䋟;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LṊ/ᓤ;->え:LṊ/䋟;

    iput-object p2, p0, LṊ/ᓤ;->㟽:L㸹/ࠀ$え;

    iput-object p3, p0, LṊ/ᓤ;->ࠀ:Lᆞ/䋟;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 4

    .line 1
    iget-object v0, p0, LṊ/ᓤ;->え:LṊ/䋟;

    iget-object v1, p0, LṊ/ᓤ;->㟽:L㸹/ࠀ$え;

    iget-object v2, p0, LṊ/ᓤ;->ࠀ:Lᆞ/䋟;

    invoke-static {v0, v1, v2}, LṊ/䋟;->ຟ(LṊ/䋟;L㸹/ࠀ$え;Lᆞ/䋟;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
