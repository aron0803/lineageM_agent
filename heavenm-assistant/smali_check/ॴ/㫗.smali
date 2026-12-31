.class public final synthetic Lॴ/㫗;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic ᡋ:L㚠/ⰼ$Ⲩ;

.field public final synthetic ⰼ:Lᮋ/Խ;

.field public final synthetic Ⲩ:Lॴ/Խ;


# direct methods
.method public synthetic constructor <init>(Lॴ/Խ;L㚠/ⰼ$Ⲩ;Lᮋ/Խ;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lॴ/㫗;->Ⲩ:Lॴ/Խ;

    iput-object p2, p0, Lॴ/㫗;->ᡋ:L㚠/ⰼ$Ⲩ;

    iput-object p3, p0, Lॴ/㫗;->ⰼ:Lᮋ/Խ;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 4

    .line 1
    iget-object v0, p0, Lॴ/㫗;->Ⲩ:Lॴ/Խ;

    iget-object v1, p0, Lॴ/㫗;->ᡋ:L㚠/ⰼ$Ⲩ;

    iget-object v2, p0, Lॴ/㫗;->ⰼ:Lᮋ/Խ;

    invoke-static {v0, v1, v2}, Lॴ/Խ;->䀻(Lॴ/Խ;L㚠/ⰼ$Ⲩ;Lᮋ/Խ;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
