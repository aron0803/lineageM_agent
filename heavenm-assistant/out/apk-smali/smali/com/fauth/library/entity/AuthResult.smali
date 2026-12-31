.class public Lcom/fauth/library/entity/AuthResult;
.super Ljava/lang/Object;


# instance fields
.field private code:Ljava/lang/Integer;

.field private endtime:Ljava/lang/Integer;

.field private msg:Ljava/lang/String;

.field private remainingtimes:Ljava/lang/Integer;

.field private servertime:Ljava/lang/Integer;

.field private status:Ljava/lang/Integer;

.field private token:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/entity/AuthResult;->code:Ljava/lang/Integer;

    return-object v0
.end method

.method public getEndtime()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/entity/AuthResult;->endtime:Ljava/lang/Integer;

    return-object v0
.end method

.method public getMsg()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/entity/AuthResult;->msg:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public getRemainingtimes()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/entity/AuthResult;->remainingtimes:Ljava/lang/Integer;

    return-object v0
.end method

.method public getServertime()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/entity/AuthResult;->servertime:Ljava/lang/Integer;

    return-object v0
.end method

.method public getStatus()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/entity/AuthResult;->status:Ljava/lang/Integer;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fauth/library/entity/AuthResult;->token:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/entity/AuthResult;->code:Ljava/lang/Integer;

    return-void
.end method

.method public setEndtime(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/entity/AuthResult;->endtime:Ljava/lang/Integer;

    return-void
.end method

.method public setMsg(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/entity/AuthResult;->msg:Ljava/lang/String;

    return-void
.end method

.method public setRemainingtimes(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/entity/AuthResult;->remainingtimes:Ljava/lang/Integer;

    return-void
.end method

.method public setServertime(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/entity/AuthResult;->servertime:Ljava/lang/Integer;

    return-void
.end method

.method public setStatus(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/entity/AuthResult;->status:Ljava/lang/Integer;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/entity/AuthResult;->token:Ljava/lang/String;

    return-void
.end method
