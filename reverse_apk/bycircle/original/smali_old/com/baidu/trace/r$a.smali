.class public final Lcom/baidu/trace/r$a;
.super Landroid/telephony/PhoneStateListener;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/r;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "a"
.end annotation

.method public constructor <init>(Lcom/baidu/trace/r;)V
  .registers 2
    invoke-direct { p0 }, Landroid/telephony/PhoneStateListener;-><init>()V
    return-void
.end method

.method public final onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
  .registers 4
    invoke-super { p0, p1 }, Landroid/telephony/PhoneStateListener;->onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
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
