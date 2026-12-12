.class public Lcom/baidubce/services/bos/BosClient;
.super Lcom/baidubce/AbstractBceClient;
.source "BosClient.java"

.field public final static STORAGE_CLASS_COLD:Ljava/lang/String; = "COLD"

.field public final static STORAGE_CLASS_STANDARD:Ljava/lang/String; = "STANDARD"

.field public final static STORAGE_CLASS_STANDARD_IA:Ljava/lang/String; = "STANDARD_IA"

.field private final static bos_handlers:[Lcom/baidubce/http/handler/HttpResponseHandler;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 5
  .line 130
    new-array v0, v0, [Lcom/baidubce/http/handler/HttpResponseHandler;
    new-instance v1, Lcom/baidubce/http/handler/BceMetadataResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/http/handler/BceMetadataResponseHandler;-><init>()V
    const/4 v2, 0
    aput-object v1, v0, v2
    new-instance v1, Lcom/baidubce/http/handler/BosMetadataResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/http/handler/BosMetadataResponseHandler;-><init>()V
    const/4 v2, 1
    aput-object v1, v0, v2
    new-instance v1, Lcom/baidubce/http/handler/BceErrorResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/http/handler/BceErrorResponseHandler;-><init>()V
    const/4 v2, 2
    aput-object v1, v0, v2
    new-instance v1, Lcom/baidubce/services/bos/BosObjectResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/services/bos/BosObjectResponseHandler;-><init>()V
    const/4 v2, 3
    aput-object v1, v0, v2
    new-instance v1, Lcom/baidubce/http/handler/BceJsonResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/http/handler/BceJsonResponseHandler;-><init>()V
    const/4 v2, 4
    aput-object v1, v0, v2
    sput-object v0, Lcom/baidubce/services/bos/BosClient;->bos_handlers:[Lcom/baidubce/http/handler/HttpResponseHandler;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 153
    new-instance v0, Lcom/baidubce/services/bos/BosClientConfiguration;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/BosClientConfiguration;-><init>()V
    invoke-direct { p0, v0 }, Lcom/baidubce/services/bos/BosClient;-><init>(Lcom/baidubce/services/bos/BosClientConfiguration;)V
    return-void
.end method

.method public constructor <init>(Lcom/baidubce/services/bos/BosClientConfiguration;)V
  .registers 3
  .line 163
    sget-object v0, Lcom/baidubce/services/bos/BosClient;->bos_handlers:[Lcom/baidubce/http/handler/HttpResponseHandler;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/AbstractBceClient;-><init>(Lcom/baidubce/BceClientConfiguration;[Lcom/baidubce/http/handler/HttpResponseHandler;)V
    return-void
.end method

.method private addResponseHeaderParameters(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;)V
  .registers 5
    if-eqz p2, :L5
  .line 1891
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getCacheControl()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 1892
    const-string v0, "responseCacheControl"
  .line 1893
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getCacheControl()Ljava/lang/String;
    move-result-object v1
  .line 1892
    invoke-virtual { p1, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 1895
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentDisposition()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L1
  .line 1896
    const-string v0, "responseContentDisposition"
  .line 1897
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentDisposition()Ljava/lang/String;
    move-result-object v1
  .line 1896
    invoke-virtual { p1, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 1899
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentEncoding()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L2
  .line 1900
    const-string v0, "responseContentEncoding"
  .line 1901
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentEncoding()Ljava/lang/String;
    move-result-object v1
  .line 1900
    invoke-virtual { p1, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 1903
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentLanguage()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L3
  .line 1904
    const-string v0, "responseContentLanguage"
  .line 1905
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentLanguage()Ljava/lang/String;
    move-result-object v1
  .line 1904
    invoke-virtual { p1, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 1907
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentType()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L4
  .line 1908
    const-string v0, "responseContentType"
  .line 1909
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getContentType()Ljava/lang/String;
    move-result-object v1
  .line 1908
    invoke-virtual { p1, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L4
  .line 1911
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getExpires()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L5
  .line 1912
    const-string v0, "responseExpires"
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->getExpires()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, v0, p2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L5
    return-void
.end method

.method private assertStringNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
    if-eqz p1, :L1
  .line 1878
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result p1
    if-nez p1, :L0
    return-void
  :L0
  .line 1879
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 1876
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private convertRequestToUrl(Lcom/baidubce/internal/InternalRequest;)Ljava/net/URL;
  .catch Ljava/net/MalformedURLException; { :L7 .. :L8 } :L9
  .registers 8
  .line 1926
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getUri()Ljava/net/URI;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/net/URI;->getPath()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidubce/util/HttpUtils;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 1929
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L0
  .line 1930
    invoke-virtual { v0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 1937
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 1938
    const-string v1, "(?<=/)/"
    const-string v2, "%2F"
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 1939
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/baidubce/services/bos/BosClient;->config:Lcom/baidubce/BceClientConfiguration;
    invoke-virtual { v2 }, Lcom/baidubce/BceClientConfiguration;->getEndpoint()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 1942
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getParameters()Ljava/util/Map;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    const-string v4, "?"
    const-string v5, "&"
    if-eqz v2, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v3, :L2
  .line 1944
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v3, 0
    goto :L3
  :L2
  .line 1947
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L3
  .line 1950
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getParameters()Ljava/util/Map;
    move-result-object v4
    invoke-interface { v4, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
  .line 1951
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { v4 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L4
  .line 1954
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object p1
    const-string v1, "Authorization"
    invoke-interface { p1, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    if-eqz p1, :L7
    if-eqz v3, :L5
  .line 1957
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L5
  .line 1959
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L6
  .line 1961
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "authorization="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { p1 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L7
  .line 1965
    new-instance p1, Ljava/net/URL;
    invoke-direct { p1, v0 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
  :L8
    return-object p1
  :L9
    move-exception p1
  .line 1967
    new-instance v0, Lcom/baidubce/BceClientException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unable to convert request to well formed URL: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
.end method

.method private createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
  .registers 10
  .line 1718
    instance-of v0, p1, Lcom/baidubce/services/bos/model/GenericBucketRequest;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 1719
    move-object v0, p1
    check-cast v0, Lcom/baidubce/services/bos/model/GenericBucketRequest;
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;->getBucketName()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L0
    move-object v0, v1
  :L1
  .line 1721
    instance-of v2, p1, Lcom/baidubce/services/bos/model/GenericObjectRequest;
    if-eqz v2, :L2
  .line 1722
    move-object v1, p1
    check-cast v1, Lcom/baidubce/services/bos/model/GenericObjectRequest;
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;->getKey()Ljava/lang/String;
    move-result-object v1
  :L2
  .line 1724
    new-instance v2, Lcom/baidubce/internal/InternalRequest;
  .line 1725
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/BosClient;->getEndpoint()Ljava/net/URI;
    move-result-object v3
    const/4 v4, 3
    new-array v4, v4, [Ljava/lang/String;
    const/4 v5, 0
    const-string/jumbo v6, "v1"
    aput-object v6, v4, v5
    const/4 v5, 1
    aput-object v0, v4, v5
    const/4 v0, 2
    aput-object v1, v4, v0
    invoke-static { v3, v4 }, Lcom/baidubce/util/HttpUtils;->appendUri(Ljava/net/URI;[Ljava/lang/String;)Ljava/net/URI;
    move-result-object v0
    invoke-direct { v2, p2, v0 }, Lcom/baidubce/internal/InternalRequest;-><init>(Lcom/baidubce/http/HttpMethodName;Ljava/net/URI;)V
  .line 1726
    invoke-virtual { p1 }, Lcom/baidubce/model/AbstractBceRequest;->getRequestCredentials()Lcom/baidubce/auth/BceCredentials;
    move-result-object p1
    invoke-virtual { v2, p1 }, Lcom/baidubce/internal/InternalRequest;->setCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object v2
.end method

.method private downloadObjectToFile(Lcom/baidubce/services/bos/model/BosObject;Ljava/io/File;Z)V
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L25
  .catchall { :L1 .. :L2 } :L24
  .catch Ljava/io/IOException; { :L2 .. :L4 } :L23
  .catchall { :L2 .. :L4 } :L22
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L6
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L7
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L16
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L11
  .catch Ljava/lang/Exception; { :L12 .. :L13 } :L16
  .catch Ljava/lang/Exception; { :L13 .. :L14 } :L11
  .catch Ljava/io/IOException; { :L26 .. :L27 } :L28
  .catchall { :L26 .. :L27 } :L24
  .catchall { :L29 .. :L31 } :L24
  .catch Ljava/lang/Exception; { :L32 .. :L33 } :L33
  .catch Ljava/lang/Exception; { :L33 .. :L34 } :L34
  .registers 10
  .line 1759
    invoke-virtual { p2 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L0
  .line 1760
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-nez v1, :L0
  .line 1761
    invoke-virtual { v0 }, Ljava/io/File;->mkdirs()Z
  :L0
    const/4 v0, 0
  :L1
  .line 1766
    new-instance v1, Ljava/io/BufferedOutputStream;
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct { v2, p2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-direct { v1, v2 }, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L2
  .line 1767
    invoke-direct { p0 }, Lcom/baidubce/services/bos/BosClient;->getStreamBufferSize()I
    move-result v2
    new-array v2, v2, [B
  :L3
  .line 1769
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object v3
    invoke-virtual { v3, v2 }, Lcom/baidubce/services/bos/BosObjectInputStream;->read([B)I
    move-result v3
    const/4 v4, -1
    const/4 v5, 0
    if-le v3, v4, :L5
  .line 1770
    invoke-virtual { v1, v2, v5, v3 }, Ljava/io/OutputStream;->write([BII)V
  :L4
    goto :L3
  :L5
  .line 1782
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L6
  .line 1787
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/BosObjectInputStream;->close()V
  :L7
    if-eqz p3, :L21
  .line 1794
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
  :L8
  .line 1796
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getBceContentSha256()Ljava/lang/String;
    move-result-object p3
    if-eqz p3, :L12
  .line 1797
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getBceContentSha256()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->toCharArray()[C
    move-result-object p1
    invoke-static { p1 }, Lcom/baidubce/util/ConvertUtils;->decodeHex([C)[B
    move-result-object p1
  :L9
  .line 1798
    new-instance p3, Ljava/io/FileInputStream;
    invoke-direct { p3, p2 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-static { p3 }, Lcom/baidubce/util/HashUtils;->computeSha256Hash(Ljava/io/InputStream;)[B
    move-result-object p3
  :L10
    goto :L18
  :L11
    move-exception p3
    goto :L17
  :L12
  .line 1799
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentMd5()Ljava/lang/String;
    move-result-object p3
    if-eqz p3, :L15
  .line 1801
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentMd5()Ljava/lang/String;
    move-result-object p1
    const-string p3, "UTF-8"
    invoke-virtual { p1, p3 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p1
    invoke-static { p1, v5 }, Landroid/util/Base64;->decode([BI)[B
    move-result-object p1
  :L13
  .line 1803
    new-instance p3, Ljava/io/FileInputStream;
    invoke-direct { p3, p2 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-static { p3 }, Lcom/baidubce/util/HashUtils;->computeMd5Hash(Ljava/io/InputStream;)[B
    move-result-object p3
  :L14
    goto :L18
  :L15
    move-object p3, v0
    goto :L19
  :L16
    move-exception p3
    move-object p1, v0
  :L17
  .line 1806
    const-string v1, "Unable to verify the integrity of the downloaded file"
    invoke-static { v1, p3 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    move-object p3, v0
  :L18
    move-object v0, p1
  :L19
    if-eqz v0, :L21
    if-eqz p3, :L21
  .line 1808
    invoke-static { p3, v0 }, Ljava/util/Arrays;->equals([B[B)Z
    move-result p1
    if-eqz p1, :L20
    goto :L21
  :L20
  .line 1809
    new-instance p1, Lcom/baidubce/BceClientException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "Integrity verification failed! Client calculated content hash didn't match hash from server. The data stored in '"
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 1811
    invoke-virtual { p2 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, "' may be corrupt."
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p1
  :L21
    return-void
  :L22
    move-exception p2
    move-object v0, v1
    goto :L31
  :L23
    move-exception p2
    move-object v0, v1
    goto :L26
  :L24
    move-exception p2
    goto :L31
  :L25
    move-exception p2
  :L26
  .line 1774
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object p3
    invoke-virtual { p3 }, Lcom/baidubce/services/bos/BosObjectInputStream;->close()V
  :L27
    goto :L30
  :L28
    move-exception p3
  :L29
  .line 1776
    const-string v1, "Couldn't abort stream"
    invoke-static { v1, p3 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L30
  .line 1778
    new-instance p3, Lcom/baidubce/BceClientException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Unable to write to disk:"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p2 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p3, v1, p2 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p3
  :L31
    if-eqz v0, :L33
  :L32
  .line 1782
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  :L33
  .line 1787
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/BosObjectInputStream;->close()V
  :L34
  .line 1789
    throw p2
.end method

.method private getStreamBufferSize()I
  .registers 2
  .line 1863
    iget-object v0, p0, Lcom/baidubce/services/bos/BosClient;->config:Lcom/baidubce/BceClientConfiguration;
    check-cast v0, Lcom/baidubce/services/bos/BosClientConfiguration;
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/BosClientConfiguration;->getStreamBufferSize()I
    move-result v0
    return v0
.end method

.method private static populateRequestMetadata(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 6
  .line 1656
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentType()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 1657
    const-string v0, "Content-Type"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentType()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 1659
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentMd5()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L1
  .line 1660
    const-string v0, "Content-MD5"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentMd5()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 1662
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentEncoding()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L2
  .line 1663
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentEncoding()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "Content-Encoding"
    invoke-virtual { p0, v1, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 1665
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getBceContentSha256()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L3
  .line 1666
    const-string/jumbo v0, "x-bce-content-sha256"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getBceContentSha256()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 1668
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentDisposition()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L4
  .line 1669
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentDisposition()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "Content-Disposition"
    invoke-virtual { p0, v1, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L4
  .line 1671
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getETag()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L5
  .line 1672
    const-string v0, "ETag"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getETag()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L5
  .line 1674
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getExpires()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L6
  .line 1675
    const-string v0, "Expires"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getExpires()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L6
  .line 1677
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getCacheControl()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L7
  .line 1678
    const-string v0, "Cache-Control"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getCacheControl()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L7
  .line 1680
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getStorageClass()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L8
  .line 1681
    const-string/jumbo v0, "x-bce-storage-class"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getStorageClass()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L8
  .line 1684
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getUserMetadata()Ljava/util/Map;
    move-result-object p1
    if-eqz p1, :L13
  .line 1686
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L9
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L13
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 1687
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    if-nez v1, :L10
    goto :L9
  :L10
  .line 1691
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    if-nez v0, :L11
  .line 1693
    const-string v0, ""
  :L11
  .line 1695
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/2addr v2, v3
    const v3, 32768
    if-gt v2, v3, :L12
  .line 1698
    new-instance v2, Ljava/lang/StringBuilder;
    const-string/jumbo v3, "x-bce-meta-"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 1699
    invoke-static { v0 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 1698
    invoke-virtual { p0, v1, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    goto :L9
  :L12
  .line 1696
    new-instance p0, Lcom/baidubce/BceClientException;
    const-string p1, "MetadataTooLarge"
    invoke-direct { p0, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p0
  :L13
    return-void
.end method

.method private readAll(Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/InputStream;",
      "Lcom/baidubce/services/bos/model/ObjectMetadata;",
      ")",
      "Ljava/util/List<",
      "[B>;"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L5
  .registers 12
  .line 1817
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 1818
    invoke-direct { p0 }, Lcom/baidubce/services/bos/BosClient;->getStreamBufferSize()I
    move-result v1
    const-wide/16 v2, 0
  :L0
  .line 1821
    new-array v4, v1, [B
  .line 1822
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v5, 0
  :L1
    if-ge v5, v1, :L0
    sub-int v6, v1, v5
  :L2
  .line 1827
    invoke-virtual { p1, v4, v5, v6 }, Ljava/io/InputStream;->read([BII)I
    move-result v6
  :L3
    if-gez v6, :L4
  .line 1832
    invoke-virtual { p2, v2, v3 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
    return-object v0
  :L4
    int-to-long v7, v6
    add-long/2addr v2, v7
    add-int/2addr v5, v6
    goto :L1
  :L5
    move-exception p1
  .line 1829
    new-instance p2, Lcom/baidubce/BceClientException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Fail to read data:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p2, v0, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method

.method private setZeroContentLength(Lcom/baidubce/internal/InternalRequest;)V
  .registers 4
    const/4 v0, 0
  .line 1859
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "Content-Length"
    invoke-virtual { p1, v1, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private uploadObject(Lcom/baidubce/services/bos/model/PutObjectRequest;Lcom/baidubce/internal/InternalRequest;)Lcom/baidubce/services/bos/model/BosResponse;
  .registers 4
    const/4 v0, 0
  .line 1224
    invoke-direct { p0, p1, p2, v0 }, Lcom/baidubce/services/bos/BosClient;->uploadObject(Lcom/baidubce/services/bos/model/PutObjectRequest;Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/services/bos/model/BosResponse;
    move-result-object p1
    return-object p1
.end method

.method private uploadObject(Lcom/baidubce/services/bos/model/PutObjectRequest;Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/services/bos/model/BosResponse;
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L10
  .catchall { :L2 .. :L3 } :L9
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L8
  .catchall { :L3 .. :L4 } :L7
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L6
  .catchall { :L11 .. :L12 } :L9
  .catch Ljava/lang/Exception; { :L13 .. :L14 } :L15
  .catch Ljava/io/FileNotFoundException; { :L17 .. :L18 } :L19
  .catchall { :L27 .. :L28 } :L32
  .catch Ljava/lang/Exception; { :L28 .. :L29 } :L30
  .catch Ljava/lang/Exception; { :L33 .. :L34 } :L35
  .registers 15
  .line 1131
    const-string v0, "The inputStream accured error"
    const-string v1, "Fail to close input stream"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object v2
  .line 1132
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getInputStream()Ljava/io/InputStream;
    move-result-object v3
  .line 1133
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getFile()Ljava/io/File;
    move-result-object v4
    const-wide/16 v5, 0
    if-eqz v4, :L21
  .line 1134
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getFile()Ljava/io/File;
    move-result-object v3
  .line 1136
    invoke-virtual { v3 }, Ljava/io/File;->length()J
    move-result-wide v7
    const-wide v9, 5368709120L
    cmp-long v4, v7, v9
    if-gtz v4, :L20
  .line 1146
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v7
    cmp-long v4, v7, v5
    if-gez v4, :L0
  .line 1147
    invoke-virtual { v3 }, Ljava/io/File;->length()J
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
  :L0
  .line 1150
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentType()Ljava/lang/String;
    move-result-object v4
    if-nez v4, :L1
  .line 1151
    invoke-static { }, Lcom/baidubce/util/Mimetypes;->getInstance()Lcom/baidubce/util/Mimetypes;
    move-result-object v4
    invoke-virtual { v4, v3 }, Lcom/baidubce/util/Mimetypes;->getMimetype(Ljava/io/File;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v4 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentType(Ljava/lang/String;)V
  :L1
  .line 1154
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v4
    invoke-virtual { v3 }, Ljava/io/File;->length()J
    move-result-wide v6
    cmp-long v4, v4, v6
    if-nez v4, :L17
    const/4 v4, 0
  :L2
  .line 1157
    new-instance v5, Ljava/io/FileInputStream;
    invoke-direct { v5, v3 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  :L3
  .line 1158
    new-instance v4, Ljava/lang/String;
  .line 1159
    invoke-static { v5 }, Lcom/baidubce/util/HashUtils;->computeSha256Hash(Ljava/io/InputStream;)[B
    move-result-object v6
  .line 1158
    invoke-static { v6 }, Lcom/baidubce/util/ConvertUtils;->encodeHex([B)[C
    move-result-object v6
    invoke-direct { v4, v6 }, Ljava/lang/String;-><init>([C)V
    invoke-virtual { v2, v4 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setBceContentSha256(Ljava/lang/String;)V
  :L4
  .line 1165
    invoke-virtual { v5 }, Ljava/io/FileInputStream;->close()V
  :L5
    goto :L17
  :L6
  .line 1168
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;)V
    goto :L17
  :L7
    move-exception p1
    move-object v4, v5
    goto :L12
  :L8
    move-exception p1
    move-object v4, v5
    goto :L11
  :L9
    move-exception p1
    goto :L12
  :L10
    move-exception p1
  :L11
  .line 1161
    new-instance p2, Lcom/baidubce/BceClientException;
    const-string p3, "Unable to calculate SHA-256 hash"
    invoke-direct { p2, p3, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L12
    if-eqz v4, :L16
  :L13
  .line 1165
    invoke-virtual { v4 }, Ljava/io/FileInputStream;->close()V
  :L14
    goto :L16
  :L15
  .line 1168
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;)V
  :L16
  .line 1169
    throw p1
  :L17
  .line 1173
    new-instance v0, Lcom/baidubce/internal/RestartableFileInputStream;
    invoke-direct { v0, v3 }, Lcom/baidubce/internal/RestartableFileInputStream;-><init>(Ljava/io/File;)V
    invoke-virtual { p2, v0 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
  :L18
    goto :L25
  :L19
    move-exception p1
  .line 1175
    new-instance p2, Lcom/baidubce/BceClientException;
    const-string p3, "Unable to find file to upload"
    invoke-direct { p2, p3, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L20
  .line 1137
    new-instance p1, Lcom/baidubce/BceServiceException;
    const-string p2, "Your proposed upload exceeds the maximum allowed object size."
    invoke-direct { p1, p2 }, Lcom/baidubce/BceServiceException;-><init>(Ljava/lang/String;)V
    const/16 p2, 400
  .line 1139
    invoke-virtual { p1, p2 }, Lcom/baidubce/BceServiceException;->setStatusCode(I)V
  .line 1140
    const-string p2, "EntityTooLarge"
    invoke-virtual { p1, p2 }, Lcom/baidubce/BceServiceException;->setErrorCode(Ljava/lang/String;)V
  .line 1141
    sget-object p2, Lcom/baidubce/BceServiceException$ErrorType;->Client:Lcom/baidubce/BceServiceException$ErrorType;
    invoke-virtual { p1, p2 }, Lcom/baidubce/BceServiceException;->setErrorType(Lcom/baidubce/BceServiceException$ErrorType;)V
  .line 1142
    throw p1
  :L21
  .line 1178
    const-string v0, "Either file or inputStream should be set."
    invoke-static { v3, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1179
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v7
    cmp-long v0, v7, v5
    if-gez v0, :L22
  .line 1180
    const-string v0, "No content length specified for stream data. Trying to read them all into memory."
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->warn(Ljava/lang/String;)V
  .line 1181
    invoke-direct { p0, v3, v2 }, Lcom/baidubce/services/bos/BosClient;->readAll(Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)Ljava/util/List;
    move-result-object v0
  .line 1182
    new-instance v3, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v4
    invoke-direct { v3, v0, v4, v5 }, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;-><init>(Ljava/util/List;J)V
    invoke-virtual { p2, v3 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
    goto :L24
  :L22
  .line 1183
    instance-of v0, v3, Lcom/baidubce/internal/RestartableInputStream;
    if-eqz v0, :L23
  .line 1184
    check-cast v3, Lcom/baidubce/internal/RestartableInputStream;
    invoke-virtual { p2, v3 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
    goto :L24
  :L23
  .line 1186
    invoke-direct { p0, v3 }, Lcom/baidubce/services/bos/BosClient;->wrapRestartableInputStream(Ljava/io/InputStream;)Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
  :L24
  .line 1188
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentType()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L25
  .line 1189
    invoke-static { }, Lcom/baidubce/util/Mimetypes;->getInstance()Lcom/baidubce/util/Mimetypes;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getKey()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Lcom/baidubce/util/Mimetypes;->getMimetype(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentType(Ljava/lang/String;)V
  :L25
  .line 1192
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getStorageClass()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L26
  .line 1193
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getStorageClass()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v2, p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setStorageClass(Ljava/lang/String;)V
  :L26
  .line 1195
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p1
    const-string v0, "Content-Length"
    invoke-virtual { p2, v0, p1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 1197
    invoke-static { p2, v2 }, Lcom/baidubce/services/bos/BosClient;->populateRequestMetadata(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  :L27
  .line 1201
    const-class p1, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, p2, p1, p3 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/BosResponse;
  :L28
  .line 1204
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/baidubce/internal/RestartableInputStream;->close()V
  :L29
    goto :L31
  :L30
    move-exception p2
  .line 1206
    invoke-static { v1, p2 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L31
    return-object p1
  :L32
    move-exception p1
  :L33
  .line 1204
    invoke-virtual { p2 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/baidubce/internal/RestartableInputStream;->close()V
  :L34
    goto :L36
  :L35
    move-exception p2
  .line 1206
    invoke-static { v1, p2 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L36
  .line 1207
    throw p1
.end method

.method private wrapRestartableInputStream(Ljava/io/InputStream;)Lcom/baidubce/internal/RestartableInputStream;
  .registers 4
  .line 1842
    invoke-virtual { p1 }, Ljava/io/InputStream;->markSupported()Z
    move-result v0
    if-eqz v0, :L0
  .line 1843
    new-instance v0, Lcom/baidubce/internal/RestartableResettableInputStream;
    invoke-direct { v0, p1 }, Lcom/baidubce/internal/RestartableResettableInputStream;-><init>(Ljava/io/InputStream;)V
    return-object v0
  :L0
  .line 1845
    new-instance v0, Lcom/baidubce/internal/RestartableNonResettableInputStream;
    invoke-direct { p0 }, Lcom/baidubce/services/bos/BosClient;->getStreamBufferSize()I
    move-result v1
    invoke-direct { v0, p1, v1 }, Lcom/baidubce/internal/RestartableNonResettableInputStream;-><init>(Ljava/io/InputStream;I)V
    return-object v0
.end method

.method private wrapRestartableInputStream(Ljava/io/InputStream;Ljava/lang/Long;)Lcom/baidubce/internal/RestartableInputStream;
  .registers 7
  .line 1850
    invoke-virtual { p1 }, Ljava/io/InputStream;->markSupported()Z
    move-result v0
    if-eqz v0, :L0
  .line 1851
    new-instance p2, Lcom/baidubce/internal/RestartableResettableInputStream;
    invoke-direct { p2, p1 }, Lcom/baidubce/internal/RestartableResettableInputStream;-><init>(Ljava/io/InputStream;)V
    return-object p2
  :L0
  .line 1853
    invoke-virtual { p2 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    invoke-direct { p0 }, Lcom/baidubce/services/bos/BosClient;->getStreamBufferSize()I
    move-result v2
    int-to-long v2, v2
    cmp-long v0, v0, v2
    if-lez v0, :L1
    invoke-direct { p0 }, Lcom/baidubce/services/bos/BosClient;->getStreamBufferSize()I
    move-result p2
    goto :L2
  :L1
    invoke-virtual { p2 }, Ljava/lang/Long;->intValue()I
    move-result p2
  :L2
  .line 1854
    new-instance v0, Lcom/baidubce/internal/RestartableNonResettableInputStream;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/internal/RestartableNonResettableInputStream;-><init>(Ljava/io/InputStream;I)V
    return-object v0
.end method

.method public abortMultipartUpload(Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;)V
  .registers 4
  .line 1593
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1595
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->DELETE:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1596
    const-string/jumbo v1, "uploadId"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->getUploadId()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1598
    const-class p1, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, v0, p1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    return-void
.end method

.method public abortMultipartUpload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 1581
    new-instance v0, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
    invoke-direct { v0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->abortMultipartUpload(Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;)V
    return-void
.end method

.method public appendObject(Lcom/baidubce/services/bos/model/AppendObjectRequest;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .registers 5
  .line 1017
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1018
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->getKey()Ljava/lang/String;
    move-result-object v0
    const-string v1, "object key should not be null or empty"
    invoke-direct { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->assertStringNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V
  .line 1020
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->POST:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1021
    const-string v1, "append"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1022
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->getOffset()Ljava/lang/Long;
    move-result-object v1
    if-eqz v1, :L0
  .line 1023
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->getOffset()Ljava/lang/Long;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Long;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "offset"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 1025
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->uploadObject(Lcom/baidubce/services/bos/model/PutObjectRequest;Lcom/baidubce/internal/InternalRequest;)Lcom/baidubce/services/bos/model/BosResponse;
    move-result-object p1
  .line 1026
    new-instance v0, Lcom/baidubce/services/bos/model/AppendObjectResponse;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/AppendObjectResponse;-><init>()V
  .line 1027
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getNextAppendOffset()Ljava/lang/Long;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/AppendObjectResponse;->setNextAppendOffset(Ljava/lang/Long;)V
  .line 1028
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getContentMd5()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/AppendObjectResponse;->setContentMd5(Ljava/lang/String;)V
  .line 1029
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getETag()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/AppendObjectResponse;->setETag(Ljava/lang/String;)V
  .line 1030
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getNextAppendOffset()Ljava/lang/Long;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectResponse;->setNextAppendOffset(Ljava/lang/Long;)V
    return-object v0
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .registers 5
  .line 890
    new-instance v0, Lcom/baidubce/services/bos/model/AppendObjectRequest;
    invoke-direct { v0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Lcom/baidubce/services/bos/model/AppendObjectRequest;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .registers 6
  .line 905
    new-instance v0, Lcom/baidubce/services/bos/model/AppendObjectRequest;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Lcom/baidubce/services/bos/model/AppendObjectRequest;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .registers 5
  .line 988
    new-instance v0, Lcom/baidubce/services/bos/model/AppendObjectRequest;
    invoke-direct { v0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Lcom/baidubce/services/bos/model/AppendObjectRequest;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .registers 6
  .line 1004
    new-instance v0, Lcom/baidubce/services/bos/model/AppendObjectRequest;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Lcom/baidubce/services/bos/model/AppendObjectRequest;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 919
    const-string v0, "UTF-8"
    invoke-virtual { p3, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p3
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 921
    new-instance p2, Lcom/baidubce/BceClientException;
    const-string p3, "Fail to get bytes."
    invoke-direct { p2, p3, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .line 938
    const-string v0, "UTF-8"
    invoke-virtual { p3, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p3
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 940
    new-instance p2, Lcom/baidubce/BceClientException;
    const-string p3, "Fail to get bytes."
    invoke-direct { p2, p3, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;[B)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .registers 5
  .line 954
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public appendObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
  .registers 9
  .line 970
    const-string v0, "metadata should not be null."
    invoke-static { p4, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 971
    invoke-virtual { p4 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    if-nez v0, :L0
  .line 972
    array-length v0, p3
    int-to-long v0, v0
    invoke-virtual { p4, v0, v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
  :L0
  .line 974
    new-instance v0, Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .line 975
    invoke-static { p3 }, Lcom/baidubce/internal/RestartableInputStream;->wrap([B)Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p3
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 974
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->appendObject(Lcom/baidubce/services/bos/model/AppendObjectRequest;)Lcom/baidubce/services/bos/model/AppendObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public completeMultipartUpload(Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .catch Ljava/io/UnsupportedEncodingException; { :L1 .. :L2 } :L3
  .registers 6
  .line 1543
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1545
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->POST:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1546
    const-string/jumbo v1, "uploadId"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->getUploadId()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1548
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object v1
    if-eqz v1, :L0
  .line 1550
    invoke-static { v0, v1 }, Lcom/baidubce/services/bos/BosClient;->populateRequestMetadata(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  :L0
  .line 1554
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->getPartETags()Ljava/util/List;
    move-result-object v1
  :L1
  .line 1556
    invoke-static { v1 }, Lcom/baidubce/util/JsonUtils;->setPartETag(Ljava/util/List;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "UTF-8"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v1
  :L2
  .line 1560
    array-length v2, v1
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "Content-Length"
    invoke-virtual { v0, v3, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 1561
    const-string v2, "Content-Type"
    const-string v3, "application/json"
    invoke-virtual { v0, v2, v3 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 1562
    invoke-static { v1 }, Lcom/baidubce/internal/RestartableInputStream;->wrap([B)Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
  .line 1564
    const-class v1, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
  .line 1565
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object v0
    check-cast v0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
  .line 1566
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->getBucketName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->setBucketName(Ljava/lang/String;)V
    return-object v0
  :L3
    move-exception p1
  .line 1558
    new-instance v0, Lcom/baidubce/BceClientException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Fail to get UTF-8 bytes:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
.end method

.method public completeMultipartUpload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;)",
      "Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 6
  .line 1506
    new-instance v0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->completeMultipartUpload(Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
    move-result-object p1
    return-object p1
.end method

.method public completeMultipartUpload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;",
      "Lcom/baidubce/services/bos/model/ObjectMetadata;",
      ")",
      "Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 12
  .line 1527
    new-instance v0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move-object v5, p5
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->completeMultipartUpload(Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
    move-result-object p1
    return-object p1
.end method

.method public copyObject(Lcom/baidubce/services/bos/model/CopyObjectRequest;)Lcom/baidubce/services/bos/model/CopyObjectResponse;
  .registers 6
  .line 1252
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1253
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getSourceKey()Ljava/lang/String;
    move-result-object v0
    const-string v1, "object key should not be null or empty"
    invoke-direct { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->assertStringNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V
  .line 1255
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->PUT:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1257
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "/"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getSourceBucketName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getSourceKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 1258
    invoke-static { v1 }, Lcom/baidubce/util/HttpUtils;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 1259
    const-string/jumbo v2, "x-bce-copy-source"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 1260
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getETag()Ljava/lang/String;
    move-result-object v1
    const-string v2, "\""
    if-eqz v1, :L0
  .line 1261
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getETag()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string/jumbo v3, "x-bce-copy-source-if-match"
    invoke-virtual { v0, v3, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 1263
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getNoneMatchETagConstraint()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L1
  .line 1264
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 1265
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getNoneMatchETagConstraint()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 1264
    const-string/jumbo v2, "x-bce-copy-source-if-none-match"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 1267
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getUnmodifiedSinceConstraint()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L2
  .line 1268
    const-string/jumbo v1, "x-bce-copy-source-if-unmodified-since"
  .line 1269
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getUnmodifiedSinceConstraint()Ljava/lang/String;
    move-result-object v2
  .line 1268
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 1271
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getModifiedSinceConstraint()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L3
  .line 1272
    const-string/jumbo v1, "x-bce-copy-source-if-modified-since"
  .line 1273
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getModifiedSinceConstraint()Ljava/lang/String;
    move-result-object v2
  .line 1272
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 1275
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getStorageClass()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L4
  .line 1276
    const-string/jumbo v1, "x-bce-storage-class"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getStorageClass()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L4
  .line 1279
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->getNewObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
  .line 1280
    const-string/jumbo v1, "x-bce-metadata-directive"
    if-eqz p1, :L5
  .line 1281
    const-string v2, "replace"
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 1282
    invoke-static { v0, p1 }, Lcom/baidubce/services/bos/BosClient;->populateRequestMetadata(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    goto :L6
  :L5
  .line 1284
    const-string p1, "copy"
    invoke-virtual { v0, v1, p1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L6
  .line 1287
    invoke-direct { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->setZeroContentLength(Lcom/baidubce/internal/InternalRequest;)V
  .line 1289
    const-class p1, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;
    invoke-virtual { p0, v0, p1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;
  .line 1292
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->getETag()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L9
  .line 1293
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->getLastModified()Ljava/util/Date;
    move-result-object v0
    if-nez v0, :L9
  .line 1294
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->getMessage()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L9
  .line 1295
    new-instance v0, Lcom/baidubce/BceServiceException;
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->getMessage()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/baidubce/BceServiceException;-><init>(Ljava/lang/String;)V
  .line 1296
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->getCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/BceServiceException;->setErrorCode(Ljava/lang/String;)V
  .line 1297
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->getRequestId()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/BceServiceException;->setRequestId(Ljava/lang/String;)V
  .line 1298
    invoke-virtual { v0 }, Lcom/baidubce/BceServiceException;->getErrorCode()Ljava/lang/String;
    move-result-object p1
    const-string v1, "InternalError"
    if-ne p1, v1, :L7
  .line 1299
    sget-object p1, Lcom/baidubce/BceServiceException$ErrorType;->Service:Lcom/baidubce/BceServiceException$ErrorType;
    invoke-virtual { v0, p1 }, Lcom/baidubce/BceServiceException;->setErrorType(Lcom/baidubce/BceServiceException$ErrorType;)V
    goto :L8
  :L7
  .line 1301
    sget-object p1, Lcom/baidubce/BceServiceException$ErrorType;->Client:Lcom/baidubce/BceServiceException$ErrorType;
    invoke-virtual { v0, p1 }, Lcom/baidubce/BceServiceException;->setErrorType(Lcom/baidubce/BceServiceException$ErrorType;)V
  :L8
    const/16 p1, 500
  .line 1303
    invoke-virtual { v0, p1 }, Lcom/baidubce/BceServiceException;->setStatusCode(I)V
  .line 1304
    throw v0
  :L9
    return-object p1
.end method

.method public copyObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectResponse;
  .registers 6
  .line 1240
    new-instance v0, Lcom/baidubce/services/bos/model/CopyObjectRequest;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .line 1241
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->copyObject(Lcom/baidubce/services/bos/model/CopyObjectRequest;)Lcom/baidubce/services/bos/model/CopyObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public createBucket(Lcom/baidubce/services/bos/model/CreateBucketRequest;)Lcom/baidubce/services/bos/model/CreateBucketResponse;
  .registers 4
  .line 244
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 245
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->PUT:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 246
    invoke-direct { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->setZeroContentLength(Lcom/baidubce/internal/InternalRequest;)V
  .line 247
    const-class v1, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object v0
    check-cast v0, Lcom/baidubce/services/bos/model/BosResponse;
  .line 248
    new-instance v1, Lcom/baidubce/services/bos/model/CreateBucketResponse;
    invoke-direct { v1 }, Lcom/baidubce/services/bos/model/CreateBucketResponse;-><init>()V
  .line 249
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CreateBucketRequest;->getBucketName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Lcom/baidubce/services/bos/model/CreateBucketResponse;->setName(Ljava/lang/String;)V
  .line 250
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getLocation()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Lcom/baidubce/services/bos/model/CreateBucketResponse;->setLocation(Ljava/lang/String;)V
    return-object v1
.end method

.method public createBucket(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CreateBucketResponse;
  .registers 3
  .line 233
    new-instance v0, Lcom/baidubce/services/bos/model/CreateBucketRequest;
    invoke-direct { v0, p1 }, Lcom/baidubce/services/bos/model/CreateBucketRequest;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->createBucket(Lcom/baidubce/services/bos/model/CreateBucketRequest;)Lcom/baidubce/services/bos/model/CreateBucketResponse;
    move-result-object p1
    return-object p1
.end method

.method public deleteBucket(Lcom/baidubce/services/bos/model/DeleteBucketRequest;)V
  .registers 3
  .line 452
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 453
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->DELETE:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
    const-class v0, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    return-void
.end method

.method public deleteBucket(Ljava/lang/String;)V
  .registers 3
  .line 440
    new-instance v0, Lcom/baidubce/services/bos/model/DeleteBucketRequest;
    invoke-direct { v0, p1 }, Lcom/baidubce/services/bos/model/DeleteBucketRequest;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->deleteBucket(Lcom/baidubce/services/bos/model/DeleteBucketRequest;)V
    return-void
.end method

.method public deleteObject(Lcom/baidubce/services/bos/model/DeleteObjectRequest;)V
  .registers 4
  .line 1328
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1329
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;->getKey()Ljava/lang/String;
    move-result-object v0
    const-string v1, "object key should not be null or empty"
    invoke-direct { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->assertStringNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V
  .line 1331
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->DELETE:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
    const-class v0, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    return-void
.end method

.method public deleteObject(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 1319
    new-instance v0, Lcom/baidubce/services/bos/model/DeleteObjectRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->deleteObject(Lcom/baidubce/services/bos/model/DeleteObjectRequest;)V
    return-void
.end method

.method public doesBucketExist(Lcom/baidubce/services/bos/model/DoesBucketExistRequest;)Z
  .catch Lcom/baidubce/BceServiceException; { :L0 .. :L1 } :L2
  .registers 5
  .line 320
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 1
  :L0
  .line 322
    sget-object v1, Lcom/baidubce/http/HttpMethodName;->HEAD:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v1 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
    const-class v1, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, p1, v1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
  :L1
    return v0
  :L2
    move-exception p1
  .line 326
    invoke-virtual { p1 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result v1
    const/16 v2, 403
    if-ne v1, v2, :L3
    return v0
  :L3
  .line 329
    invoke-virtual { p1 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result v0
    const/16 v1, 404
    if-ne v0, v1, :L4
    const/4 p1, 0
    return p1
  :L4
  .line 332
    throw p1
.end method

.method public doesBucketExist(Ljava/lang/String;)Z
  .registers 3
  .line 303
    new-instance v0, Lcom/baidubce/services/bos/model/DoesBucketExistRequest;
    invoke-direct { v0, p1 }, Lcom/baidubce/services/bos/model/DoesBucketExistRequest;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->doesBucketExist(Lcom/baidubce/services/bos/model/DoesBucketExistRequest;)Z
    move-result p1
    return p1
.end method

.method public generatePresignedUrl(Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;)Ljava/net/URL;
  .registers 11
  .line 498
    const-string v0, "The request parameter must be specified when generating a pre-signed URL"
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 500
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidubce/http/HttpMethodName;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidubce/http/HttpMethodName;->valueOf(Ljava/lang/String;)Lcom/baidubce/http/HttpMethodName;
    move-result-object v0
  .line 507
    new-instance v1, Lcom/baidubce/internal/InternalRequest;
  .line 508
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/BosClient;->getEndpoint()Ljava/net/URI;
    move-result-object v2
    const/4 v3, 3
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0
    const-string/jumbo v5, "v1"
    aput-object v5, v3, v4
    const/4 v4, 1
  .line 509
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getBucketName()Ljava/lang/String;
    move-result-object v5
    aput-object v5, v3, v4
    const/4 v4, 2
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getKey()Ljava/lang/String;
    move-result-object v5
    aput-object v5, v3, v4
  .line 508
    invoke-static { v2, v3 }, Lcom/baidubce/util/HttpUtils;->appendUri(Ljava/net/URI;[Ljava/lang/String;)Ljava/net/URI;
    move-result-object v2
    invoke-direct { v1, v0, v2 }, Lcom/baidubce/internal/InternalRequest;-><init>(Lcom/baidubce/http/HttpMethodName;Ljava/net/URI;)V
  .line 510
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getRequestCredentials()Lcom/baidubce/auth/BceCredentials;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/baidubce/internal/InternalRequest;->setCredentials(Lcom/baidubce/auth/BceCredentials;)V
  .line 511
    new-instance v0, Lcom/baidubce/auth/SignOptions;
    invoke-direct { v0 }, Lcom/baidubce/auth/SignOptions;-><init>()V
  .line 513
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getExpiration()I
    move-result v2
    const/4 v3, -1
    const-string v4, "Expires"
    if-eq v2, v3, :L0
  .line 514
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getExpiration()I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/baidubce/auth/SignOptions;->setExpirationInSeconds(I)V
  .line 515
    new-instance v2, Lcom/baidubce/util/DateUtils;
    invoke-direct { v2 }, Lcom/baidubce/util/DateUtils;-><init>()V
  .line 516
    new-instance v2, Ljava/util/Date;
  .line 517
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v5
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getExpiration()I
    move-result v3
    mul-int/lit16 v3, v3, 1000
    int-to-long v7, v3
    add-long/2addr v5, v7
    invoke-direct { v2, v5, v6 }, Ljava/util/Date;-><init>(J)V
    invoke-static { v2 }, Lcom/baidubce/util/DateUtils;->rfc822DateFormat(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v2
  .line 516
    invoke-virtual { v1, v4, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    goto :L1
  :L0
  .line 519
    new-instance v2, Lcom/baidubce/util/DateUtils;
    invoke-direct { v2 }, Lcom/baidubce/util/DateUtils;-><init>()V
  .line 520
    new-instance v2, Ljava/util/Date;
  .line 521
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v5
    const-wide/32 v7, 1800000
    add-long/2addr v5, v7
    invoke-direct { v2, v5, v6 }, Ljava/util/Date;-><init>(J)V
    invoke-static { v2 }, Lcom/baidubce/util/DateUtils;->rfc822DateFormat(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v2
  .line 520
    invoke-virtual { v1, v4, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 524
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getRequestHeaders()Ljava/util/Map;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    const-string v4, ""
    if-eqz v3, :L4
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 525
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v5
    if-nez v5, :L3
  .line 526
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v1, v3, v4 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L3
  .line 528
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v1, v4, v3 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L4
  .line 531
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getRequestParameters()Ljava/util/Map;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L5
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L7
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 532
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v5
    if-nez v5, :L6
  .line 533
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v1, v3, v4 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
    goto :L5
  :L6
  .line 535
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v1, v5, v3 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
    goto :L5
  :L7
  .line 539
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getContentType()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L8
  .line 540
    const-string v2, "Content-Type"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getContentType()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L8
  .line 543
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getContentMd5()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L9
  .line 544
    const-string v2, "Content-MD5"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getContentMd5()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L9
  .line 547
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->getResponseHeaders()Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
    move-result-object p1
    invoke-direct { p0, v1, p1 }, Lcom/baidubce/services/bos/BosClient;->addResponseHeaderParameters(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;)V
  .line 549
    new-instance p1, Lcom/baidubce/auth/BceV1Signer;
    invoke-direct { p1 }, Lcom/baidubce/auth/BceV1Signer;-><init>()V
  .line 550
    iget-object v2, p0, Lcom/baidubce/services/bos/BosClient;->config:Lcom/baidubce/BceClientConfiguration;
    invoke-virtual { v2 }, Lcom/baidubce/BceClientConfiguration;->getCredentials()Lcom/baidubce/auth/BceCredentials;
    move-result-object v2
    invoke-interface { p1, v1, v2, v0 }, Lcom/baidubce/auth/Signer;->sign(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/auth/BceCredentials;Lcom/baidubce/auth/SignOptions;)V
  .line 553
    invoke-direct { p0, v1 }, Lcom/baidubce/services/bos/BosClient;->convertRequestToUrl(Lcom/baidubce/internal/InternalRequest;)Ljava/net/URL;
    move-result-object p1
    return-object p1
.end method

.method public generatePresignedUrl(Ljava/lang/String;Ljava/lang/String;I)Ljava/net/URL;
  .registers 5
  .line 467
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/baidubce/services/bos/BosClient;->generatePresignedUrl(Ljava/lang/String;Ljava/lang/String;ILcom/baidubce/http/HttpMethodName;)Ljava/net/URL;
    move-result-object p1
    return-object p1
.end method

.method public generatePresignedUrl(Ljava/lang/String;Ljava/lang/String;ILcom/baidubce/http/HttpMethodName;)Ljava/net/URL;
  .registers 6
  .line 482
    new-instance v0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
    invoke-direct { v0, p1, p2, p4 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/baidubce/http/HttpMethodName;)V
  .line 483
    invoke-virtual { v0, p3 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setExpiration(I)V
  .line 485
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->generatePresignedUrl(Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;)Ljava/net/URL;
    move-result-object p1
    return-object p1
.end method

.method public getBosAccountOwner()Lcom/baidubce/model/User;
  .registers 2
  .line 175
    new-instance v0, Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;-><init>()V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->getBosAccountOwner(Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;)Lcom/baidubce/model/User;
    move-result-object v0
    return-object v0
.end method

.method public getBosAccountOwner(Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;)Lcom/baidubce/model/User;
  .registers 3
  .line 189
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 190
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
    const-class v0, Lcom/baidubce/services/bos/model/ListBucketsResponse;
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/ListBucketsResponse;
  .line 191
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListBucketsResponse;->getOwner()Lcom/baidubce/model/User;
    move-result-object p1
    return-object p1
.end method

.method public getBucketAcl(Lcom/baidubce/services/bos/model/GetBucketAclRequest;)Lcom/baidubce/services/bos/model/GetBucketAclResponse;
  .registers 4
  .line 368
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 370
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
  .line 371
    const-string v0, "acl"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 373
    const-class v0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/GetBucketAclResponse;
  .line 374
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->getVersion()I
    move-result v0
    const/4 v1, 1
    if-gt v0, v1, :L0
    return-object p1
  :L0
  .line 375
    new-instance p1, Lcom/baidubce/BceClientException;
    const-string v0, "Unsupported acl version."
    invoke-direct { p1, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public getBucketAcl(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetBucketAclResponse;
  .registers 3
  .line 350
    new-instance v0, Lcom/baidubce/services/bos/model/GetBucketAclRequest;
    invoke-direct { v0, p1 }, Lcom/baidubce/services/bos/model/GetBucketAclRequest;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->getBucketAcl(Lcom/baidubce/services/bos/model/GetBucketAclRequest;)Lcom/baidubce/services/bos/model/GetBucketAclResponse;
    move-result-object p1
    return-object p1
.end method

.method public getBucketLocation(Lcom/baidubce/services/bos/model/GetBucketLocationRequest;)Lcom/baidubce/services/bos/model/GetBucketLocationResponse;
  .registers 4
  .line 279
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 281
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
  .line 282
    const-string v0, "location"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 284
    const-class v0, Lcom/baidubce/services/bos/model/GetBucketLocationResponse;
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/GetBucketLocationResponse;
    return-object p1
.end method

.method public getBucketLocation(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetBucketLocationResponse;
  .registers 3
  .line 265
    new-instance v0, Lcom/baidubce/services/bos/model/GetBucketLocationRequest;
    invoke-direct { v0, p1 }, Lcom/baidubce/services/bos/model/GetBucketLocationRequest;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->getBucketLocation(Lcom/baidubce/services/bos/model/GetBucketLocationRequest;)Lcom/baidubce/services/bos/model/GetBucketLocationResponse;
    move-result-object p1
    return-object p1
.end method

.method public getObject(Lcom/baidubce/services/bos/model/GetObjectRequest;)Lcom/baidubce/services/bos/model/BosObject;
  .registers 7
  .line 691
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 693
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 694
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->getRange()[J
    move-result-object v1
    if-eqz v1, :L0
  .line 696
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "bytes="
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const/4 v3, 0
    aget-wide v3, v1, v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "-"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/4 v3, 1
    aget-wide v3, v1, v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "Range"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 699
    const-class v1, Lcom/baidubce/services/bos/model/GetObjectResponse;
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object v0
    check-cast v0, Lcom/baidubce/services/bos/model/GetObjectResponse;
  .line 701
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/GetObjectResponse;->getObject()Lcom/baidubce/services/bos/model/BosObject;
    move-result-object v0
  .line 702
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->getBucketName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/BosObject;->setBucketName(Ljava/lang/String;)V
  .line 703
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->getKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/BosObject;->setKey(Ljava/lang/String;)V
    return-object v0
.end method

.method public getObject(Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/BosObject;
  .registers 4
  .line 664
    new-instance v0, Lcom/baidubce/services/bos/model/GetObjectRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/GetObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->getObject(Lcom/baidubce/services/bos/model/GetObjectRequest;)Lcom/baidubce/services/bos/model/BosObject;
    move-result-object p1
    return-object p1
.end method

.method public getObject(Lcom/baidubce/services/bos/model/GetObjectRequest;Ljava/io/File;)Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 4
  .line 720
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 721
    const-string v0, "destinationFile should not be null."
    invoke-static { p2, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 723
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClient;->getObject(Lcom/baidubce/services/bos/model/GetObjectRequest;)Lcom/baidubce/services/bos/model/BosObject;
    move-result-object v0
  .line 724
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->getRange()[J
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-direct { p0, v0, p2, p1 }, Lcom/baidubce/services/bos/BosClient;->downloadObjectToFile(Lcom/baidubce/services/bos/model/BosObject;Ljava/io/File;Z)V
  .line 725
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
    return-object p1
.end method

.method public getObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 5
  .line 680
    new-instance v0, Lcom/baidubce/services/bos/model/GetObjectRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/GetObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0, p3 }, Lcom/baidubce/services/bos/BosClient;->getObject(Lcom/baidubce/services/bos/model/GetObjectRequest;Ljava/io/File;)Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
    return-object p1
.end method

.method public getObjectContent(Lcom/baidubce/services/bos/model/GetObjectRequest;)[B
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L4
  .catchall { :L0 .. :L1 } :L3
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L2
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L6
  .catchall { :L5 .. :L6 } :L3
  .catchall { :L6 .. :L7 } :L3
  .catch Ljava/io/IOException; { :L7 .. :L8 } :L8
  .registers 6
    const-string v0, "Fail read object content:"
  .line 748
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClient;->getObject(Lcom/baidubce/services/bos/model/GetObjectRequest;)Lcom/baidubce/services/bos/model/BosObject;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object p1
  :L0
  .line 750
    invoke-static { p1 }, Lcom/baidubce/util/ConvertUtils;->inputStreamToByte(Ljava/io/InputStream;)[B
    move-result-object v0
  :L1
  .line 760
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/BosObjectInputStream;->close()V
  :L2
    return-object v0
  :L3
    move-exception v0
    goto :L7
  :L4
    move-exception v1
  :L5
  .line 753
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/BosObjectInputStream;->close()V
  :L6
  .line 757
    new-instance v2, Lcom/baidubce/BceClientException;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0, v1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
  :L7
  .line 760
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/BosObjectInputStream;->close()V
  :L8
  .line 763
    throw v0
.end method

.method public getObjectContent(Ljava/lang/String;Ljava/lang/String;)[B
  .registers 4
  .line 737
    new-instance v0, Lcom/baidubce/services/bos/model/GetObjectRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/GetObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->getObjectContent(Lcom/baidubce/services/bos/model/GetObjectRequest;)[B
    move-result-object p1
    return-object p1
.end method

.method public getObjectMetadata(Lcom/baidubce/services/bos/model/GetObjectMetadataRequest;)Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 3
  .line 797
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 799
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->HEAD:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
    const-class v0, Lcom/baidubce/services/bos/model/GetObjectResponse;
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/GetObjectResponse;
  .line 800
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/GetObjectResponse;->getObject()Lcom/baidubce/services/bos/model/BosObject;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
    return-object p1
.end method

.method public getObjectMetadata(Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 4
  .line 781
    new-instance v0, Lcom/baidubce/services/bos/model/GetObjectMetadataRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/GetObjectMetadataRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->getObjectMetadata(Lcom/baidubce/services/bos/model/GetObjectMetadataRequest;)Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
    return-object p1
.end method

.method public initiateMultipartUpload(Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;
  .registers 5
  .line 1360
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1362
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->POST:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1363
    const-string/jumbo v1, "uploads"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1364
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->getStorageClass()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L0
  .line 1365
    const-string/jumbo v1, "x-bce-storage-class"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->getStorageClass()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 1367
    invoke-direct { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->setZeroContentLength(Lcom/baidubce/internal/InternalRequest;)V
  .line 1369
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object v1
    if-eqz v1, :L1
  .line 1370
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/baidubce/services/bos/BosClient;->populateRequestMetadata(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  :L1
  .line 1373
    const-class p1, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;
    invoke-virtual { p0, v0, p1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;
    return-object p1
.end method

.method public initiateMultipartUpload(Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;
  .registers 4
  .line 1346
    new-instance v0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->initiateMultipartUpload(Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;
    move-result-object p1
    return-object p1
.end method

.method public listBuckets()Lcom/baidubce/services/bos/model/ListBucketsResponse;
  .registers 2
  .line 204
    new-instance v0, Lcom/baidubce/services/bos/model/ListBucketsRequest;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ListBucketsRequest;-><init>()V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->listBuckets(Lcom/baidubce/services/bos/model/ListBucketsRequest;)Lcom/baidubce/services/bos/model/ListBucketsResponse;
    move-result-object v0
    return-object v0
.end method

.method public listBuckets(Lcom/baidubce/services/bos/model/ListBucketsRequest;)Lcom/baidubce/services/bos/model/ListBucketsResponse;
  .registers 3
  .line 219
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 221
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object p1
    const-class v0, Lcom/baidubce/services/bos/model/ListBucketsResponse;
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/bos/model/ListBucketsResponse;
    return-object p1
.end method

.method public listMultipartUploads(Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;)Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;
  .registers 5
  .line 1622
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1624
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1625
    const-string/jumbo v1, "uploads"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1626
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->getKeyMarker()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L0
  .line 1628
    const-string v2, "keyMarker"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 1630
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->getMaxUploads()I
    move-result v1
    if-ltz v1, :L1
  .line 1632
    const-string v2, "maxUploads"
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 1634
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->getDelimiter()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L2
  .line 1636
    const-string v2, "delimiter"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 1638
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->getPrefix()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L3
  .line 1640
    const-string v2, "prefix"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 1643
    const-class v1, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;
  .line 1644
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object v0
    check-cast v0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;
  .line 1645
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->getBucketName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->setBucketName(Ljava/lang/String;)V
    return-object v0
.end method

.method public listMultipartUploads(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;
  .registers 3
  .line 1610
    new-instance v0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
    invoke-direct { v0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->listMultipartUploads(Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;)Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;
    move-result-object p1
    return-object p1
.end method

.method public listNextBatchOfObjects(Lcom/baidubce/services/bos/model/ListObjectsResponse;)Lcom/baidubce/services/bos/model/ListObjectsResponse;
  .registers 4
  .line 637
    const-string v0, "previousResponse should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 639
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->isTruncated()Z
    move-result v0
    if-nez v0, :L0
  .line 640
    new-instance v0, Lcom/baidubce/services/bos/model/ListObjectsResponse;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;-><init>()V
  .line 641
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getBucketName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->setBucketName(Ljava/lang/String;)V
  .line 642
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getDelimiter()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->setDelimiter(Ljava/lang/String;)V
  .line 643
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getNextMarker()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->setMarker(Ljava/lang/String;)V
  .line 644
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getMaxKeys()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->setMaxKeys(I)V
  .line 645
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getPrefix()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->setPrefix(Ljava/lang/String;)V
    const/4 p1, 0
  .line 646
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->setTruncated(Z)V
    return-object v0
  :L0
  .line 650
    new-instance v0, Lcom/baidubce/services/bos/model/ListObjectsRequest;
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getBucketName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;-><init>(Ljava/lang/String;)V
  .line 651
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getPrefix()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->withPrefix(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getNextMarker()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->withMarker(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
    move-result-object v0
  .line 652
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getDelimiter()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->withDelimiter(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getMaxKeys()I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->withMaxKeys(I)Lcom/baidubce/services/bos/model/ListObjectsRequest;
    move-result-object p1
  .line 650
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClient;->listObjects(Lcom/baidubce/services/bos/model/ListObjectsRequest;)Lcom/baidubce/services/bos/model/ListObjectsResponse;
    move-result-object p1
    return-object p1
.end method

.method public listObjects(Lcom/baidubce/services/bos/model/ListObjectsRequest;)Lcom/baidubce/services/bos/model/ListObjectsResponse;
  .registers 6
  .line 599
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 600
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 601
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getPrefix()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L0
  .line 602
    const-string v1, "prefix"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getPrefix()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 604
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getMarker()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L1
  .line 605
    const-string v1, "marker"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getMarker()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 607
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getDelimiter()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L2
  .line 608
    const-string v1, "delimiter"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getDelimiter()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 610
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getMaxKeys()I
    move-result v1
    if-ltz v1, :L3
  .line 611
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getMaxKeys()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "maxKeys"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 614
    const-class v1, Lcom/baidubce/services/bos/model/ListObjectsResponse;
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object v0
    check-cast v0, Lcom/baidubce/services/bos/model/ListObjectsResponse;
  .line 616
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getBucketName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->setBucketName(Ljava/lang/String;)V
  .line 617
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/ListObjectsResponse;->getContents()Ljava/util/List;
    move-result-object v1
  .line 618
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidubce/services/bos/model/BosObjectSummary;
  .line 619
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->getBucketName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Lcom/baidubce/services/bos/model/BosObjectSummary;->setBucketName(Ljava/lang/String;)V
    goto :L4
  :L5
    return-object v0
.end method

.method public listObjects(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsResponse;
  .registers 3
  .line 567
    new-instance v0, Lcom/baidubce/services/bos/model/ListObjectsRequest;
    invoke-direct { v0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->listObjects(Lcom/baidubce/services/bos/model/ListObjectsRequest;)Lcom/baidubce/services/bos/model/ListObjectsResponse;
    move-result-object p1
    return-object p1
.end method

.method public listObjects(Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsResponse;
  .registers 4
  .line 585
    new-instance v0, Lcom/baidubce/services/bos/model/ListObjectsRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->listObjects(Lcom/baidubce/services/bos/model/ListObjectsRequest;)Lcom/baidubce/services/bos/model/ListObjectsResponse;
    move-result-object p1
    return-object p1
.end method

.method public listParts(Lcom/baidubce/services/bos/model/ListPartsRequest;)Lcom/baidubce/services/bos/model/ListPartsResponse;
  .registers 5
  .line 1476
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1478
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1479
    const-string/jumbo v1, "uploadId"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->getUploadId()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1480
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->getMaxParts()I
    move-result v1
    if-ltz v1, :L0
  .line 1482
    const-string v2, "maxParts"
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 1484
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->getPartNumberMarker()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "partNumberMarker"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1486
    const-class v1, Lcom/baidubce/services/bos/model/ListPartsResponse;
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object v0
    check-cast v0, Lcom/baidubce/services/bos/model/ListPartsResponse;
  .line 1487
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->getBucketName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/ListPartsResponse;->setBucketName(Ljava/lang/String;)V
    return-object v0
.end method

.method public listParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListPartsResponse;
  .registers 5
  .line 1465
    new-instance v0, Lcom/baidubce/services/bos/model/ListPartsRequest;
    invoke-direct { v0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/ListPartsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->listParts(Lcom/baidubce/services/bos/model/ListPartsRequest;)Lcom/baidubce/services/bos/model/ListPartsResponse;
    move-result-object p1
    return-object p1
.end method

.method public putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 3
    const/4 v0, 0
  .line 1090
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 5
  .line 1104
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1105
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->getKey()Ljava/lang/String;
    move-result-object v0
    const-string v1, "object key should not be null or empty"
    invoke-direct { p0, v0, v1 }, Lcom/baidubce/services/bos/BosClient;->assertStringNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V
  .line 1107
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->PUT:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 1109
    invoke-direct { p0, p1, v0, p2 }, Lcom/baidubce/services/bos/BosClient;->uploadObject(Lcom/baidubce/services/bos/model/PutObjectRequest;Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/services/bos/model/BosResponse;
    move-result-object p1
  .line 1110
    new-instance p2, Lcom/baidubce/services/bos/model/PutObjectResponse;
    invoke-direct { p2 }, Lcom/baidubce/services/bos/model/PutObjectResponse;-><init>()V
  .line 1111
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getETag()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/baidubce/services/bos/model/PutObjectResponse;->setETag(Ljava/lang/String;)V
    return-object p2
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 5
  .line 813
    new-instance v0, Lcom/baidubce/services/bos/model/PutObjectRequest;
    invoke-direct { v0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 6
  .line 828
    new-instance v0, Lcom/baidubce/services/bos/model/PutObjectRequest;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 5
  .line 1062
    new-instance v0, Lcom/baidubce/services/bos/model/PutObjectRequest;
    invoke-direct { v0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 6
  .line 1077
    new-instance v0, Lcom/baidubce/services/bos/model/PutObjectRequest;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 842
    const-string v0, "UTF-8"
    invoke-virtual { p3, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p3
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 844
    new-instance p2, Lcom/baidubce/BceClientException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "Fail to get bytes:"
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-direct { p2, p3, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .line 861
    const-string v0, "UTF-8"
    invoke-virtual { p3, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p3
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/BosClient;->putObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 863
    new-instance p2, Lcom/baidubce/BceClientException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Fail to get bytes:"
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;
    move-result-object p4
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-direct { p2, p3, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;[B)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 5
  .line 877
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public putObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
  .registers 9
  .line 1046
    invoke-virtual { p4 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    if-nez v0, :L0
  .line 1047
    array-length v0, p3
    int-to-long v0, v0
    invoke-virtual { p4, v0, v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
  :L0
  .line 1049
    new-instance v0, Lcom/baidubce/services/bos/model/PutObjectRequest;
    invoke-static { p3 }, Lcom/baidubce/internal/RestartableInputStream;->wrap([B)Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p3
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Lcom/baidubce/services/bos/model/PutObjectRequest;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p1
    return-object p1
.end method

.method public setBucketAcl(Lcom/baidubce/services/bos/model/SetBucketAclRequest;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .catch Ljava/io/UnsupportedEncodingException; { :L1 .. :L2 } :L3
  .registers 5
  .line 405
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 407
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->PUT:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v0
  .line 408
    const-string v1, "acl"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 410
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->getCannedAcl()Lcom/baidubce/services/bos/model/CannedAccessControlList;
    move-result-object v1
    if-eqz v1, :L0
  .line 411
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->getCannedAcl()Lcom/baidubce/services/bos/model/CannedAccessControlList;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/CannedAccessControlList;->toString()Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v1, "x-bce-acl"
    invoke-virtual { v0, v1, p1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 412
    invoke-direct { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->setZeroContentLength(Lcom/baidubce/internal/InternalRequest;)V
    goto :L5
  :L0
  .line 413
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->getAccessControlList()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L4
  .line 415
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->getAccessControlList()Ljava/util/List;
    move-result-object p1
  :L1
  .line 417
    invoke-static { p1 }, Lcom/baidubce/util/JsonUtils;->setAclJson(Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    const-string v1, "UTF-8"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p1
  :L2
  .line 421
    array-length v1, p1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "Content-Length"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 422
    const-string v1, "Content-Type"
    const-string v2, "application/json"
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 423
    invoke-static { p1 }, Lcom/baidubce/internal/RestartableInputStream;->wrap([B)Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
    goto :L5
  :L3
    move-exception p1
  .line 419
    new-instance v0, Lcom/baidubce/BceClientException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Fail to get UTF-8 bytes:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
  :L4
  .line 425
    const-string p1, "request.acl should not be null."
    invoke-static { v2, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  :L5
  .line 428
    const-class p1, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, v0, p1 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    return-void
.end method

.method public setBucketAcl(Ljava/lang/String;Lcom/baidubce/services/bos/model/CannedAccessControlList;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 4
  .line 394
    new-instance v0, Lcom/baidubce/services/bos/model/SetBucketAclRequest;
    invoke-direct { v0, p1, p2 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;-><init>(Ljava/lang/String;Lcom/baidubce/services/bos/model/CannedAccessControlList;)V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/BosClient;->setBucketAcl(Lcom/baidubce/services/bos/model/SetBucketAclRequest;)V
    return-void
.end method

.method public uploadPart(Lcom/baidubce/services/bos/model/UploadPartRequest;)Lcom/baidubce/services/bos/model/UploadPartResponse;
  .registers 3
    const/4 v0, 0
  .line 1452
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->uploadPart(Lcom/baidubce/services/bos/model/UploadPartRequest;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/services/bos/model/UploadPartResponse;
    move-result-object p1
    return-object p1
.end method

.method public uploadPart(Lcom/baidubce/services/bos/model/UploadPartRequest;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/services/bos/model/UploadPartResponse;
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L5 } :L13
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L8
  .catchall { :L5 .. :L6 } :L13
  .catchall { :L6 .. :L10 } :L13
  .catch Ljava/lang/Exception; { :L11 .. :L12 } :L12
  .catch Ljava/lang/Exception; { :L14 .. :L15 } :L15
  .registers 9
    const-string v0, "Unable to verify integrity of data upload:"
  .line 1385
    const-string v1, "request should not be null."
    invoke-static { p1, v1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1386
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartSize()J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
    const-string v2, "partSize should not be null"
    invoke-static { v1, v2 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1387
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartNumber()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const-string v2, "partNumber should not be null"
    invoke-static { v1, v2 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1389
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartSize()J
    move-result-wide v1
    const-wide v3, 5368709120L
    cmp-long v1, v1, v3
    if-gtz v1, :L16
  .line 1394
    sget-object v1, Lcom/baidubce/http/HttpMethodName;->PUT:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, v1 }, Lcom/baidubce/services/bos/BosClient;->createRequest(Lcom/baidubce/model/AbstractBceRequest;Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/internal/InternalRequest;
    move-result-object v1
  .line 1395
    const-string/jumbo v2, "uploadId"
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getUploadId()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1396
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartNumber()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "partNumber"
    invoke-virtual { v1, v3, v2 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .line 1397
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartSize()J
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v2
    const-string v3, "Content-Length"
    invoke-virtual { v1, v3, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 1399
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getInputStream()Ljava/io/InputStream;
    move-result-object v2
  .line 1401
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getMd5Digest()Ljava/lang/String;
    move-result-object v3
    if-nez v3, :L3
  :L0
  .line 1403
    new-instance v3, Lcom/baidubce/util/MD5DigestCalculatingInputStream;
    invoke-direct { v3, v2 }, Lcom/baidubce/util/MD5DigestCalculatingInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
    move-object v2, v3
    goto :L4
  :L2
    move-exception v3
  .line 1406
    const-string v4, "Unable to verify data integrity."
    invoke-static { v4, v3 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L3
    const/4 v3, 0
  :L4
  .line 1411
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartSize()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
    invoke-direct { p0, v2, v4 }, Lcom/baidubce/services/bos/BosClient;->wrapRestartableInputStream(Ljava/io/InputStream;Ljava/lang/Long;)Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v4
    invoke-virtual { v1, v4 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
  .line 1412
    const-class v4, Lcom/baidubce/services/bos/model/BosResponse;
    invoke-virtual { p0, v1, v4, p2 }, Lcom/baidubce/services/bos/BosClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p2
    check-cast p2, Lcom/baidubce/services/bos/model/BosResponse;
    if-eqz v3, :L9
  .line 1415
    invoke-virtual { v3 }, Lcom/baidubce/util/MD5DigestCalculatingInputStream;->getMd5Digest()[B
    move-result-object v1
  :L5
  .line 1418
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getETag()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v3
    invoke-static { v3 }, Lcom/baidubce/util/ConvertUtils;->decodeHex([C)[B
    move-result-object v0
  :L6
  .line 1423
    invoke-static { v1, v0 }, Ljava/util/Arrays;->equals([B[B)Z
    move-result v0
    if-eqz v0, :L7
    goto :L9
  :L7
  .line 1424
    new-instance p1, Lcom/baidubce/BceClientException;
    const-string p2, "Unable to verify integrity of data upload.  Client calculated content hash didn't match hash calculated by Baidu BOS.  You may need to delete the data stored in Baidu BOS."
    invoke-direct { p1, p2 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p1
  :L8
    move-exception p1
  .line 1420
    new-instance p2, Lcom/baidubce/BceClientException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p2, v0, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L9
  .line 1430
    new-instance v0, Lcom/baidubce/services/bos/model/UploadPartResponse;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/UploadPartResponse;-><init>()V
  .line 1431
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;->getETag()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v0, p2 }, Lcom/baidubce/services/bos/model/UploadPartResponse;->setETag(Ljava/lang/String;)V
  .line 1432
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartNumber()I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/services/bos/model/UploadPartResponse;->setPartNumber(I)V
  :L10
    if-eqz v2, :L12
  :L11
  .line 1437
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L12
    return-object v0
  :L13
    move-exception p1
    if-eqz v2, :L15
  :L14
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L15
  .line 1439
    throw p1
  :L16
  .line 1390
    new-instance p2, Lcom/baidubce/BceClientException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "PartNumber "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->getPartNumber()I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " : Part Size should not be more than 5GB."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p2
.end method
