.class public final synthetic Lᖙ/㔜;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic 㟽:Lᖙ/ᓤ;


# direct methods
.method public synthetic constructor <init>(Lᖙ/ᓤ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᖙ/㔜;->㟽:Lᖙ/ᓤ;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 1
    iget-object v0, p0, Lᖙ/㔜;->㟽:Lᖙ/ᓤ;

    invoke-static {v0}, Lᖙ/ᓤ;->え(Lᖙ/ᓤ;)V

    return-void
.end method
