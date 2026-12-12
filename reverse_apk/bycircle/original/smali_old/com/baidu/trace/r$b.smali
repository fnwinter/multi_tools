.class final Lcom/baidu/trace/r$b;
.super Landroid/telephony/TelephonyManager$CellInfoCallback;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/r;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "b"
.end annotation

.field private synthetic a:Lcom/baidu/trace/r;

.method private constructor <init>(Lcom/baidu/trace/r;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/r$b;->a:Lcom/baidu/trace/r;
    invoke-direct { p0 }, Landroid/telephony/TelephonyManager$CellInfoCallback;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/baidu/trace/r;Lcom/baidu/trace/r$b-IA;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/trace/r$b;-><init>(Lcom/baidu/trace/r;)V
    return-void
.end method

.method public final onCellInfo(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/telephony/CellInfo;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 2
    if-nez p1, :L0
    return-void
  :L0
    iget-object p1, p0, Lcom/baidu/trace/r$b;->a:Lcom/baidu/trace/r;
    invoke-static { p1 }, Lcom/baidu/trace/r;->\u002d$$Nest$md(Lcom/baidu/trace/r;)V
  :L1
    return-void
.end method

.method public final onError(ILjava/lang/Throwable;)V
  .registers 3
    if-eqz p2, :L0
    invoke-virtual { p2 }, Ljava/lang/Throwable;->printStackTrace()V
  :L0
    return-void
.end method
