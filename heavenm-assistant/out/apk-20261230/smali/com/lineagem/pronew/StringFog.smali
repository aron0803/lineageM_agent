.class public final Lcom/lineagem/pronew/StringFog;
.super Ljava/lang/Object;
.source "StringFog.java"


# static fields
.field private static final IMPL:Lcom/github/megatronking/stringfog/xor/StringFogImpl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Lcom/github/megatronking/stringfog/xor/StringFogImpl;

    invoke-direct {v0}, Lcom/github/megatronking/stringfog/xor/StringFogImpl;-><init>()V

    sput-object v0, Lcom/lineagem/pronew/StringFog;->IMPL:Lcom/github/megatronking/stringfog/xor/StringFogImpl;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decrypt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 17
    sget-object v0, Lcom/lineagem/pronew/StringFog;->IMPL:Lcom/github/megatronking/stringfog/xor/StringFogImpl;

    const-string v1, "LMWhatTheDucking2021"

    invoke-virtual {v0, p0, v1}, Lcom/github/megatronking/stringfog/xor/StringFogImpl;->decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encrypt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 13
    sget-object v0, Lcom/lineagem/pronew/StringFog;->IMPL:Lcom/github/megatronking/stringfog/xor/StringFogImpl;

    const-string v1, "LMWhatTheDucking2021"

    invoke-virtual {v0, p0, v1}, Lcom/github/megatronking/stringfog/xor/StringFogImpl;->encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static overflow(Ljava/lang/String;)Z
    .locals 2

    .line 21
    sget-object v0, Lcom/lineagem/pronew/StringFog;->IMPL:Lcom/github/megatronking/stringfog/xor/StringFogImpl;

    const-string v1, "LMWhatTheDucking2021"

    invoke-virtual {v0, p0, v1}, Lcom/github/megatronking/stringfog/xor/StringFogImpl;->overflow(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
