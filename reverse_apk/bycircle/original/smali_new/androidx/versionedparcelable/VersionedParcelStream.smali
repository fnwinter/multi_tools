.class Landroidx/versionedparcelable/VersionedParcelStream;
.super Landroidx/versionedparcelable/VersionedParcel;
.source "VersionedParcelStream.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;
  }
.end annotation

.field private final static TYPE_BOOLEAN:I = 5

.field private final static TYPE_BOOLEAN_ARRAY:I = 6

.field private final static TYPE_DOUBLE:I = 7

.field private final static TYPE_DOUBLE_ARRAY:I = 8

.field private final static TYPE_FLOAT:I = 13

.field private final static TYPE_FLOAT_ARRAY:I = 14

.field private final static TYPE_INT:I = 9

.field private final static TYPE_INT_ARRAY:I = 10

.field private final static TYPE_LONG:I = 11

.field private final static TYPE_LONG_ARRAY:I = 12

.field private final static TYPE_NULL:I = 0

.field private final static TYPE_STRING:I = 3

.field private final static TYPE_STRING_ARRAY:I = 4

.field private final static TYPE_SUB_BUNDLE:I = 1

.field private final static TYPE_SUB_PERSISTABLE_BUNDLE:I = 2

.field private final static UTF_16:Ljava/nio/charset/Charset;

.field mCount:I

.field private mCurrentInput:Ljava/io/DataInputStream;

.field private mCurrentOutput:Ljava/io/DataOutputStream;

.field private mFieldBuffer:Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;

.field private mFieldId:I

.field mFieldSize:I

.field private mIgnoreParcelables:Z

.field private final mMasterInput:Ljava/io/DataInputStream;

.field private final mMasterOutput:Ljava/io/DataOutputStream;

.method static constructor <clinit>()V
  .registers 1
  .line 44
    const-string v0, "UTF-16"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Landroidx/versionedparcelable/VersionedParcelStream;->UTF_16:Ljava/nio/charset/Charset;
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
  .registers 9
  .line 76
    new-instance v3, Landroidx/collection/ArrayMap;
    invoke-direct { v3 }, Landroidx/collection/ArrayMap;-><init>()V
    new-instance v4, Landroidx/collection/ArrayMap;
    invoke-direct { v4 }, Landroidx/collection/ArrayMap;-><init>()V
    new-instance v5, Landroidx/collection/ArrayMap;
    invoke-direct { v5 }, Landroidx/collection/ArrayMap;-><init>()V
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Landroidx/versionedparcelable/VersionedParcelStream;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;)V
    return-void
.end method

.method private constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/InputStream;",
      "Ljava/io/OutputStream;",
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/reflect/Method;",
      ">;",
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/reflect/Method;",
      ">;",
      "Landroidx/collection/ArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/Class;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 84
    invoke-direct { p0, p3, p4, p5 }, Landroidx/versionedparcelable/VersionedParcel;-><init>(Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;)V
    const/4 p3, 0
  .line 71
    iput p3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    const/4 p3, -1
  .line 72
    iput p3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldId:I
  .line 73
    iput p3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    const/4 p3, 0
    if-eqz p1, :L0
  .line 85
    new-instance p4, Ljava/io/DataInputStream;
    new-instance p5, Landroidx/versionedparcelable/VersionedParcelStream$1;
    invoke-direct { p5, p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream$1;-><init>(Landroidx/versionedparcelable/VersionedParcelStream;Ljava/io/InputStream;)V
    invoke-direct { p4, p5 }, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    goto :L1
  :L0
    move-object p4, p3
  :L1
    iput-object p4, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mMasterInput:Ljava/io/DataInputStream;
    if-eqz p2, :L2
  .line 120
    new-instance p3, Ljava/io/DataOutputStream;
    invoke-direct { p3, p2 }, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L2
    iput-object p3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mMasterOutput:Ljava/io/DataOutputStream;
  .line 121
    iput-object p4, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
  .line 122
    iput-object p3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    return-void
.end method

.method private readObject(ILjava/lang/String;Landroid/os/Bundle;)V
  .registers 6
    packed-switch p1, :L15
  .line 536
    new-instance p2, Ljava/lang/RuntimeException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "Unknown type "
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p2
  :L0
  .line 533
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readFloatArray()[F
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putFloatArray(Ljava/lang/String;[F)V
    return-void
  :L1
  .line 530
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readFloat()F
    move-result p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V
    return-void
  :L2
  .line 527
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readLongArray()[J
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V
    return-void
  :L3
  .line 524
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readLong()J
    move-result-wide v0
    invoke-virtual { p3, p2, v0, v1 }, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    return-void
  :L4
  .line 521
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readIntArray()[I
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V
    return-void
  :L5
  .line 518
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readInt()I
    move-result p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    return-void
  :L6
  .line 515
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readDoubleArray()[D
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putDoubleArray(Ljava/lang/String;[D)V
    return-void
  :L7
  .line 512
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readDouble()D
    move-result-wide v0
    invoke-virtual { p3, p2, v0, v1 }, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V
    return-void
  :L8
  .line 509
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readBooleanArray()[Z
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putBooleanArray(Ljava/lang/String;[Z)V
    return-void
  :L9
  .line 506
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readBoolean()Z
    move-result p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    return-void
  :L10
    const/4 p1, 0
  .line 503
    new-array p1, p1, [Ljava/lang/String;
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->readArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/String;
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V
    return-void
  :L11
  .line 500
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L12
  .line 497
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readBundle()Landroid/os/Bundle;
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V
    return-void
  :L13
  .line 494
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readBundle()Landroid/os/Bundle;
    move-result-object p1
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V
    return-void
  :L14
    const/4 p1, 0
  .line 491
    invoke-virtual { p3, p2, p1 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    return-void
  :L15
  .packed-switch 0
    :L14
    :L13
    :L12
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method private writeObject(Ljava/lang/Object;)V
  .registers 5
    if-nez p1, :L0
    const/4 p1, 0
  .line 443
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
    return-void
  :L0
  .line 444
    instance-of v0, p1, Landroid/os/Bundle;
    if-eqz v0, :L1
    const/4 v0, 1
  .line 445
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 446
    check-cast p1, Landroid/os/Bundle;
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeBundle(Landroid/os/Bundle;)V
    return-void
  :L1
  .line 447
    instance-of v0, p1, Ljava/lang/String;
    if-eqz v0, :L2
    const/4 v0, 3
  .line 448
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 449
    check-cast p1, Ljava/lang/String;
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeString(Ljava/lang/String;)V
    return-void
  :L2
  .line 450
    instance-of v0, p1, [Ljava/lang/String;
    if-eqz v0, :L3
    const/4 v0, 4
  .line 451
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 452
    check-cast p1, [Ljava/lang/String;
    check-cast p1, [Ljava/lang/String;
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeArray([Ljava/lang/Object;)V
    return-void
  :L3
  .line 453
    instance-of v0, p1, Ljava/lang/Boolean;
    if-eqz v0, :L4
    const/4 v0, 5
  .line 454
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 455
    check-cast p1, Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeBoolean(Z)V
    return-void
  :L4
  .line 456
    instance-of v0, p1, [Z
    if-eqz v0, :L5
    const/4 v0, 6
  .line 457
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 458
    check-cast p1, [Z
    check-cast p1, [Z
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeBooleanArray([Z)V
    return-void
  :L5
  .line 459
    instance-of v0, p1, Ljava/lang/Double;
    if-eqz v0, :L6
    const/4 v0, 7
  .line 460
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 461
    check-cast p1, Ljava/lang/Double;
    invoke-virtual { p1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v0
    invoke-virtual { p0, v0, v1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeDouble(D)V
    return-void
  :L6
  .line 462
    instance-of v0, p1, [D
    if-eqz v0, :L7
    const/16 v0, 8
  .line 463
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 464
    check-cast p1, [D
    check-cast p1, [D
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeDoubleArray([D)V
    return-void
  :L7
  .line 465
    instance-of v0, p1, Ljava/lang/Integer;
    if-eqz v0, :L8
    const/16 v0, 9
  .line 466
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 467
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
    return-void
  :L8
  .line 468
    instance-of v0, p1, [I
    if-eqz v0, :L9
    const/16 v0, 10
  .line 469
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 470
    check-cast p1, [I
    check-cast p1, [I
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeIntArray([I)V
    return-void
  :L9
  .line 471
    instance-of v0, p1, Ljava/lang/Long;
    if-eqz v0, :L10
    const/16 v0, 11
  .line 472
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 473
    check-cast p1, Ljava/lang/Long;
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    invoke-virtual { p0, v0, v1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeLong(J)V
    return-void
  :L10
  .line 474
    instance-of v0, p1, [J
    if-eqz v0, :L11
    const/16 v0, 12
  .line 475
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 476
    check-cast p1, [J
    check-cast p1, [J
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeLongArray([J)V
    return-void
  :L11
  .line 477
    instance-of v0, p1, Ljava/lang/Float;
    if-eqz v0, :L12
    const/16 v0, 13
  .line 478
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 479
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeFloat(F)V
    return-void
  :L12
  .line 480
    instance-of v0, p1, [F
    if-eqz v0, :L13
    const/16 v0, 14
  .line 481
    invoke-virtual { p0, v0 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeInt(I)V
  .line 482
    check-cast p1, [F
    check-cast p1, [F
    invoke-virtual { p0, p1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeFloatArray([F)V
    return-void
  :L13
  .line 484
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unsupported type "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public closeField()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  .line 142
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldBuffer:Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;
    if-eqz v0, :L3
  :L0
  .line 144
    iget-object v0, v0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mOutput:Ljava/io/ByteArrayOutputStream;
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v0
    if-eqz v0, :L1
  .line 145
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldBuffer:Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;
    invoke-virtual { v0 }, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->flushField()V
  :L1
    const/4 v0, 0
  .line 150
    iput-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldBuffer:Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;
    return-void
  :L2
    move-exception v0
  .line 148
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
  :L3
    return-void
.end method

.method protected createSubParcel()Landroidx/versionedparcelable/VersionedParcel;
  .registers 7
  .line 156
    new-instance v0, Landroidx/versionedparcelable/VersionedParcelStream;
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    iget-object v2, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    iget-object v3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mReadCache:Landroidx/collection/ArrayMap;
    iget-object v4, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mWriteCache:Landroidx/collection/ArrayMap;
    iget-object v5, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mParcelizerCache:Landroidx/collection/ArrayMap;
    invoke-direct/range { v0 .. v5 }, Landroidx/versionedparcelable/VersionedParcelStream;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;Landroidx/collection/ArrayMap;)V
    return-object v0
.end method

.method public isStream()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public readBoolean()Z
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 402
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v0 }, Ljava/io/DataInputStream;->readBoolean()Z
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 404
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public readBundle()Landroid/os/Bundle;
  .registers 6
  .line 429
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readInt()I
    move-result v0
    if-gez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 433
    new-instance v1, Landroid/os/Bundle;
    invoke-direct { v1 }, Landroid/os/Bundle;-><init>()V
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L2
  .line 435
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readString()Ljava/lang/String;
    move-result-object v3
  .line 436
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->readInt()I
    move-result v4
    invoke-direct { p0, v4, v3, v1 }, Landroidx/versionedparcelable/VersionedParcelStream;->readObject(ILjava/lang/String;Landroid/os/Bundle;)V
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v1
.end method

.method public readByteArray()[B
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .line 381
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v0 }, Ljava/io/DataInputStream;->readInt()I
    move-result v0
    if-lez v0, :L2
  .line 383
    new-array v0, v0, [B
  .line 384
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v1, v0 }, Ljava/io/DataInputStream;->readFully([B)V
  :L1
    return-object v0
  :L2
    const/4 v0, 0
    return-object v0
  :L3
    move-exception v0
  .line 390
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method protected readCharSequence()Ljava/lang/CharSequence;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public readDouble()D
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 356
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v0 }, Ljava/io/DataInputStream;->readDouble()D
    move-result-wide v0
  :L1
    return-wide v0
  :L2
    move-exception v0
  .line 358
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public readField(I)Z
  .catch Ljava/io/IOException; { :L1 .. :L6 } :L7
  .registers 6
  :L0
    const/4 v0, 0
  :L1
  .line 164
    iget v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldId:I
    if-ne v1, p1, :L2
    const/4 p1, 1
    return p1
  :L2
  .line 167
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result v1
    if-lez v1, :L3
    return v0
  :L3
  .line 170
    iget v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    iget v2, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
    if-ge v1, v2, :L4
  .line 171
    iget-object v3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mMasterInput:Ljava/io/DataInputStream;
    sub-int/2addr v2, v1
    int-to-long v1, v2
    invoke-virtual { v3, v1, v2 }, Ljava/io/DataInputStream;->skip(J)J
  :L4
    const/4 v1, -1
  .line 173
    iput v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
  .line 174
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mMasterInput:Ljava/io/DataInputStream;
    invoke-virtual { v1 }, Ljava/io/DataInputStream;->readInt()I
    move-result v1
  .line 175
    iput v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCount:I
    const v2, 65535
    and-int v3, v1, v2
    if-ne v3, v2, :L5
  .line 178
    iget-object v3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mMasterInput:Ljava/io/DataInputStream;
    invoke-virtual { v3 }, Ljava/io/DataInputStream;->readInt()I
    move-result v3
  :L5
    shr-int/lit8 v1, v1, 16
    and-int/2addr v1, v2
  .line 181
    iput v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldId:I
  .line 182
    iput v3, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldSize:I
  :L6
    goto :L0
  :L7
    return v0
.end method

.method public readFloat()F
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 347
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v0 }, Ljava/io/DataInputStream;->readFloat()F
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 349
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public readInt()I
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 329
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v0 }, Ljava/io/DataInputStream;->readInt()I
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 331
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public readLong()J
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 338
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v0 }, Ljava/io/DataInputStream;->readLong()J
    move-result-wide v0
  :L1
    return-wide v0
  :L2
    move-exception v0
  .line 340
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public readParcelable()Landroid/os/Parcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroid/os/Parcelable;",
      ">()TT;"
    }
  .end annotation
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public readString()Ljava/lang/String;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .line 365
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v0 }, Ljava/io/DataInputStream;->readInt()I
    move-result v0
    if-lez v0, :L2
  .line 367
    new-array v0, v0, [B
  .line 368
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentInput:Ljava/io/DataInputStream;
    invoke-virtual { v1, v0 }, Ljava/io/DataInputStream;->readFully([B)V
  .line 369
    new-instance v1, Ljava/lang/String;
    sget-object v2, Landroidx/versionedparcelable/VersionedParcelStream;->UTF_16:Ljava/nio/charset/Charset;
    invoke-direct { v1, v0, v2 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
  :L1
    return-object v1
  :L2
    const/4 v0, 0
    return-object v0
  :L3
    move-exception v0
  .line 374
    new-instance v1, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v1, v0 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public readStrongBinder()Landroid/os/IBinder;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public setOutputField(I)V
  .registers 4
  .line 191
    invoke-virtual { p0 }, Landroidx/versionedparcelable/VersionedParcelStream;->closeField()V
  .line 192
    new-instance v0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mMasterOutput:Ljava/io/DataOutputStream;
    invoke-direct { v0, p1, v1 }, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;-><init>(ILjava/io/DataOutputStream;)V
    iput-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mFieldBuffer:Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;
  .line 193
    iget-object p1, v0, Landroidx/versionedparcelable/VersionedParcelStream$FieldBuffer;->mDataStream:Ljava/io/DataOutputStream;
    iput-object p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    return-void
.end method

.method public setSerializationFlags(ZZ)V
  .registers 3
    if-eqz p1, :L0
  .line 137
    iput-boolean p2, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mIgnoreParcelables:Z
    return-void
  :L0
  .line 135
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Serialization of this object is not allowed"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public writeBoolean(Z)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 288
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1 }, Ljava/io/DataOutputStream;->writeBoolean(Z)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 290
    new-instance v0, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v0, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public writeBundle(Landroid/os/Bundle;)V
  .catch Ljava/io/IOException; { :L0 .. :L4 } :L5
  .registers 5
    if-eqz p1, :L3
  :L0
  .line 412
    invoke-virtual { p1 }, Landroid/os/Bundle;->keySet()Ljava/util/Set;
    move-result-object v0
  .line 413
    iget-object v1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-interface { v0 }, Ljava/util/Set;->size()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/io/DataOutputStream;->writeInt(I)V
  .line 414
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 415
    invoke-virtual { p0, v1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeString(Ljava/lang/String;)V
  .line 416
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
  .line 417
    invoke-direct { p0, v1 }, Landroidx/versionedparcelable/VersionedParcelStream;->writeObject(Ljava/lang/Object;)V
    goto :L1
  :L2
    return-void
  :L3
  .line 420
    iget-object p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    const/4 v0, -1
    invoke-virtual { p1, v0 }, Ljava/io/DataOutputStream;->writeInt(I)V
  :L4
    return-void
  :L5
    move-exception p1
  .line 423
    new-instance v0, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v0, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public writeByteArray([B)V
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L3
  .registers 4
    if-eqz p1, :L1
  :L0
  .line 200
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    array-length v1, p1
    invoke-virtual { v0, v1 }, Ljava/io/DataOutputStream;->writeInt(I)V
  .line 201
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1 }, Ljava/io/DataOutputStream;->write([B)V
    return-void
  :L1
  .line 203
    iget-object p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    const/4 v0, -1
    invoke-virtual { p1, v0 }, Ljava/io/DataOutputStream;->writeInt(I)V
  :L2
    return-void
  :L3
    move-exception p1
  .line 206
    new-instance v0, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v0, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public writeByteArray([BII)V
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L3
  .registers 5
    if-eqz p1, :L1
  :L0
  .line 214
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p3 }, Ljava/io/DataOutputStream;->writeInt(I)V
  .line 215
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/io/DataOutputStream;->write([BII)V
    return-void
  :L1
  .line 217
    iget-object p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    const/4 p2, -1
    invoke-virtual { p1, p2 }, Ljava/io/DataOutputStream;->writeInt(I)V
  :L2
    return-void
  :L3
    move-exception p1
  .line 220
    new-instance p2, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { p2, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method protected writeCharSequence(Ljava/lang/CharSequence;)V
  .registers 3
  .line 226
    iget-boolean p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mIgnoreParcelables:Z
    if-eqz p1, :L0
    return-void
  :L0
  .line 227
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "CharSequence cannot be written to an OutputStream"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public writeDouble(D)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 263
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1, p2 }, Ljava/io/DataOutputStream;->writeDouble(D)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 265
    new-instance p2, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { p2, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method public writeFloat(F)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 253
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1 }, Ljava/io/DataOutputStream;->writeFloat(F)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 255
    new-instance v0, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v0, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public writeInt(I)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 234
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1 }, Ljava/io/DataOutputStream;->writeInt(I)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 236
    new-instance v0, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v0, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public writeLong(J)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 243
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1, p2 }, Ljava/io/DataOutputStream;->writeLong(J)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 245
    new-instance p2, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { p2, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method public writeParcelable(Landroid/os/Parcelable;)V
  .registers 3
  .line 303
    iget-boolean p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mIgnoreParcelables:Z
    if-eqz p1, :L0
    return-void
  :L0
  .line 304
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Parcelables cannot be written to an OutputStream"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public writeString(Ljava/lang/String;)V
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L3
  .registers 4
    if-eqz p1, :L1
  :L0
  .line 274
    sget-object v0, Landroidx/versionedparcelable/VersionedParcelStream;->UTF_16:Ljava/nio/charset/Charset;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
  .line 275
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    array-length v1, p1
    invoke-virtual { v0, v1 }, Ljava/io/DataOutputStream;->writeInt(I)V
  .line 276
    iget-object v0, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    invoke-virtual { v0, p1 }, Ljava/io/DataOutputStream;->write([B)V
    return-void
  :L1
  .line 278
    iget-object p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mCurrentOutput:Ljava/io/DataOutputStream;
    const/4 v0, -1
    invoke-virtual { p1, v0 }, Ljava/io/DataOutputStream;->writeInt(I)V
  :L2
    return-void
  :L3
    move-exception p1
  .line 281
    new-instance v0, Landroidx/versionedparcelable/VersionedParcel$ParcelException;
    invoke-direct { v0, p1 }, Landroidx/versionedparcelable/VersionedParcel$ParcelException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public writeStrongBinder(Landroid/os/IBinder;)V
  .registers 3
  .line 296
    iget-boolean p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mIgnoreParcelables:Z
    if-eqz p1, :L0
    return-void
  :L0
  .line 297
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Binders cannot be written to an OutputStream"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public writeStrongInterface(Landroid/os/IInterface;)V
  .registers 3
  .line 310
    iget-boolean p1, p0, Landroidx/versionedparcelable/VersionedParcelStream;->mIgnoreParcelables:Z
    if-eqz p1, :L0
    return-void
  :L0
  .line 311
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Binders cannot be written to an OutputStream"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
