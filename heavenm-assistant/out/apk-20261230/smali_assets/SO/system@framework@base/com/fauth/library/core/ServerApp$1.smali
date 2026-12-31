.class Lcom/fauth/library/core/ServerApp$1;
.super Ljava/lang/Object;

# interfaces
.implements Lokhttp3/Authenticator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fauth/library/core/ServerApp;->setProxyRadio(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fauth/library/core/ServerApp;


# direct methods
.method constructor <init>(Lcom/fauth/library/core/ServerApp;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/ServerApp$1;->this$0:Lcom/fauth/library/core/ServerApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public authenticate(Lokhttp3/Route;Lokhttp3/Response;)Lokhttp3/Request;
    .locals 1

    iget-object p1, p0, Lcom/fauth/library/core/ServerApp$1;->this$0:Lcom/fauth/library/core/ServerApp;

    invoke-static {p1}, Lcom/fauth/library/core/ServerApp;->access$000(Lcom/fauth/library/core/ServerApp;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/fauth/library/core/ServerApp$1;->this$0:Lcom/fauth/library/core/ServerApp;

    invoke-static {v0}, Lcom/fauth/library/core/ServerApp;->access$100(Lcom/fauth/library/core/ServerApp;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lokhttp3/Credentials;->basic(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object p2

    const-string v0, "Proxy-Authorization"

    invoke-virtual {p2, v0, p1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method
