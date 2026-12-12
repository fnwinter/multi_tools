.class Lcom/baidu/bbalbscesium/j/d$c;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/d;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "c"
.end annotation

.field private a:I

.field private b:[Lcom/baidu/bbalbscesium/j/d$a;

.field private c:I

.field final synthetic d:Lcom/baidu/bbalbscesium/j/d;

.method public constructor <init>(Lcom/baidu/bbalbscesium/j/d;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/d$c;->d:Lcom/baidu/bbalbscesium/j/d;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 p1, 33
    iput p1, p0, Lcom/baidu/bbalbscesium/j/d$c;->a:I
    new-array p1, p1, [Lcom/baidu/bbalbscesium/j/d$a;
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/d$c;->b:[Lcom/baidu/bbalbscesium/j/d$a;
    return-void
.end method

.method public constructor <init>(Lcom/baidu/bbalbscesium/j/d;[B)V
  .registers 7
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/d$c;->d:Lcom/baidu/bbalbscesium/j/d;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 p1, 33
    iput p1, p0, Lcom/baidu/bbalbscesium/j/d$c;->a:I
    new-array p1, p1, [Lcom/baidu/bbalbscesium/j/d$a;
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/d$c;->b:[Lcom/baidu/bbalbscesium/j/d$a;
    if-eqz p2, :L1
    array-length p1, p2
    if-lez p1, :L1
    const/4 p1, 0
    move v0, p1
  :L0
    array-length v1, p2
    if-ge v0, v1, :L1
    aget-byte v1, p2, v0
    invoke-static { v1, p1 }, Lcom/baidu/bbalbscesium/j/d$a;->a(BZ)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v1
    aget-byte v2, p2, v0
    const/4 v3, 1
    invoke-static { v2, v3 }, Lcom/baidu/bbalbscesium/j/d$a;->a(BZ)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v2
    invoke-virtual { p0, v1 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    invoke-virtual { p0, v2 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method private a(I)V
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$c;->b:[Lcom/baidu/bbalbscesium/j/d$a;
    array-length v1, v0
    sub-int v1, p1, v1
    if-lez v1, :L2
    array-length v1, v0
    shr-int/lit8 v2, v1, 1
    add-int/2addr v1, v2
    sub-int v2, v1, p1
    if-gez v2, :L0
    goto :L1
  :L0
    move p1, v1
  :L1
    invoke-static { v0, p1 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/baidu/bbalbscesium/j/d$a;
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/d$c;->b:[Lcom/baidu/bbalbscesium/j/d$a;
  :L2
    return-void
.end method

.method public a()I
  .registers 2
    iget v0, p0, Lcom/baidu/bbalbscesium/j/d$c;->c:I
    return v0
.end method

.method public a(Lcom/baidu/bbalbscesium/j/d$a;)V
  .registers 5
    iget v0, p0, Lcom/baidu/bbalbscesium/j/d$c;->c:I
    add-int/lit8 v0, v0, 1
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/j/d$c;->a(I)V
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$c;->b:[Lcom/baidu/bbalbscesium/j/d$a;
    iget v1, p0, Lcom/baidu/bbalbscesium/j/d$c;->c:I
    add-int/lit8 v2, v1, 1
    iput v2, p0, Lcom/baidu/bbalbscesium/j/d$c;->c:I
    aput-object p1, v0, v1
    return-void
.end method

.method public b(I)Lcom/baidu/bbalbscesium/j/d$a;
  .registers 5
    iget v0, p0, Lcom/baidu/bbalbscesium/j/d$c;->c:I
    if-ge p1, v0, :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$c;->b:[Lcom/baidu/bbalbscesium/j/d$a;
    aget-object p1, v0, p1
    return-object p1
  :L0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "idx "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " size "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget v1, p0, Lcom/baidu/bbalbscesium/j/d$c;->c:I
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public b()[B
  .registers 5
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/4 v1, 0
  :L0
    iget v2, p0, Lcom/baidu/bbalbscesium/j/d$c;->c:I
    div-int/lit8 v3, v2, 2
    if-ge v1, v3, :L1
    mul-int/lit8 v2, v1, 2
    invoke-virtual { p0, v2 }, Lcom/baidu/bbalbscesium/j/d$c;->b(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/baidu/bbalbscesium/j/d$a;->a()B
    move-result v3
    and-int/lit16 v3, v3, 255
    add-int/lit8 v2, v2, 1
    invoke-virtual { p0, v2 }, Lcom/baidu/bbalbscesium/j/d$c;->b(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/baidu/bbalbscesium/j/d$a;->a()B
    move-result v2
    and-int/lit16 v2, v2, 255
    shl-int/lit8 v2, v2, 4
    or-int/2addr v2, v3
    int-to-byte v2, v2
    invoke-virtual { v0, v2 }, Ljava/io/ByteArrayOutputStream;->write(I)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    rem-int/lit8 v1, v2, 2
    if-eqz v1, :L2
    add-int/lit8 v2, v2, -1
    invoke-virtual { p0, v2 }, Lcom/baidu/bbalbscesium/j/d$c;->b(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/j/d$a;->a()B
    move-result v1
    and-int/lit16 v1, v1, 255
    int-to-byte v1, v1
    invoke-virtual { v0, v1 }, Ljava/io/ByteArrayOutputStream;->write(I)V
  :L2
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v0
    return-object v0
.end method
