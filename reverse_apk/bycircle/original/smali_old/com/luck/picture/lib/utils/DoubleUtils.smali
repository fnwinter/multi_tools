.class public Lcom/luck/picture/lib/utils/DoubleUtils;
.super Ljava/lang/Object;
.source "DoubleUtils.java"

.field private final static TIME:J = 600L

.field private static lastClickTime:J

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isFastDoubleClick()Z
  .registers 6
  .line 16
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
  .line 17
    sget-wide v2, Lcom/luck/picture/lib/utils/DoubleUtils;->lastClickTime:J
    sub-long v2, v0, v2
    const-wide/16 v4, 600
    cmp-long v2, v2, v4
    if-gez v2, :L0
    const/4 v0, 1
    return v0
  :L0
  .line 20
    sput-wide v0, Lcom/luck/picture/lib/utils/DoubleUtils;->lastClickTime:J
    const/4 v0, 0
    return v0
.end method
