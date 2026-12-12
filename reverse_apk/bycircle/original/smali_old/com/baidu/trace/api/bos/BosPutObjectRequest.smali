.class public final Lcom/baidu/trace/api/bos/BosPutObjectRequest;
.super Lcom/baidu/trace/api/bos/BosObjectRequest;

.field private a:Ljava/io/File;

.field private b:Ljava/io/InputStream;

.field private c:[B

.field private d:Ljava/lang/String;

.field private e:J

.method private constructor <init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/io/File;Ljava/io/InputStream;[BLjava/lang/String;)V
  .registers 10
    invoke-direct/range { p0 .. p5 }, Lcom/baidu/trace/api/bos/BosObjectRequest;-><init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;)V
    const-wide/16 p1, 0
    iput-wide p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->e:J
    iput-object p6, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->a:Ljava/io/File;
    iput-object p7, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->b:Ljava/io/InputStream;
    iput-object p8, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->c:[B
    iput-object p9, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->d:Ljava/lang/String;
    return-void
.end method

.method public static buildByteArrayRequest(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;[B)Lcom/baidu/trace/api/bos/BosPutObjectRequest;
  .registers 17
    new-instance v10, Lcom/baidu/trace/api/bos/BosPutObjectRequest;
    const/4 v7, 0
    const/4 v9, 0
    const/4 v6, 0
    move-object v0, v10
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object/from16 v8, p5
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;-><init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/io/File;Ljava/io/InputStream;[BLjava/lang/String;)V
    return-object v10
.end method

.method public static buildFileRequest(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/io/File;)Lcom/baidu/trace/api/bos/BosPutObjectRequest;
  .registers 17
    new-instance v10, Lcom/baidu/trace/api/bos/BosPutObjectRequest;
    const/4 v8, 0
    const/4 v9, 0
    const/4 v7, 0
    move-object v0, v10
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object/from16 v6, p5
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;-><init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/io/File;Ljava/io/InputStream;[BLjava/lang/String;)V
    return-object v10
.end method

.method public static buildStreamReqeust(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/io/InputStream;)Lcom/baidu/trace/api/bos/BosPutObjectRequest;
  .registers 17
    new-instance v10, Lcom/baidu/trace/api/bos/BosPutObjectRequest;
    const/4 v8, 0
    const/4 v9, 0
    const/4 v6, 0
    move-object v0, v10
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object/from16 v7, p5
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;-><init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/io/File;Ljava/io/InputStream;[BLjava/lang/String;)V
    return-object v10
.end method

.method public static buildStringRequest(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/lang/String;)Lcom/baidu/trace/api/bos/BosPutObjectRequest;
  .registers 17
    new-instance v10, Lcom/baidu/trace/api/bos/BosPutObjectRequest;
    const/4 v7, 0
    const/4 v8, 0
    const/4 v6, 0
    move-object v0, v10
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object/from16 v9, p5
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;-><init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;Ljava/io/File;Ljava/io/InputStream;[BLjava/lang/String;)V
    return-object v10
.end method

.method public final getByteArray()[B
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->c:[B
    return-object v0
.end method

.method public final getFile()Ljava/io/File;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->a:Ljava/io/File;
    return-object v0
.end method

.method public final getObjectSize()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->e:J
    return-wide v0
.end method

.method public final getStreamData()Ljava/io/InputStream;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->b:Ljava/io/InputStream;
    return-object v0
.end method

.method public final getStringData()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->d:Ljava/lang/String;
    return-object v0
.end method

.method public final setByteArray([B)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->c:[B
    return-void
.end method

.method public final setFile(Ljava/io/File;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->a:Ljava/io/File;
    return-void
.end method

.method public final setObjectSize(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->e:J
    return-void
.end method

.method public final setStreamData(Ljava/io/InputStream;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->b:Ljava/io/InputStream;
    return-void
.end method

.method public final setStringData(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->d:Ljava/lang/String;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "BosPutObjectRequest{file="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->a:Ljava/io/File;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", streamData="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->b:Ljava/io/InputStream;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", byteArray="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->c:[B
    if-nez v1, :L0
    const-string v1, "null"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L5
  :L0
    const/16 v1, 91
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    const/4 v1, 0
  :L1
    iget-object v2, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->c:[B
    array-length v2, v2
    if-ge v1, v2, :L4
    if-nez v1, :L2
    const-string v2, ""
    goto :L3
  :L2
    const-string v2, ", "
  :L3
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    iget-object v3, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->c:[B
    aget-byte v3, v3, v1
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    const/16 v1, 93
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
  :L5
    const-string v1, ", stringData='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->d:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', objectSize="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-wide v1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->e:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
