.class public Lcom/baidubce/util/StringUtils;
.super Ljava/lang/Object;
.source "StringUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isEmpty(Ljava/lang/String;)Z
  .registers 1
    if-eqz p0, :L1
  .line 24
    invoke-virtual { p0 }, Ljava/lang/String;->isEmpty()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method
