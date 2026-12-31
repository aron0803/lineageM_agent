.class public final synthetic Landroidx/emoji2/text/䊌;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Landroidx/emoji2/text/EmojiCompatInitializer$ᡋ;

.field public final synthetic ⰼ:Landroidx/emoji2/text/㷘$Խ;

.field public final synthetic 㷘:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method public synthetic constructor <init>(Landroidx/emoji2/text/EmojiCompatInitializer$ᡋ;Landroidx/emoji2/text/㷘$Խ;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/emoji2/text/䊌;->ᡋ:Landroidx/emoji2/text/EmojiCompatInitializer$ᡋ;

    iput-object p2, p0, Landroidx/emoji2/text/䊌;->ⰼ:Landroidx/emoji2/text/㷘$Խ;

    iput-object p3, p0, Landroidx/emoji2/text/䊌;->㷘:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Landroidx/emoji2/text/䊌;->ᡋ:Landroidx/emoji2/text/EmojiCompatInitializer$ᡋ;

    iget-object v1, p0, Landroidx/emoji2/text/䊌;->ⰼ:Landroidx/emoji2/text/㷘$Խ;

    iget-object v2, p0, Landroidx/emoji2/text/䊌;->㷘:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-static {v0, v1, v2}, Landroidx/emoji2/text/EmojiCompatInitializer$ᡋ;->ᡋ(Landroidx/emoji2/text/EmojiCompatInitializer$ᡋ;Landroidx/emoji2/text/㷘$Խ;Ljava/util/concurrent/ThreadPoolExecutor;)V

    return-void
.end method
