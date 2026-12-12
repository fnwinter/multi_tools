.class public Lcom/baidu/trace/i;
.super Ljava/lang/Object;

.field public a:Z

.field public b:B

.field public c:B

.field public d:S

.field public e:S

.field public f:I

.field public g:J

.field public h:J

.field public i:I

.field public j:I

.field public k:I

.field public l:B

.method public constructor <init>()V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/i;->a:Z
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/baidu/trace/i;->h:J
    const v0, 2147483647
    iput v0, p0, Lcom/baidu/trace/i;->i:I
    iput v0, p0, Lcom/baidu/trace/i;->j:I
    iput v0, p0, Lcom/baidu/trace/i;->k:I
    const/16 v0, 48
    iput-byte v0, p0, Lcom/baidu/trace/i;->l:B
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L8
  .registers 13
    const-string v0, "image_command"
    const-string v1, "UTF-8"
    const-string v2, "object_key"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L0
    new-instance v0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getTag()I
    move-result p0
    const/4 v1, 2
    const-string v2, "objectKey\u53c2\u6570\u9519\u8bef"
    invoke-direct { v0, p0, v1, v2 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;-><init>(IILjava/lang/String;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/bos/OnBosListener;->onGeneratePresignedUrlCallback(Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;)V
    return-void
  :L0
    new-instance v3, Ljava/util/TreeMap;
    invoke-direct { v3 }, Ljava/util/TreeMap;-><init>()V
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v2, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    goto :L4
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v2, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v2
    if-eqz v2, :L5
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/BosObjectType;->name()Ljava/lang/String;
    move-result-object v2
    const-string v4, "object_type"
    invoke-virtual { v3, v4, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    invoke-static { p0 }, Lcom/baidu/trace/j;->a(Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L9
  :L6
    invoke-static { v2, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v3, v0, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    goto :L9
  :L8
    invoke-virtual { v3, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    sget-object v7, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getServiceId()J
    move-result-wide v0
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v3, v0, v1, v2 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v9
    const/4 v5, 3
    const-string v6, "object/generatepresignedurl"
    const/4 v8, 3
    move-object v4, p0
    move-object v10, p1
    invoke-static/range { v4 .. v10 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v3 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/bos/BosGetObjectRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 12
    const-string v0, "object_key"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGetObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    new-instance v0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGetObjectRequest;->getTag()I
    move-result p0
    const/4 v1, 2
    const-string v2, "objectKey\u53c2\u6570\u9519\u8bef"
    invoke-direct { v0, p0, v1, v2 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;-><init>(IILjava/lang/String;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/bos/OnBosListener;->onGetObjectCallback(Lcom/baidu/trace/api/bos/BosGetObjectResponse;)V
    return-void
  :L0
    new-instance v1, Ljava/util/TreeMap;
    invoke-direct { v1 }, Ljava/util/TreeMap;-><init>()V
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGetObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v2
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    goto :L4
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGetObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGetObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v0
    if-eqz v0, :L5
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGetObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/api/bos/BosObjectType;->name()Ljava/lang/String;
    move-result-object v0
    const-string v2, "object_type"
    invoke-virtual { v1, v2, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    sget-object v6, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosGetObjectRequest;->getServiceId()J
    move-result-wide v2
    sget-object v0, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v1, v2, v3, v0 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v8
    const/4 v4, 3
    const-string v5, "object/preparetoget"
    const/4 v7, 2
    move-object v3, p0
    move-object v9, p1
    invoke-static/range { v3 .. v9 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v1 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/bos/BosPutObjectRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L11
  .registers 13
    const-string v0, "object_key"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    new-instance v0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getTag()I
    move-result p0
    const/4 v1, 2
    const-string v2, "objectKey\u53c2\u6570\u9519\u8bef"
    invoke-direct { v0, p0, v1, v2 }, Lcom/baidu/trace/api/bos/BosPutObjectResponse;-><init>(IILjava/lang/String;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/bos/OnBosListener;->onPutObjectCallback(Lcom/baidu/trace/api/bos/BosPutObjectResponse;)V
    return-void
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getFile()Ljava/io/File;
    move-result-object v1
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/io/File;->length()J
    move-result-wide v1
    goto :L8
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getStringData()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L3
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
  :L2
    int-to-long v1, v1
    goto :L8
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getByteArray()[B
    move-result-object v1
    if-eqz v1, :L4
    array-length v1, v1
    goto :L2
  :L4
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getStreamData()Ljava/io/InputStream;
    move-result-object v1
    if-eqz v1, :L7
  :L5
    invoke-virtual { v1 }, Ljava/io/InputStream;->available()I
    move-result v1
  :L6
    goto :L2
  :L7
    const-wide/16 v1, 0
  :L8
    invoke-virtual { p0, v1, v2 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->setObjectSize(J)V
    new-instance v3, Ljava/util/TreeMap;
    invoke-direct { v3 }, Ljava/util/TreeMap;-><init>()V
  :L9
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v4
    const-string v5, "UTF-8"
    invoke-static { v4, v5 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v0, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L10
    goto :L12
  :L11
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v0, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L12
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v0
    if-eqz v0, :L13
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/api/bos/BosObjectType;->name()Ljava/lang/String;
    move-result-object v0
    const-string v4, "object_type"
    invoke-virtual { v3, v4, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L13
    const-wide/16 v4, 1024
    div-long/2addr v1, v4
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
    const-string v1, "object_size"
    invoke-virtual { v3, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v7, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getServiceId()J
    move-result-wide v0
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v3, v0, v1, v2 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v9
    const/4 v5, 3
    const-string v6, "object/preparetoput"
    const/4 v8, 1
    move-object v4, p0
    move-object v10, p1
    invoke-static/range { v4 .. v10 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v3 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method
