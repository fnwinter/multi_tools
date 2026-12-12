.class public Lcom/google/android/material/shape/StateListSizeChange$SizeChangeAmount;
.super Ljava/lang/Object;
.source "StateListSizeChange.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/shape/StateListSizeChange;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SizeChangeAmount"
.end annotation

.field amount:F

.field type:Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;

.method constructor <init>(Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;F)V
  .registers 3
  .line 244
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 245
    iput-object p1, p0, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeAmount;->type:Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;
  .line 246
    iput p2, p0, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeAmount;->amount:F
    return-void
.end method

.method public getChange(I)I
  .registers 4
  .line 250
    iget-object v0, p0, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeAmount;->type:Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;
    sget-object v1, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;->PERCENT:Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;
    if-ne v0, v1, :L0
  .line 251
    iget v0, p0, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeAmount;->amount:F
    int-to-float p1, p1
    mul-float/2addr v0, p1
    float-to-int p1, v0
    return p1
  :L0
  .line 253
    iget-object p1, p0, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeAmount;->type:Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;
    sget-object v0, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;->PIXELS:Lcom/google/android/material/shape/StateListSizeChange$SizeChangeType;
    if-ne p1, v0, :L1
  .line 254
    iget p1, p0, Lcom/google/android/material/shape/StateListSizeChange$SizeChangeAmount;->amount:F
    float-to-int p1, p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method
