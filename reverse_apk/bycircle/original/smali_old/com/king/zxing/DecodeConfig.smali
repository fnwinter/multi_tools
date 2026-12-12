.class public Lcom/king/zxing/DecodeConfig;
.super Ljava/lang/Object;
.source "DecodeConfig.java"

.field public final static DEFAULT_AREA_RECT_RATIO:F = 0.8F

.field private analyzeAreaRect:Landroid/graphics/Rect;

.field private areaRectHorizontalOffset:I

.field private areaRectRatio:F

.field private areaRectVerticalOffset:I

.field private hints:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field private isFullAreaScan:Z

.field private isMultiDecode:Z

.field private isSupportLuminanceInvert:Z

.field private isSupportLuminanceInvertMultiDecode:Z

.field private isSupportVerticalCode:Z

.field private isSupportVerticalCodeMultiDecode:Z

.method public constructor <init>()V
  .registers 2
  .line 99
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 50
    sget-object v0, Lcom/king/zxing/DecodeFormatManager;->DEFAULT_HINTS:Ljava/util/Map;
    iput-object v0, p0, Lcom/king/zxing/DecodeConfig;->hints:Ljava/util/Map;
    const/4 v0, 1
  .line 57
    iput-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isMultiDecode:Z
    const/4 v0, 0
  .line 84
    iput-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isFullAreaScan:Z
    const v0, 1061997773
  .line 89
    iput v0, p0, Lcom/king/zxing/DecodeConfig;->areaRectRatio:F
    return-void
.end method

.method public getAnalyzeAreaRect()Landroid/graphics/Rect;
  .registers 2
  .line 243
    iget-object v0, p0, Lcom/king/zxing/DecodeConfig;->analyzeAreaRect:Landroid/graphics/Rect;
    return-object v0
.end method

.method public getAreaRectHorizontalOffset()I
  .registers 2
  .line 348
    iget v0, p0, Lcom/king/zxing/DecodeConfig;->areaRectHorizontalOffset:I
    return v0
.end method

.method public getAreaRectRatio()F
  .registers 2
  .line 300
    iget v0, p0, Lcom/king/zxing/DecodeConfig;->areaRectRatio:F
    return v0
.end method

.method public getAreaRectVerticalOffset()I
  .registers 2
  .line 328
    iget v0, p0, Lcom/king/zxing/DecodeConfig;->areaRectVerticalOffset:I
    return v0
.end method

.method public getHints()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 110
    iget-object v0, p0, Lcom/king/zxing/DecodeConfig;->hints:Ljava/util/Map;
    return-object v0
.end method

.method public isFullAreaScan()Z
  .registers 2
  .line 271
    iget-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isFullAreaScan:Z
    return v0
.end method

.method public isMultiDecode()Z
  .registers 2
  .line 181
    iget-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isMultiDecode:Z
    return v0
.end method

.method public isSupportLuminanceInvert()Z
  .registers 2
  .line 141
    iget-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvert:Z
    return v0
.end method

.method public isSupportLuminanceInvertMultiDecode()Z
  .registers 2
  .line 202
    iget-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvertMultiDecode:Z
    return v0
.end method

.method public isSupportVerticalCode()Z
  .registers 2
  .line 161
    iget-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCode:Z
    return v0
.end method

.method public isSupportVerticalCodeMultiDecode()Z
  .registers 2
  .line 223
    iget-boolean v0, p0, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCodeMultiDecode:Z
    return v0
.end method

.method public setAnalyzeAreaRect(Landroid/graphics/Rect;)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 261
    iput-object p1, p0, Lcom/king/zxing/DecodeConfig;->analyzeAreaRect:Landroid/graphics/Rect;
    return-object p0
.end method

.method public setAreaRectHorizontalOffset(I)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 358
    iput p1, p0, Lcom/king/zxing/DecodeConfig;->areaRectHorizontalOffset:I
    return-object p0
.end method

.method public setAreaRectRatio(F)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 318
    iput p1, p0, Lcom/king/zxing/DecodeConfig;->areaRectRatio:F
    return-object p0
.end method

.method public setAreaRectVerticalOffset(I)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 338
    iput p1, p0, Lcom/king/zxing/DecodeConfig;->areaRectVerticalOffset:I
    return-object p0
.end method

.method public setFullAreaScan(Z)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 290
    iput-boolean p1, p0, Lcom/king/zxing/DecodeConfig;->isFullAreaScan:Z
    return-object p0
.end method

.method public setHints(Ljava/util/Map;)Lcom/king/zxing/DecodeConfig;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)",
      "Lcom/king/zxing/DecodeConfig;"
    }
  .end annotation
  .registers 2
  .line 131
    iput-object p1, p0, Lcom/king/zxing/DecodeConfig;->hints:Ljava/util/Map;
    return-object p0
.end method

.method public setMultiDecode(Z)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 192
    iput-boolean p1, p0, Lcom/king/zxing/DecodeConfig;->isMultiDecode:Z
    return-object p0
.end method

.method public setSupportLuminanceInvert(Z)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 151
    iput-boolean p1, p0, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvert:Z
    return-object p0
.end method

.method public setSupportLuminanceInvertMultiDecode(Z)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 213
    iput-boolean p1, p0, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvertMultiDecode:Z
    return-object p0
.end method

.method public setSupportVerticalCode(Z)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 171
    iput-boolean p1, p0, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCode:Z
    return-object p0
.end method

.method public setSupportVerticalCodeMultiDecode(Z)Lcom/king/zxing/DecodeConfig;
  .registers 2
  .line 233
    iput-boolean p1, p0, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCodeMultiDecode:Z
    return-object p0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 365
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "DecodeConfig{hints="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/king/zxing/DecodeConfig;->hints:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isMultiDecode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/king/zxing/DecodeConfig;->isMultiDecode:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isSupportLuminanceInvert="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvert:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isSupportLuminanceInvertMultiDecode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvertMultiDecode:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isSupportVerticalCode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCode:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isSupportVerticalCodeMultiDecode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCodeMultiDecode:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", analyzeAreaRect="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/king/zxing/DecodeConfig;->analyzeAreaRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isFullAreaScan="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/king/zxing/DecodeConfig;->isFullAreaScan:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", areaRectRatio="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/king/zxing/DecodeConfig;->areaRectRatio:F
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", areaRectVerticalOffset="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/king/zxing/DecodeConfig;->areaRectVerticalOffset:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", areaRectHorizontalOffset="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/king/zxing/DecodeConfig;->areaRectHorizontalOffset:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
