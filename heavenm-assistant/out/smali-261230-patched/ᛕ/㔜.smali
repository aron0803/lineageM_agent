.class public final synthetic Lᛕ/㔜;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic 㟽:Lᛕ/ᓤ;


# direct methods
.method public synthetic constructor <init>(Lᛕ/ᓤ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᛕ/㔜;->㟽:Lᛕ/ᓤ;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 1
    iget-object v0, p0, Lᛕ/㔜;->㟽:Lᛕ/ᓤ;

    invoke-static {v0}, Lᛕ/ᓤ;->㪷(Lᛕ/ᓤ;)V

    return-void
.end method
