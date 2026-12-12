.class final enum Lcom/google/zxing/qrcode/decoder/DataMask$1;
.super Lcom/google/zxing/qrcode/decoder/DataMask;
.source "DataMask.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/qrcode/decoder/DataMask;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16392
  name = null
.end annotation

.method constructor <init>(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 39
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/zxing/qrcode/decoder/DataMask;-><init>(Ljava/lang/String;ILcom/google/zxing/qrcode/decoder/DataMask$1;)V
    return-void
.end method

.method isMasked(II)Z
  .registers 3
    add-int/2addr p1, p2
    const/4 p2, 1
    and-int/2addr p1, p2
    if-nez p1, :L0
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    return p2
.end method
