.class Landroidx/versionedparcelable/VersionedParcelStream$1;
.super Ljava/io/FilterInputStream;
.source "VersionedParcelStream.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/versionedparcelable/VersionedParcelStream;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/versionedparcelable/VersionedParcelStream;

.method constructor <init>(Landroidx/versionedparcelable/VersionedParcelStream;Ljava/io/InputStream;)V
  .registers 3
  .line 85
    iput-object p1, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    invoke-direct { p0, p2 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
    return-void
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 88
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v0, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    const/4 v1, -1
    if-eq v0, v1, :L1
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v0, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v1, v1, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    if-ge v0, v1, :L0
    goto :L1
  :L0
  .line 89
    new-instance v0, Ljava/io/IOException;
    invoke-direct { v0 }, Ljava/io/IOException;-><init>()V
    throw v0
  :L1
  .line 91
    invoke-super { p0 }, Ljava/io/FilterInputStream;->read()I
    move-result v0
  .line 92
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v2, v1, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    add-int/lit8 v2, v2, 1
    iput v2, v1, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 98
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v0, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    const/4 v1, -1
    if-eq v0, v1, :L1
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v0, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v1, v1, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    if-ge v0, v1, :L0
    goto :L1
  :L0
  .line 99
    new-instance p1, Ljava/io/IOException;
    invoke-direct { p1 }, Ljava/io/IOException;-><init>()V
    throw p1
  :L1
  .line 101
    invoke-super { p0, p1, p2, p3 }, Ljava/io/FilterInputStream;->read([BII)I
    move-result p1
    if-lez p1, :L2
  .line 103
    iget-object p2, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget p3, p2, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    add-int/2addr p3, p1
    iput p3, p2, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
  :L2
    return p1
.end method

.method public skip(J)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 110
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v0, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    const/4 v1, -1
    if-eq v0, v1, :L1
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v0, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v1, v1, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    if-ge v0, v1, :L0
    goto :L1
  :L0
  .line 111
    new-instance p1, Ljava/io/IOException;
    invoke-direct { p1 }, Ljava/io/IOException;-><init>()V
    throw p1
  :L1
  .line 113
    invoke-super { p0, p1, p2 }, Ljava/io/FilterInputStream;->skip(J)J
    move-result-wide p1
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-lez v0, :L2
  .line 115
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$1;->this$0:Landroidx/versionedparcelable/VersionedParcelStream;
    iget v1, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    long-to-int v2, p1
    add-int/2addr v1, v2
    iput v1, v0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
  :L2
    return-wide p1
.end method
