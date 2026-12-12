.class Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory$1;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;
.source "DataUrlLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory;-><init>()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder<",
    "Ljava/io/InputStream;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory;

.method constructor <init>(Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory;)V
  .registers 2
  .line 127
    iput-object p1, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory$1;->this$0:Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public close(Ljava/io/InputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 152
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
    return-void
.end method

.method public bridge synthetic close(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 127
    check-cast p1, Ljava/io/InputStream;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory$1;->close(Ljava/io/InputStream;)V
    return-void
.end method

.method public decode(Ljava/lang/String;)Ljava/io/InputStream;
  .registers 6
  .line 130
    const-string v0, "data:image"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
    const/16 v0, 44
  .line 134
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
    const/4 v1, 0
  .line 139
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
  .line 140
    const-string v3, ";base64"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L0
    add-int/lit8 v0, v0, 1
  .line 144
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
  .line 145
    invoke-static { p1, v1 }, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object p1
  .line 147
    new-instance v0, Ljava/io/ByteArrayInputStream;
    invoke-direct { v0, p1 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    return-object v0
  :L0
  .line 141
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Not a base64 image data URL."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 136
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Missing comma in data URL."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 131
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Not a valid image data URL."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public bridge synthetic decode(Ljava/lang/String;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalArgumentException;
    }
  .end annotation
  .registers 2
  .line 127
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/model/DataUrlLoader$StreamFactory$1;->decode(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p1
    return-object p1
.end method

.method public getDataClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 157
    const-class v0, Ljava/io/InputStream;
    return-object v0
.end method
