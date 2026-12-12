.class public Lcom/socks/library/klog/BaseLog;
.super Ljava/lang/Object;
.source "BaseLog.java"

.field private final static MAX_LENGTH:I = 4000

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static printDefault(ILjava/lang/String;Ljava/lang/String;)V
  .registers 8
  .line 17
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v0
  .line 18
    div-int/lit16 v1, v0, 4000
    if-lez v1, :L2
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v2, v1, :L1
    add-int/lit16 v4, v3, 4000
  .line 22
    invoke-virtual { p2, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
  .line 23
    invoke-static { p0, p1, v3 }, Lcom/socks/library/klog/BaseLog;->printSub(ILjava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v2, v2, 1
    move v3, v4
    goto :L0
  :L1
  .line 26
    invoke-virtual { p2, v3, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
    invoke-static { p0, p1, p2 }, Lcom/socks/library/klog/BaseLog;->printSub(ILjava/lang/String;Ljava/lang/String;)V
    goto :L3
  :L2
  .line 28
    invoke-static { p0, p1, p2 }, Lcom/socks/library/klog/BaseLog;->printSub(ILjava/lang/String;Ljava/lang/String;)V
  :L3
    return-void
.end method

.method private static printSub(ILjava/lang/String;Ljava/lang/String;)V
  .registers 3
    packed-switch p0, :L7
    goto :L6
  :L0
  .line 50
    invoke-static { p1, p2 }, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    goto :L6
  :L1
  .line 47
    invoke-static { p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L6
  :L2
  .line 44
    invoke-static { p1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L6
  :L3
  .line 41
    invoke-static { p1, p2 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    goto :L6
  :L4
  .line 38
    invoke-static { p1, p2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto :L6
  :L5
  .line 35
    invoke-static { p1, p2 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    return-void
  :L7
  .packed-switch 1
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method
