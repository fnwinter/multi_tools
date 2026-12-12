.class public final Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;
.super Ljava/lang/Object;
.source "QRCodeDecoderMetaData.java"

.field private final mirrored:Z

.method constructor <init>(Z)V
  .registers 2
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    iput-boolean p1, p0, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;->mirrored:Z
    return-void
.end method

.method public applyMirroredCorrection([Lcom/google/zxing/ResultPoint;)V
  .registers 6
  .line 48
    iget-boolean v0, p0, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;->mirrored:Z
    if-eqz v0, :L1
    if-eqz p1, :L1
    array-length v0, p1
    const/4 v1, 3
    if-ge v0, v1, :L0
    goto :L1
  :L0
    const/4 v0, 0
  .line 51
    aget-object v1, p1, v0
    const/4 v2, 2
  .line 52
    aget-object v3, p1, v2
    aput-object v3, p1, v0
  .line 53
    aput-object v1, p1, v2
  :L1
    return-void
.end method

.method public isMirrored()Z
  .registers 2
  .line 39
    iget-boolean v0, p0, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;->mirrored:Z
    return v0
.end method
