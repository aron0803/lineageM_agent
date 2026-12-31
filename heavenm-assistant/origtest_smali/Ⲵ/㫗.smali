.class public final synthetic LⲴ/㫗;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:LⲴ/Խ;

.field public final synthetic ⰼ:Ljava/lang/String;

.field public final synthetic 㷘:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(LⲴ/Խ;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LⲴ/㫗;->ᡋ:LⲴ/Խ;

    iput-object p2, p0, LⲴ/㫗;->ⰼ:Ljava/lang/String;

    iput-object p3, p0, LⲴ/㫗;->㷘:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, LⲴ/㫗;->ᡋ:LⲴ/Խ;

    iget-object v1, p0, LⲴ/㫗;->ⰼ:Ljava/lang/String;

    iget-object v2, p0, LⲴ/㫗;->㷘:Ljava/lang/String;

    invoke-static {v0, v1, v2}, LⲴ/Խ;->㧷(LⲴ/Խ;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
