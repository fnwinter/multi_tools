.class public final Lcom/google/zxing/qrcode/decoder/Version$ECB;
.super Ljava/lang/Object;
.source "Version.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/qrcode/decoder/Version;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "ECB"
.end annotation

.field private final count:I

.field private final dataCodewords:I

.method constructor <init>(II)V
  .registers 3
  .line 222
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 223
    iput p1, p0, Lcom/google/zxing/qrcode/decoder/Version$ECB;->count:I
  .line 224
    iput p2, p0, Lcom/google/zxing/qrcode/decoder/Version$ECB;->dataCodewords:I
    return-void
.end method

.method public getCount()I
  .registers 2
  .line 228
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/Version$ECB;->count:I
    return v0
.end method

.method public getDataCodewords()I
  .registers 2
  .line 232
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/Version$ECB;->dataCodewords:I
    return v0
.end method
