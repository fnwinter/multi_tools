.class public Lcom/baidubce/services/bos/model/AppendObjectRequest;
.super Lcom/baidubce/services/bos/model/PutObjectRequest;
.source "AppendObjectRequest.java"

.field private offset:Ljava/lang/Long;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
  .registers 10
  .line 48
    new-instance v5, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v5 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 49
    const-string p1, "file should not be null."
    invoke-static { v3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 11
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v5, p4
  .line 64
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 65
    const-string p1, "file should not be null."
    invoke-static { v3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 66
    const-string p1, "metadata should not be null."
    invoke-static { v5, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 6
  .line 114
    invoke-direct/range { p0 .. p5 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
  .registers 10
  .line 79
    new-instance v5, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v5 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    const/4 v3, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v4, p3
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 80
    const-string p1, "inputStream should not be null."
    invoke-static { v4, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 11
    const/4 v3, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v4, p3
    move-object v5, p4
  .line 95
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 96
    const-string p1, "inputStream should not be null."
    invoke-static { v4, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 97
    const-string p1, "metadata should not be null."
    invoke-static { v5, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public getOffset()Ljava/lang/Long;
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/baidubce/services/bos/model/AppendObjectRequest;->offset:Ljava/lang/Long;
    return-object v0
.end method

.method public setOffset(Ljava/lang/Long;)V
  .registers 2
  .line 132
    iput-object p1, p0, Lcom/baidubce/services/bos/model/AppendObjectRequest;->offset:Ljava/lang/Long;
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .registers 2
  .line 232
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withFile(Ljava/io/File;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .registers 2
  .line 185
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->setFile(Ljava/io/File;)V
    return-object p0
.end method

.method public bridge synthetic withFile(Ljava/io/File;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withFile(Ljava/io/File;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withInputStream(Ljava/io/InputStream;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .registers 2
  .line 203
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->setInputStream(Ljava/io/InputStream;)V
    return-object p0
.end method

.method public bridge synthetic withInputStream(Ljava/io/InputStream;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withInputStream(Ljava/io/InputStream;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .registers 2
  .line 246
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .registers 2
  .line 167
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    return-object p0
.end method

.method public bridge synthetic withObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withOffset(Ljava/lang/Long;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .registers 2
  .line 143
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->setOffset(Ljava/lang/Long;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
  .registers 2
  .line 217
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AppendObjectRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/AppendObjectRequest;
    move-result-object p1
    return-object p1
.end method
