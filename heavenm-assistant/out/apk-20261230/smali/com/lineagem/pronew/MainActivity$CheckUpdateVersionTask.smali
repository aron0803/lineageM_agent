.class public Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;
.super Landroid/os/AsyncTask;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CheckUpdateVersionTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private ApkName:Ljava/lang/String;

.field private Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

.field private DownloadPath:Ljava/lang/String;

.field private MinimumVersion:Ljava/lang/String;

.field private MyVersionName:Ljava/lang/String;

.field private UpdateContent:Ljava/lang/String;

.field private UpdateType:I

.field private VersionStr:Ljava/lang/String;

.field private destFile:Ljava/io/File;

.field private mActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/lineagem/pronew/MainActivity;",
            ">;"
        }
    .end annotation
.end field

.field private mClient:Lokhttp3/OkHttpClient;

.field final synthetic this$0:Lcom/lineagem/pronew/MainActivity;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/MainActivity;Lcom/lineagem/pronew/MainActivity;)V
    .locals 0

    .line 576
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 566
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->destFile:Ljava/io/File;

    const-string p1, ""

    .line 567
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->DownloadPath:Ljava/lang/String;

    .line 568
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->ApkName:Ljava/lang/String;

    .line 569
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->VersionStr:Ljava/lang/String;

    .line 570
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->MinimumVersion:Ljava/lang/String;

    .line 571
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->MyVersionName:Ljava/lang/String;

    .line 572
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->UpdateContent:Ljava/lang/String;

    .line 574
    new-instance p1, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-direct {p1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    .line 577
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->mActivity:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private CheckNewApkName(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    const-string v0, "DgMEOBMbfCkWLRRKNA=="

    .line 715
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Ew=="

    .line 717
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 718
    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-le v3, v6, :cond_0

    .line 719
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CLng(Ljava/lang/String;)J

    move-result-wide p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v2, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, v2, v5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CLng(Ljava/lang/String;)J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    return v5

    .line 723
    :cond_0
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CLng(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CLng(Ljava/lang/String;)J

    move-result-wide p1

    cmp-long v0, v2, p1

    if-gez v0, :cond_1

    return v5

    :cond_1
    return v4
.end method

.method private createHttpClient()Lorg/apache/http/client/HttpClient;
    .locals 3

    .line 732
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    const/16 v1, 0x3a98

    .line 734
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 736
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    const/4 v1, 0x1

    .line 737
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setTcpNoDelay(Lorg/apache/http/params/HttpParams;Z)V

    .line 738
    sget-object v2, Lorg/apache/http/HttpVersion;->HTTP_1_1:Lorg/apache/http/HttpVersion;

    invoke-static {v0, v2}, Lorg/apache/http/params/HttpProtocolParams;->setVersion(Lorg/apache/http/params/HttpParams;Lorg/apache/http/ProtocolVersion;)V

    const-string v2, "GRkRRVk="

    .line 739
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/apache/http/params/HttpProtocolParams;->setContentCharset(Lorg/apache/http/params/HttpParams;Ljava/lang/String;)V

    .line 741
    invoke-static {v0, v1}, Lorg/apache/http/params/HttpProtocolParams;->setUseExpectContinue(Lorg/apache/http/params/HttpParams;Z)V

    .line 742
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    return-object v1
.end method


# virtual methods
.method public BeginUpdateVersionTask()V
    .locals 5

    .line 841
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/MainActivity;

    const v1, 0x7f0800b9

    .line 842
    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const/4 v2, 0x4

    .line 843
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    const v1, 0x7f080017

    .line 844
    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v2, 0x0

    .line 845
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const v1, 0x7f080215

    .line 846
    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    .line 847
    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 848
    new-instance v1, Lcom/lineagem/pronew/MainActivity$UpdateVersionTask;

    iget-object v3, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    iget v4, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->UpdateType:I

    invoke-direct {v1, v3, v0, v4}, Lcom/lineagem/pronew/MainActivity$UpdateVersionTask;-><init>(Lcom/lineagem/pronew/MainActivity;Lcom/lineagem/pronew/MainActivity;I)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 849
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->DownloadPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->ApkName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/MainActivity$UpdateVersionTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public CLng(Ljava/lang/String;)J
    .locals 2

    .line 856
    :try_start_0
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public CloseAlertAfterFixedSecond(Landroid/app/AlertDialog;I)V
    .locals 3

    .line 864
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 865
    new-instance v1, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;

    invoke-direct {v1, p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$3;-><init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;Landroid/app/AlertDialog;)V

    .line 876
    new-instance v2, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;

    invoke-direct {v2, p0, v0, v1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$4;-><init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;Landroid/os/Handler;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    mul-int/lit16 p2, p2, 0x3e8

    int-to-long p1, p2

    .line 882
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public GetMyVersionName()Ljava/lang/String;
    .locals 3

    .line 698
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/MainActivity;

    .line 699
    invoke-virtual {v0}, Lcom/lineagem/pronew/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 700
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 703
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 705
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 707
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public GetMyVersionName2()Ljava/lang/String;
    .locals 3

    .line 582
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/MainActivity;

    .line 583
    invoke-virtual {v0}, Lcom/lineagem/pronew/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 584
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 587
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 589
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 591
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public Printf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 769
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Printf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    .line 773
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public converStreamToAnsiString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 758
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    const-string v2, "Cw9lW1BG"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 759
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    .line 761
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 762
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 764
    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public converStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 747
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 748
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    .line 750
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 751
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 753
    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 7

    const/4 v0, 0x0

    .line 598
    aget-object v1, p1, v0

    const/4 v2, 0x1

    .line 599
    aget-object p1, p1, v2

    .line 605
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-static {p1, v2}, Lcom/lineagem/pronew/MainActivity;->access$002(Lcom/lineagem/pronew/MainActivity;Z)Z

    .line 607
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->GetMyVersionName2()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->MyVersionName:Ljava/lang/String;

    .line 610
    new-instance p1, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {p1, v1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    const-string v1, "DyI5BgQXIAEKKg=="

    .line 611
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "BygyGEw1OAETIQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 613
    :try_start_0
    invoke-direct {p0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->createHttpClient()Lorg/apache/http/client/HttpClient;

    move-result-object v3

    .line 614
    invoke-interface {v3, p1}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object p1

    .line 615
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v3

    .line 616
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object p1

    invoke-interface {p1}, Lorg/apache/http/StatusLine;->getStatusCode()I

    if-eqz v3, :cond_0

    .line 618
    invoke-interface {v3}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object p1

    .line 619
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->converStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 622
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 625
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    .line 631
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-virtual {p1, v1}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->TryDecode(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 635
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "KCwjCQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 637
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "IiIIGwodJA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->UpdateType:I

    .line 638
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "OiglGwgbOjcMIA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, p1, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->MinimumVersion:Ljava/lang/String;

    .line 641
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->VersionStr:Ljava/lang/String;

    .line 642
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "ICQ5Aw=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->DownloadPath:Ljava/lang/String;

    .line 643
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "LT08JgAZMQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->ApkName:Ljava/lang/String;

    .line 644
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Cjson:Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;

    const-string v3, "PD84DggYMQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/lineagem/pronew/script/ScriptPlugin/jsonUtil;->GetJsonStr(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->UpdateContent:Ljava/lang/String;

    .line 646
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const-string v1, "KCIeBiMVNwMCNhoWBQ0="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "F2YKPgQGJwEKKiYXGUlT"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->VersionStr:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 647
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YKJRgiMRoWLRoNJQgDAhIN"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->MyVersionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->VersionStr:Ljava/lang/String;

    const-string v1, "Ew=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CLng(Ljava/lang/String;)J

    move-result-wide v5

    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->MyVersionName:Ljava/lang/String;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CLng(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long p1, v5, v3

    if-lez p1, :cond_1

    .line 650
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 693
    :cond_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 563
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->doInBackground([Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 3

    .line 779
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 780
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/MainActivity;

    .line 783
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/lineagem/pronew/MainActivity;->access$002(Lcom/lineagem/pronew/MainActivity;Z)Z

    .line 785
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz v0, :cond_2

    .line 790
    iget p1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->UpdateType:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 791
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->BeginUpdateVersionTask()V

    goto/16 :goto_0

    :cond_0
    if-nez p1, :cond_2

    .line 795
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 796
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const v2, 0x7f0d003d

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/MainActivity;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->VersionStr:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->Printf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 797
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->UpdateContent:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x108009b

    .line 798
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 799
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const v2, 0x7f0d003f

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/MainActivity;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$1;

    invoke-direct {v2, p0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$1;-><init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 809
    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    const v2, 0x7f0d003e

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/MainActivity;->getResStr(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;

    invoke-direct {v2, p0, v0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask$2;-><init>(Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;Lcom/lineagem/pronew/MainActivity;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 821
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 822
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/16 v0, 0xf

    .line 823
    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->CloseAlertAfterFixedSecond(Landroid/app/AlertDialog;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    const p1, 0x7f08020b

    .line 833
    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bG13jdbGsvDKounjjf/egLu41K3gdw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->this$0:Lcom/lineagem/pronew/MainActivity;

    invoke-virtual {v1}, Lcom/lineagem/pronew/MainActivity;->GetMyVersionName3()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 563
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
