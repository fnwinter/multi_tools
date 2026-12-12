.class public Lcom/baidubce/services/bos/model/PutObjectRequest;
.super Lcom/baidubce/services/bos/model/GenericObjectRequest;
.source "PutObjectRequest.java"

.field private file:Ljava/io/File;

.field private inputStream:Ljava/io/InputStream;

.field private objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;

.field private storageClass:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
  .registers 10
  .line 65
    new-instance v5, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v5 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 66
    const-string p1, "file should not be null."
    invoke-static { p3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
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
  .line 80
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 81
    const-string p1, "file should not be null."
    invoke-static { p3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 82
    const-string p1, "metadata should not be null."
    invoke-static { p4, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 6
  .line 127
    invoke-direct { p0, p1, p2 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 48
    new-instance p1, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
  .line 128
    iput-object p3, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->file:Ljava/io/File;
  .line 129
    iput-object p4, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->inputStream:Ljava/io/InputStream;
  .line 130
    iput-object p5, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
  .registers 10
  .line 94
    new-instance v5, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v5 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    const/4 v3, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v4, p3
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 95
    const-string p1, "inputStream should not be null."
    invoke-static { p3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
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
  .line 109
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .line 110
    const-string p1, "inputStream should not be null."
    invoke-static { p3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 111
    const-string p1, "metadata should not be null."
    invoke-static { p4, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public getFile()Ljava/io/File;
  .registers 2
  .line 174
    iget-object v0, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->file:Ljava/io/File;
    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
  .registers 2
  .line 264
    iget-object v0, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->inputStream:Ljava/io/InputStream;
    return-object v0
.end method

.method public getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
  .line 217
    iget-object v0, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public getStorageClass()Ljava/lang/String;
  .registers 2
  .line 302
    iget-object v0, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->storageClass:Ljava/lang/String;
    return-object v0
.end method

.method public setFile(Ljava/io/File;)V
  .registers 2
  .line 184
    iput-object p1, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->file:Ljava/io/File;
    return-void
.end method

.method public setInputStream(Ljava/io/InputStream;)V
  .registers 2
  .line 275
    iput-object p1, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->inputStream:Ljava/io/InputStream;
    return-void
.end method

.method public setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
  .line 233
    iput-object p1, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public setStorageClass(Ljava/lang/String;)V
  .registers 2
  .line 312
    iput-object p1, p0, Lcom/baidubce/services/bos/model/PutObjectRequest;->storageClass:Ljava/lang/String;
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 149
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withFile(Ljava/io/File;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 200
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->setFile(Ljava/io/File;)V
    return-object p0
.end method

.method public withInputStream(Ljava/io/InputStream;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 291
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->setInputStream(Ljava/io/InputStream;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 163
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public withObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 252
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/PutObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 135
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public withStorageClass(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PutObjectRequest;
  .registers 2
  .line 324
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PutObjectRequest;->setStorageClass(Ljava/lang/String;)V
    return-object p0
.end method
