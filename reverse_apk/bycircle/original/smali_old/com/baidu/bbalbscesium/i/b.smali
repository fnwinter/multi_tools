.class public Lcom/baidu/bbalbscesium/i/b;
.super Ljava/lang/Object;
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Serializable;
.source ""

.field private final static d:I = 6

.field private final static e:I = 64

.field private final static f:I = 63

.field private final static g:J = -1L

.field private final static h:[Ljava/io/ObjectStreamField;

.field private final static i:J = 7997698588986878753L

.field final static synthetic j:Z = true

.field private a:[J

.field private transient b:I

.field private transient c:Z

.method static constructor <clinit>()V
  .registers 4
    const/4 v0, 1
    new-array v0, v0, [Ljava/io/ObjectStreamField;
    new-instance v1, Ljava/io/ObjectStreamField;
    const-string v2, "bits"
    const-class v3, [J
    invoke-direct { v1, v2, v3 }, Ljava/io/ObjectStreamField;-><init>(Ljava/lang/String;Ljava/lang/Class;)V
    const/4 v2, 0
    aput-object v1, v0, v2
    sput-object v0, Lcom/baidu/bbalbscesium/i/b;->h:[Ljava/io/ObjectStreamField;
    return-void
.end method

.method public constructor <init>()V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    const/16 v1, 64
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/i/b;->f(I)V
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    return-void
.end method

.method public constructor <init>(I)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    if-ltz p1, :L0
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/i/b;->f(I)V
    const/4 p1, 1
    iput-boolean p1, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    return-void
  :L0
    new-instance v0, Ljava/lang/NegativeArraySizeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "nbits < 0: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/NegativeArraySizeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private constructor <init>([J)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    iput-object p1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length p1, p1
    iput p1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public static a(Ljava/nio/ByteBuffer;)Lcom/baidu/bbalbscesium/i/b;
  .registers 11
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;
    move-result-object p0
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
    invoke-virtual { p0, v0 }, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
  :L0
    if-lez v0, :L1
    add-int/lit8 v1, v0, -1
    invoke-virtual { p0, v1 }, Ljava/nio/ByteBuffer;->get(I)B
    move-result v1
    if-nez v1, :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    add-int/lit8 v1, v0, 7
    const/16 v2, 8
    div-int/2addr v1, v2
    new-array v1, v1, [J
    invoke-virtual { p0, v0 }, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
    const/4 v0, 0
    move v3, v0
  :L2
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v4
    if-lt v4, v2, :L3
    add-int/lit8 v4, v3, 1
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->getLong()J
    move-result-wide v5
    aput-wide v5, v1, v3
    move v3, v4
    goto :L2
  :L3
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v2
  :L4
    if-ge v0, v2, :L5
    aget-wide v4, v1, v3
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->get()B
    move-result v6
    int-to-long v6, v6
    const-wide/16 v8, 255
    and-long/2addr v6, v8
    mul-int/lit8 v8, v0, 8
    shl-long/2addr v6, v8
    or-long/2addr v4, v6
    aput-wide v4, v1, v3
    add-int/lit8 v0, v0, 1
    goto :L4
  :L5
    new-instance p0, Lcom/baidu/bbalbscesium/i/b;
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/i/b;-><init>([J)V
    return-object p0
.end method

.method public static a(Ljava/nio/LongBuffer;)Lcom/baidu/bbalbscesium/i/b;
  .registers 6
    invoke-virtual { p0 }, Ljava/nio/LongBuffer;->slice()Ljava/nio/LongBuffer;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/nio/LongBuffer;->remaining()I
    move-result v0
  :L0
    if-lez v0, :L1
    add-int/lit8 v1, v0, -1
    invoke-virtual { p0, v1 }, Ljava/nio/LongBuffer;->get(I)J
    move-result-wide v1
    const-wide/16 v3, 0
    cmp-long v1, v1, v3
    if-nez v1, :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    new-array v0, v0, [J
    invoke-virtual { p0, v0 }, Ljava/nio/LongBuffer;->get([J)Ljava/nio/LongBuffer;
    new-instance p0, Lcom/baidu/bbalbscesium/i/b;
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/i/b;-><init>([J)V
    return-object p0
.end method

.method public static a([B)Lcom/baidu/bbalbscesium/i/b;
  .registers 1
    invoke-static { p0 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/i/b;->a(Ljava/nio/ByteBuffer;)Lcom/baidu/bbalbscesium/i/b;
    move-result-object p0
    return-object p0
.end method

.method public static a([J)Lcom/baidu/bbalbscesium/i/b;
  .registers 6
    array-length v0, p0
  :L0
    if-lez v0, :L1
    add-int/lit8 v1, v0, -1
    aget-wide v1, p0, v1
    const-wide/16 v3, 0
    cmp-long v1, v1, v3
    if-nez v1, :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    new-instance v1, Lcom/baidu/bbalbscesium/i/b;
    invoke-static { p0, v0 }, Ljava/util/Arrays;->copyOf([JI)[J
    move-result-object p0
    invoke-direct { v1, p0 }, Lcom/baidu/bbalbscesium/i/b;-><init>([J)V
    return-object v1
.end method

.method private static a(II)V
  .registers 5
    if-ltz p0, :L2
    if-ltz p1, :L1
    if-gt p0, p1, :L0
    return-void
  :L0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "fromIndex: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, " > toIndex: "
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "toIndex < 0: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "fromIndex < 0: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private a(Ljava/io/ObjectInputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Ljava/lang/ClassNotFoundException;
    }
  .end annotation
  .registers 8
    invoke-virtual { p1 }, Ljava/io/ObjectInputStream;->readFields()Ljava/io/ObjectInputStream$GetField;
    move-result-object p1
    const-string v0, "bits"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [J
    iput-object p1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length p1, p1
    iput p1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    iget-object p1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length v0, p1
    if-lez v0, :L0
    array-length v0, p1
    const/4 v1, 1
    sub-int/2addr v0, v1
    aget-wide v2, p1, v0
    const-wide/16 v4, 0
    cmp-long p1, v2, v4
    if-nez p1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    iput-boolean v1, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method private a(Ljava/io/ObjectOutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    iget-boolean v0, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->j()V
  :L0
    invoke-virtual { p1 }, Ljava/io/ObjectOutputStream;->putFields()Ljava/io/ObjectOutputStream$PutField;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    const-string v2, "bits"
    invoke-virtual { v0, v2, v1 }, Ljava/io/ObjectOutputStream$PutField;->put(Ljava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { p1 }, Ljava/io/ObjectOutputStream;->writeFields()V
    return-void
.end method

.method private b()V
  .registers 7
    sget-boolean v0, Lcom/baidu/bbalbscesium/i/b;->j:Z
    const-wide/16 v1, 0
    if-nez v0, :L1
    iget v3, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-eqz v3, :L1
    iget-object v4, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    add-int/lit8 v3, v3, -1
    aget-wide v3, v4, v3
    cmp-long v3, v3, v1
    if-eqz v3, :L0
    goto :L1
  :L0
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
  :L1
    if-nez v0, :L3
    iget v3, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ltz v3, :L2
    iget-object v4, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length v4, v4
    if-gt v3, v4, :L2
    goto :L3
  :L2
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
  :L3
    if-nez v0, :L5
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget-object v3, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length v4, v3
    if-eq v0, v4, :L5
    aget-wide v4, v3, v0
    cmp-long v0, v4, v1
    if-nez v0, :L4
    goto :L5
  :L4
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
  :L5
    return-void
.end method

.method private b(I)V
  .registers 4
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length v1, v0
    if-ge v1, p1, :L0
    array-length v0, v0
    mul-int/lit8 v0, v0, 2
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    invoke-static { v0, p1 }, Ljava/util/Arrays;->copyOf([JI)[J
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
  :L0
    return-void
.end method

.method private c(I)V
  .registers 3
    add-int/lit8 p1, p1, 1
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v0, p1, :L0
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/i/b;->b(I)V
    iput p1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
  :L0
    return-void
.end method

.method private f()V
  .registers 7
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L2
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    const-wide/16 v4, 0
    cmp-long v1, v2, v4
    if-eqz v1, :L1
    goto :L2
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    return-void
.end method

.method private f(I)V
  .registers 2
    add-int/lit8 p1, p1, -1
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result p1
    add-int/lit8 p1, p1, 1
    new-array p1, p1, [J
    iput-object p1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    return-void
.end method

.method private j()V
  .registers 4
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length v2, v1
    if-eq v0, v2, :L0
    invoke-static { v1, v0 }, Ljava/util/Arrays;->copyOf([JI)[J
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
  :L0
    return-void
.end method

.method private static l(I)I
  .registers 1
    shr-int/lit8 p0, p0, 6
    return p0
.end method

.method public a()I
  .registers 6
    const/4 v0, 0
    move v1, v0
  :L0
    iget v2, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v0, v2, :L1
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v0
    invoke-static { v3, v4 }, Ljava/lang/Long;->bitCount(J)I
    move-result v2
    add-int/2addr v1, v2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return v1
.end method

.method public a(I)V
  .registers 8
    if-ltz p1, :L1
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-lt v0, v1, :L0
    return-void
  :L0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    const-wide/16 v4, 1
    shl-long/2addr v4, p1
    not-long v4, v4
    and-long/2addr v2, v4
    aput-wide v2, v1, v0
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
  :L1
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "bitIndex < 0: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public a(IIZ)V
  .registers 4
    if-eqz p3, :L0
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/bbalbscesium/i/b;->e(II)V
    goto :L1
  :L0
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/bbalbscesium/i/b;->b(II)V
  :L1
    return-void
.end method

.method public a(IZ)V
  .registers 3
    if-eqz p2, :L0
    invoke-virtual { p0, p1 }, Lcom/baidu/bbalbscesium/i/b;->k(I)V
    goto :L1
  :L0
    invoke-virtual { p0, p1 }, Lcom/baidu/bbalbscesium/i/b;->a(I)V
  :L1
    return-void
.end method

.method public a(Lcom/baidu/bbalbscesium/i/b;)V
  .registers 9
    if-ne p0, p1, :L0
    return-void
  :L0
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-le v0, v1, :L1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    const-wide/16 v2, 0
    aput-wide v2, v1, v0
    goto :L0
  :L1
    const/4 v0, 0
  :L2
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v0, v1, :L3
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    iget-object v4, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v5, v4, v0
    and-long/2addr v2, v5
    aput-wide v2, v1, v0
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public b(II)V
  .registers 11
    invoke-static { p1, p2 }, Lcom/baidu/bbalbscesium/i/b;->a(II)V
    if-ne p1, p2, :L0
    return-void
  :L0
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-lt v0, v1, :L1
    return-void
  :L1
    add-int/lit8 v1, p2, -1
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v1
    iget v2, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-lt v1, v2, :L2
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/i/b;->e()I
    move-result p2
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    add-int/lit8 v1, v1, -1
  :L2
    const-wide/16 v2, -1
    shl-long v4, v2, p1
    neg-int p1, p2
    ushr-long p1, v2, p1
    if-ne v0, v1, :L3
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    and-long/2addr p1, v4
    not-long p1, p1
    and-long/2addr p1, v2
    aput-wide p1, v1, v0
    goto :L6
  :L3
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v6, v2, v0
    not-long v3, v4
    and-long/2addr v3, v6
    aput-wide v3, v2, v0
  :L4
    add-int/lit8 v0, v0, 1
    if-ge v0, v1, :L5
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    const-wide/16 v3, 0
    aput-wide v3, v2, v0
    goto :L4
  :L5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v0, v1
    not-long p1, p1
    and-long/2addr p1, v2
    aput-wide p1, v0, v1
  :L6
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public b(Lcom/baidu/bbalbscesium/i/b;)V
  .registers 9
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    iget-object v4, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v5, v4, v0
    not-long v4, v5
    and-long/2addr v2, v4
    aput-wide v2, v1, v0
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public c()V
  .registers 5
  :L0
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-lez v0, :L1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    const-wide/16 v2, 0
    aput-wide v2, v1, v0
    goto :L0
  :L1
    return-void
.end method

.method public c(II)V
  .registers 11
    invoke-static { p1, p2 }, Lcom/baidu/bbalbscesium/i/b;->a(II)V
    if-ne p1, p2, :L0
    return-void
  :L0
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    add-int/lit8 v1, p2, -1
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/i/b;->c(I)V
    const-wide/16 v2, -1
    shl-long v4, v2, p1
    neg-int p1, p2
    ushr-long p1, v2, p1
    if-ne v0, v1, :L1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    and-long/2addr p1, v4
    xor-long/2addr p1, v2
    aput-wide p1, v1, v0
    goto :L4
  :L1
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v6, v2, v0
    xor-long v3, v6, v4
    aput-wide v3, v2, v0
  :L2
    add-int/lit8 v0, v0, 1
    if-ge v0, v1, :L3
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v0
    not-long v3, v3
    aput-wide v3, v2, v0
    goto :L2
  :L3
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v0, v1
    xor-long/2addr p1, v2
    aput-wide p1, v0, v1
  :L4
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public c(Lcom/baidu/bbalbscesium/i/b;)Z
  .registers 9
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
  :L0
    if-ltz v0, :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v0
    iget-object v2, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v5, v2, v0
    and-long v2, v3, v5
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-eqz v2, :L1
    return v1
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
    const/4 p1, 0
    return p1
.end method

.method public clone()Ljava/lang/Object;
  .catch Ljava/lang/CloneNotSupportedException; { :L0 .. :L1 } :L2
  .registers 3
    iget-boolean v0, p0, Lcom/baidu/bbalbscesium/i/b;->c:Z
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->j()V
  :L0
    invoke-super { p0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/bbalbscesium/i/b;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    invoke-virtual { v1 }, [J->clone()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [J
    iput-object v1, v0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    invoke-direct { v0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
  :L1
    return-object v0
  :L2
    new-instance v0, Ljava/lang/InternalError;
    invoke-direct { v0 }, Ljava/lang/InternalError;-><init>()V
    throw v0
.end method

.method public d(II)Lcom/baidu/bbalbscesium/i/b;
  .registers 20
    move-object/from16 v0, p0
    move/from16 v1, p1
    move/from16 v2, p2
    invoke-static/range { p1 .. p2 }, Lcom/baidu/bbalbscesium/i/b;->a(II)V
    invoke-direct/range { p0 .. p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/bbalbscesium/i/b;->e()I
    move-result v3
    const/4 v4, 0
    if-le v3, v1, :L9
    if-ne v1, v2, :L0
    goto :L9
  :L0
    if-le v2, v3, :L1
    move v2, v3
  :L1
    new-instance v3, Lcom/baidu/bbalbscesium/i/b;
    sub-int v5, v2, v1
    invoke-direct { v3, v5 }, Lcom/baidu/bbalbscesium/i/b;-><init>(I)V
    const/4 v6, 1
    sub-int/2addr v5, v6
    invoke-static { v5 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v5
    add-int/lit8 v7, v5, 1
    invoke-static/range { p1 .. p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v8
    and-int/lit8 v9, v1, 63
    if-nez v9, :L2
    move v10, v6
    goto :L3
  :L2
    move v10, v4
  :L3
    if-ge v4, v5, :L6
    iget-object v11, v3, Lcom/baidu/bbalbscesium/i/b;->a:[J
    iget-object v12, v0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    if-eqz v10, :L4
    aget-wide v13, v12, v8
    goto :L5
  :L4
    aget-wide v13, v12, v8
    ushr-long/2addr v13, v1
    add-int/lit8 v15, v8, 1
    aget-wide v15, v12, v15
    neg-int v12, v1
    shl-long/2addr v15, v12
    or-long/2addr v13, v15
  :L5
    aput-wide v13, v11, v4
    add-int/lit8 v4, v4, 1
    add-int/lit8 v8, v8, 1
    goto :L3
  :L6
    neg-int v4, v2
    const-wide/16 v10, -1
    ushr-long/2addr v10, v4
    iget-object v4, v3, Lcom/baidu/bbalbscesium/i/b;->a:[J
    sub-int/2addr v2, v6
    and-int/lit8 v2, v2, 63
    if-ge v2, v9, :L7
    iget-object v2, v0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v12, v2, v8
    ushr-long/2addr v12, v1
    add-int/2addr v8, v6
    aget-wide v8, v2, v8
    and-long/2addr v8, v10
    neg-int v1, v1
    shl-long v1, v8, v1
    or-long/2addr v1, v12
    goto :L8
  :L7
    iget-object v2, v0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v8, v2, v8
    and-long/2addr v8, v10
    ushr-long v1, v8, v1
  :L8
    aput-wide v1, v4, v5
    iput v7, v3, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-direct { v3 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { v3 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-object v3
  :L9
    new-instance v1, Lcom/baidu/bbalbscesium/i/b;
    invoke-direct { v1, v4 }, Lcom/baidu/bbalbscesium/i/b;-><init>(I)V
    return-object v1
.end method

.method public d(I)V
  .registers 8
    if-ltz p1, :L0
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/i/b;->c(I)V
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    const-wide/16 v4, 1
    shl-long/2addr v4, p1
    xor-long/2addr v2, v4
    aput-wide v2, v1, v0
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
  :L0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "bitIndex < 0: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public d(Lcom/baidu/bbalbscesium/i/b;)V
  .registers 10
    if-ne p0, p1, :L0
    return-void
  :L0
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v2, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v1, v2, :L1
    invoke-direct { p0, v2 }, Lcom/baidu/bbalbscesium/i/b;->b(I)V
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    iput v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
  :L1
    const/4 v1, 0
  :L2
    if-ge v1, v0, :L3
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v1
    iget-object v5, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v6, v5, v1
    or-long/2addr v3, v6
    aput-wide v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v0, v1, :L4
    iget-object p1, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    iget v2, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    sub-int/2addr v2, v0
    invoke-static { p1, v0, v1, v0, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L4
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public d()Z
  .registers 2
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public e()I
  .registers 6
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    add-int/lit8 v0, v0, -1
    mul-int/lit8 v1, v0, 64
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v0
    invoke-static { v3, v4 }, Ljava/lang/Long;->numberOfLeadingZeros(J)I
    move-result v0
    rsub-int/lit8 v0, v0, 64
    add-int/2addr v1, v0
    return v1
.end method

.method public e(II)V
  .registers 12
    invoke-static { p1, p2 }, Lcom/baidu/bbalbscesium/i/b;->a(II)V
    if-ne p1, p2, :L0
    return-void
  :L0
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    add-int/lit8 v1, p2, -1
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/i/b;->c(I)V
    const-wide/16 v2, -1
    shl-long v4, v2, p1
    neg-int p1, p2
    ushr-long p1, v2, p1
    if-ne v0, v1, :L1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    and-long/2addr p1, v4
    or-long/2addr p1, v2
    aput-wide p1, v1, v0
    goto :L4
  :L1
    iget-object v6, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v7, v6, v0
    or-long/2addr v4, v7
    aput-wide v4, v6, v0
  :L2
    add-int/lit8 v0, v0, 1
    if-ge v0, v1, :L3
    iget-object v4, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aput-wide v2, v4, v0
    goto :L2
  :L3
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v0, v1
    or-long/2addr p1, v2
    aput-wide p1, v0, v1
  :L4
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public e(Lcom/baidu/bbalbscesium/i/b;)V
  .registers 10
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v2, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v1, v2, :L0
    invoke-direct { p0, v2 }, Lcom/baidu/bbalbscesium/i/b;->b(I)V
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    iput v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
  :L0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v1
    iget-object v5, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v6, v5, v1
    xor-long/2addr v3, v6
    aput-wide v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    iget v1, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v0, v1, :L3
    iget-object p1, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    sub-int/2addr v1, v0
    invoke-static { p1, v0, v2, v0, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L3
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->f()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
.end method

.method public e(I)Z
  .registers 6
    if-ltz p1, :L2
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v0, v1, :L0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v0, v1, v0
    const-wide/16 v2, 1
    shl-long/2addr v2, p1
    and-long/2addr v0, v2
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
  :L2
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "bitIndex < 0: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 10
    instance-of v0, p1, Lcom/baidu/bbalbscesium/i/b;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    const/4 v0, 1
    if-ne p0, p1, :L1
    return v0
  :L1
    check-cast p1, Lcom/baidu/bbalbscesium/i/b;
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    invoke-direct { p1 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    iget v2, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    iget v3, p1, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-eq v2, v3, :L2
    return v1
  :L2
    move v2, v1
  :L3
    iget v3, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ge v2, v3, :L5
    iget-object v3, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v4, v3, v2
    iget-object v3, p1, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v6, v3, v2
    cmp-long v3, v4, v6
    if-eqz v3, :L4
    return v1
  :L4
    add-int/lit8 v2, v2, 1
    goto :L3
  :L5
    return v0
.end method

.method public g()I
  .registers 2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    array-length v0, v0
    mul-int/lit8 v0, v0, 64
    return v0
.end method

.method public g(I)I
  .registers 7
    if-ltz p1, :L4
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-lt v0, v1, :L0
    return p1
  :L0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    not-long v1, v2
    const-wide/16 v3, -1
    shl-long/2addr v3, p1
    and-long/2addr v1, v3
  :L1
    const-wide/16 v3, 0
    cmp-long p1, v1, v3
    if-eqz p1, :L2
    mul-int/lit8 v0, v0, 64
    invoke-static { v1, v2 }, Ljava/lang/Long;->numberOfTrailingZeros(J)I
    move-result p1
    add-int/2addr v0, p1
    return v0
  :L2
    add-int/lit8 v0, v0, 1
    iget p1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ne v0, p1, :L3
    mul-int/lit8 p1, p1, 64
    return p1
  :L3
    iget-object p1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v1, p1, v0
    not-long v1, v1
    goto :L1
  :L4
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "fromIndex < 0: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public h(I)I
  .registers 9
    if-ltz p1, :L4
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    const/4 v2, -1
    if-lt v0, v1, :L0
    return v2
  :L0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v1, v0
    const-wide/16 v5, -1
    shl-long/2addr v5, p1
    and-long/2addr v3, v5
  :L1
    const-wide/16 v5, 0
    cmp-long p1, v3, v5
    if-eqz p1, :L2
    mul-int/lit8 v0, v0, 64
    invoke-static { v3, v4 }, Ljava/lang/Long;->numberOfTrailingZeros(J)I
    move-result p1
    add-int/2addr v0, p1
    return v0
  :L2
    add-int/lit8 v0, v0, 1
    iget p1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-ne v0, p1, :L3
    return v2
  :L3
    iget-object p1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, p1, v0
    goto :L1
  :L4
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "fromIndex < 0: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public h()[B
  .registers 12
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    const/4 v1, 0
    if-nez v0, :L0
    new-array v0, v1, [B
    return-object v0
  :L0
    add-int/lit8 v0, v0, -1
    mul-int/lit8 v2, v0, 8
    iget-object v3, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v4, v3, v0
  :L1
    const-wide/16 v6, 0
    cmp-long v3, v4, v6
    const/16 v8, 8
    if-eqz v3, :L2
    add-int/lit8 v2, v2, 1
    ushr-long/2addr v4, v8
    goto :L1
  :L2
    new-array v2, v2, [B
    invoke-static { v2 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object v3
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
    invoke-virtual { v3, v4 }, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    move-result-object v3
  :L3
    if-ge v1, v0, :L4
    iget-object v4, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v9, v4, v1
    invoke-virtual { v3, v9, v10 }, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;
    add-int/lit8 v1, v1, 1
    goto :L3
  :L4
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v0, v1, v0
  :L5
    cmp-long v4, v0, v6
    if-eqz v4, :L6
    const-wide/16 v4, 255
    and-long/2addr v4, v0
    long-to-int v4, v4
    int-to-byte v4, v4
    invoke-virtual { v3, v4 }, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    ushr-long/2addr v0, v8
    goto :L5
  :L6
    return-object v2
.end method

.method public hashCode()I
  .registers 10
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    const-wide/16 v1, 1234
  :L0
    add-int/lit8 v3, v0, -1
    if-ltz v3, :L1
    iget-object v4, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v5, v4, v3
    int-to-long v7, v0
    mul-long/2addr v5, v7
    xor-long/2addr v1, v5
    move v0, v3
    goto :L0
  :L1
    const/16 v0, 32
    shr-long v3, v1, v0
    xor-long v0, v3, v1
    long-to-int v0, v0
    return v0
.end method

.method public i(I)I
  .registers 8
    const/4 v0, -1
    if-gez p1, :L1
    if-ne p1, v0, :L0
    return v0
  :L0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "fromIndex < -1: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v1
    iget v2, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-lt v1, v2, :L2
    return p1
  :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v1
    not-long v2, v3
    add-int/lit8 p1, p1, 1
    neg-int p1, p1
    const-wide/16 v4, -1
    ushr-long/2addr v4, p1
    and-long/2addr v2, v4
  :L3
    const-wide/16 v4, 0
    cmp-long p1, v2, v4
    if-eqz p1, :L4
    add-int/lit8 v1, v1, 1
    mul-int/lit8 v1, v1, 64
    add-int/lit8 v1, v1, -1
    invoke-static { v2, v3 }, Ljava/lang/Long;->numberOfLeadingZeros(J)I
    move-result p1
    sub-int/2addr v1, p1
    return v1
  :L4
    add-int/lit8 p1, v1, -1
    if-nez v1, :L5
    return v0
  :L5
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, p1
    not-long v2, v2
    move v1, p1
    goto :L3
.end method

.method public i()[J
  .registers 3
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    iget v1, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    invoke-static { v0, v1 }, Ljava/util/Arrays;->copyOf([JI)[J
    move-result-object v0
    return-object v0
.end method

.method public j(I)I
  .registers 9
    const/4 v0, -1
    if-gez p1, :L1
    if-ne p1, v0, :L0
    return v0
  :L0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "fromIndex < -1: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v1
    iget v2, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    if-lt v1, v2, :L2
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/i/b;->e()I
    move-result p1
    add-int/lit8 p1, p1, -1
    return p1
  :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v3, v2, v1
    add-int/lit8 p1, p1, 1
    neg-int p1, p1
    const-wide/16 v5, -1
    ushr-long/2addr v5, p1
    and-long v2, v3, v5
  :L3
    const-wide/16 v4, 0
    cmp-long p1, v2, v4
    if-eqz p1, :L4
    add-int/lit8 v1, v1, 1
    mul-int/lit8 v1, v1, 64
    add-int/lit8 v1, v1, -1
    invoke-static { v2, v3 }, Ljava/lang/Long;->numberOfLeadingZeros(J)I
    move-result p1
    sub-int/2addr v1, p1
    return v1
  :L4
    add-int/lit8 p1, v1, -1
    if-nez v1, :L5
    return v0
  :L5
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, p1
    move v1, p1
    goto :L3
.end method

.method public k(I)V
  .registers 8
    if-ltz p1, :L0
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/i/b;->l(I)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/i/b;->c(I)V
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/b;->a:[J
    aget-wide v2, v1, v0
    const-wide/16 v4, 1
    shl-long/2addr v4, p1
    or-long/2addr v2, v4
    aput-wide v2, v1, v0
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    return-void
  :L0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "bitIndex < 0: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public toString()Ljava/lang/String;
  .registers 5
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/b;->b()V
    iget v0, p0, Lcom/baidu/bbalbscesium/i/b;->b:I
    const/16 v1, 128
    if-le v0, v1, :L0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/i/b;->a()I
    move-result v0
    goto :L1
  :L0
    mul-int/lit8 v0, v0, 64
  :L1
    new-instance v1, Ljava/lang/StringBuilder;
    mul-int/lit8 v0, v0, 6
    add-int/lit8 v0, v0, 2
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/16 v0, 123
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/baidu/bbalbscesium/i/b;->h(I)I
    move-result v0
    const/4 v2, -1
    if-eq v0, v2, :L5
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    add-int/lit8 v0, v0, 1
  :L2
    invoke-virtual { p0, v0 }, Lcom/baidu/bbalbscesium/i/b;->h(I)I
    move-result v0
    if-ltz v0, :L5
    invoke-virtual { p0, v0 }, Lcom/baidu/bbalbscesium/i/b;->g(I)I
    move-result v2
  :L3
    const-string v3, ", "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v0, 1
    if-lt v3, v2, :L4
    add-int/lit8 v0, v0, 2
    goto :L2
  :L4
    move v0, v3
    goto :L3
  :L5
    const/16 v0, 125
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
