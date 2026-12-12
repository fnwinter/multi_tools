.class final Lcom/baidu/bbalbscesium/j/d$a;
.super Ljava/lang/Object;
.implements Ljava/lang/Comparable;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/d;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "a"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/lang/Comparable<",
    "Lcom/baidu/bbalbscesium/j/d$a;",
    ">;"
  }
.end annotation

.field private final static b:[Ljava/lang/String;

.field private final a:I

.method static constructor <clinit>()V
  .registers 3
    const/16 v0, 16
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "read0"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "read1"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "read2"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "read3"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "access0"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "access1"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "access2"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "access3"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "sync0"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "sync1"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "sync2"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "sync3"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "open0"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "open1"
    aput-object v2, v0, v1
    const/16 v1, 14
    const-string v2, "open2"
    aput-object v2, v0, v1
    const/16 v1, 15
    const-string v2, "open3"
    aput-object v2, v0, v1
    sput-object v0, Lcom/baidu/bbalbscesium/j/d$a;->b:[Ljava/lang/String;
    return-void
.end method

.method private constructor <init>(I)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    return-void
.end method

.method public static a(BZ)Lcom/baidu/bbalbscesium/j/d$a;
  .registers 3
    and-int/lit16 v0, p0, 255
    if-eqz p1, :L1
    shr-int/lit8 p0, v0, 4
  :L0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/j/d$a;->a(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object p0
    return-object p0
  :L1
    and-int/lit8 p0, p0, 15
    goto :L0
.end method

.method public static a(I)Lcom/baidu/bbalbscesium/j/d$a;
  .registers 4
    if-ltz p0, :L0
    const/16 v0, 16
    if-ge p0, v0, :L0
    new-instance v0, Lcom/baidu/bbalbscesium/j/d$a;
    invoke-direct { v0, p0 }, Lcom/baidu/bbalbscesium/j/d$a;-><init>(I)V
    return-object v0
  :L0
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "invalid idx "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public a()B
  .registers 2
    iget v0, p0, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    int-to-byte v0, v0
    return v0
.end method

.method public a(Lcom/baidu/bbalbscesium/j/d$a;)I
  .registers 3
    iget v0, p0, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    iget p1, p1, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    sub-int/2addr v0, p1
    return v0
.end method

.method public b()Ljava/lang/String;
  .registers 3
    sget-object v0, Lcom/baidu/bbalbscesium/j/d$a;->b:[Ljava/lang/String;
    iget v1, p0, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    aget-object v0, v0, v1
    return-object v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
  .registers 2
    check-cast p1, Lcom/baidu/bbalbscesium/j/d$a;
    invoke-virtual { p0, p1 }, Lcom/baidu/bbalbscesium/j/d$a;->a(Lcom/baidu/bbalbscesium/j/d$a;)I
    move-result p1
    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-eqz p1, :L4
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    const-class v3, Lcom/baidu/bbalbscesium/j/d$a;
    if-eq v3, v2, :L1
    goto :L4
  :L1
    check-cast p1, Lcom/baidu/bbalbscesium/j/d$a;
    iget v2, p0, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    iget p1, p1, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    if-ne v2, p1, :L2
    goto :L3
  :L2
    move v0, v1
  :L3
    return v0
  :L4
    return v1
.end method

.method public hashCode()I
  .registers 2
    iget v0, p0, Lcom/baidu/bbalbscesium/j/d$a;->a:I
    return v0
.end method
