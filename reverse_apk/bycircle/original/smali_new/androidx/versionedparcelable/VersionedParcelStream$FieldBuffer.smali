.class Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;
.super Ljava/lang/Object;
.source "VersionedParcelStream.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/versionedparcelable/VersionedParcelStream;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "FieldBuffer"
.end annotation

.field final mDataStream:Ljava/io/DataOutputStream;

.field private final mFieldId:I

.field final mOutput:Ljava/io/ByteArrayOutputStream;

.field private final mTarget:Ljava/io/DataOutputStream;

.method constructor <init>(ILjava/io/DataOutputStream;)V
  .registers 5
  .line 549
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 544
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    iput-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mOutput:Ljava/io/ByteArrayOutputStream;
  .line 545
    new-instance v1, Ljava/io/DataOutputStream;
    invoke-direct { v1, v0 }, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    iput-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mDataStream:Ljava/io/DataOutputStream;
  .line 550
    iput p1, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mFieldId:I
  .line 551
    iput-object p2, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mTarget:Ljava/io/DataOutputStream;
    return-void
.end method

.method flushField()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 555
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mDataStream:Ljava/io/DataOutputStream;
    invoke-virtual { v0 }, Ljava/io/DataOutputStream;->flush()V
  .line 556
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mOutput:Ljava/io/ByteArrayOutputStream;
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v0
  .line 557
    iget v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mFieldId:I
    shl-int/lit8 v1, v1, 16
    const v2, 65535
    if-lt v0, v2, :L0
    move v3, v2
    goto :L1
  :L0
    move v3, v0
  :L1
    or-int/2addr v1, v3
  .line 558
    iget-object v3, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mTarget:Ljava/io/DataOutputStream;
    invoke-virtual { v3, v1 }, Ljava/io/DataOutputStream;->writeInt(I)V
    if-lt v0, v2, :L2
  .line 560
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mTarget:Ljava/io/DataOutputStream;
    invoke-virtual { v1, v0 }, Ljava/io/DataOutputStream;->writeInt(I)V
  :L2
  .line 562
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mOutput:Ljava/io/ByteArrayOutputStream;
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mTarget:Ljava/io/DataOutputStream;
    invoke-virtual { v0, v1 }, Ljava/io/ByteArrayOutputStream;->writeTo(Ljava/io/OutputStream;)V
    return-void
.end method
