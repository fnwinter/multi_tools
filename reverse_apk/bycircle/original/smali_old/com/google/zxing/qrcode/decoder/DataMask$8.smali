.class final enum Lcom/google/zxing/qrcode/decoder/DataMask$8;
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
  .line 112
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/zxing/qrcode/decoder/DataMask;-><init>(Ljava/lang/String;ILcom/google/zxing/qrcode/decoder/DataMask$1;)V
    return-void
.end method

.method isMasked(II)Z
  .registers 4
    add-int v0, p1, p2
    mul-int/2addr p1, p2
  .line 115
    rem-int/lit8 p1, p1, 3
    add-int/2addr v0, p1
    const/4 p1, 1
    and-int/lit8 p2, v0, 1
    if-nez p2, :L0
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method
