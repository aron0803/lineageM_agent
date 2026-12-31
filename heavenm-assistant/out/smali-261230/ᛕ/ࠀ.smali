.class public final synthetic Lᛕ/ࠀ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:Lᛕ/㪷;

.field public final synthetic 㟽:Lᛕ/ᥤ;


# direct methods
.method public synthetic constructor <init>(Lᛕ/ᥤ;Lᛕ/㪷;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᛕ/ࠀ;->㟽:Lᛕ/ᥤ;

    iput-object p2, p0, Lᛕ/ࠀ;->ࠀ:Lᛕ/㪷;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lᛕ/ࠀ;->㟽:Lᛕ/ᥤ;

    iget-object v1, p0, Lᛕ/ࠀ;->ࠀ:Lᛕ/㪷;

    invoke-static {v0, v1}, Lᛕ/ᥤ;->ᥤ(Lᛕ/ᥤ;Lᛕ/㪷;)V

    return-void
.end method
