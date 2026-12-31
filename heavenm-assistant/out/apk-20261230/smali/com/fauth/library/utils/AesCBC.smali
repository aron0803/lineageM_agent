.class public Lcom/fauth/library/utils/AesCBC;
.super Ljava/lang/Object;


# static fields
.field private static instance:Lcom/fauth/library/utils/AesCBC;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/fauth/library/utils/AesCBC;
    .locals 1

    sget-object v0, Lcom/fauth/library/utils/AesCBC;->instance:Lcom/fauth/library/utils/AesCBC;

    if-nez v0, :cond_0

    new-instance v0, Lcom/fauth/library/utils/AesCBC;

    invoke-direct {v0}, Lcom/fauth/library/utils/AesCBC;-><init>()V

    sput-object v0, Lcom/fauth/library/utils/AesCBC;->instance:Lcom/fauth/library/utils/AesCBC;

    :cond_0
    sget-object v0, Lcom/fauth/library/utils/AesCBC;->instance:Lcom/fauth/library/utils/AesCBC;

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public decrypt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    const-string v0, "ASCII"

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p3

    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "AES"

    invoke-direct {v0, p3, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p3, "AES/CBC/PKCS5Padding"

    invoke-static {p3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p3

    new-instance v1, Ljavax/crypto/spec/IvParameterSpec;

    invoke-virtual {p4}, Ljava/lang/String;->getBytes()[B

    move-result-object p4

    invoke-direct {v1, p4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 p4, 0x2

    invoke-virtual {p3, p4, v0, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    new-instance p4, Lcom/fauth/library/utils/BASE64Decoder;

    invoke-direct {p4}, Lcom/fauth/library/utils/BASE64Decoder;-><init>()V

    invoke-virtual {p4, p1}, Lcom/fauth/library/utils/BASE64Decoder;->decodeBuffer(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p3, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    new-instance p3, Ljava/lang/String;

    invoke-direct {p3, p1, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p3

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public encrypt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string p2, "AES/CBC/PKCS5Padding"

    invoke-static {p2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "AES"

    invoke-direct {v0, p3, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance p3, Ljavax/crypto/spec/IvParameterSpec;

    invoke-virtual {p4}, Ljava/lang/String;->getBytes()[B

    move-result-object p4

    invoke-direct {p3, p4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 p4, 0x1

    invoke-virtual {p2, p4, v0, p3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    new-instance p2, Lcom/fauth/library/utils/BASE64Encoder;

    invoke-direct {p2}, Lcom/fauth/library/utils/BASE64Encoder;-><init>()V

    invoke-virtual {p2, p1}, Lcom/fauth/library/utils/BASE64Encoder;->encode([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
