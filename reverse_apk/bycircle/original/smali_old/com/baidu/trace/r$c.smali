.class final Lcom/baidu/trace/r$c;
.super Landroid/telephony/PhoneStateListener;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/r;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "c"
.end annotation

.field private synthetic a:Lcom/baidu/trace/r;

.method private constructor <init>(Lcom/baidu/trace/r;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/r$c;->a:Lcom/baidu/trace/r;
    invoke-direct { p0 }, Landroid/telephony/PhoneStateListener;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/baidu/trace/r;Lcom/baidu/trace/r$c-IA;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/trace/r$c;-><init>(Lcom/baidu/trace/r;)V
    return-void
.end method

.method public final onCellInfoChanged(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/telephony/CellInfo;",
      ">;)V"
    }
  .end annotation
  .registers 2
    if-nez p1, :L0
    return-void
  :L0
    iget-object p1, p0, Lcom/baidu/trace/r$c;->a:Lcom/baidu/trace/r;
    invoke-static { p1 }, Lcom/baidu/trace/r;->\u002d$$Nest$md(Lcom/baidu/trace/r;)V
    return-void
.end method

.method public final onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
  .registers 4
    invoke-virtual { p1 }, Landroid/telephony/SignalStrength;->isGsm()Z
    move-result v0
    if-eqz v0, :L2
    const/16 v0, 99
    invoke-virtual { p1 }, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I
    move-result v1
    if-eq v0, v1, :L1
    invoke-virtual { p1 }, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I
    move-result p1
    shl-int/lit8 p1, p1, 1
    add-int/lit8 p1, p1, -113
  :L0
    sput p1, Lcom/baidu/trace/r;->a:I
    return-void
  :L1
    const/4 p1, 0
    goto :L0
  :L2
    invoke-virtual { p1 }, Landroid/telephony/SignalStrength;->getCdmaDbm()I
    move-result p1
    goto :L0
.end method
