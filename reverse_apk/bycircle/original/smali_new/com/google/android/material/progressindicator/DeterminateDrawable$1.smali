.class Lcom/google/android/material/progressindicator/DeterminateDrawable$1;
.super Landroidx/dynamicanimation/animation/FloatPropertyCompat;
.source "DeterminateDrawable.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/progressindicator/DeterminateDrawable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/dynamicanimation/animation/FloatPropertyCompat<",
    "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
    "*>;>;"
  }
.end annotation

.method constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 409
    invoke-direct { p0, p1 }, Landroidx/dynamicanimation/animation/FloatPropertyCompat;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public getValue(Lcom/google/android/material/progressindicator/DeterminateDrawable;)F
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "*>;)F"
    }
  .end annotation
  .registers 3
  .line 412
    invoke-static { p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->access$000(Lcom/google/android/material/progressindicator/DeterminateDrawable;)F
    move-result p1
    const v0, 1176256512
    mul-float/2addr p1, v0
    return p1
.end method

.method public bridge synthetic getValue(Ljava/lang/Object;)F
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 409
    check-cast p1, Lcom/google/android/material/progressindicator/DeterminateDrawable;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable$1;->getValue(Lcom/google/android/material/progressindicator/DeterminateDrawable;)F
    move-result p1
    return p1
.end method

.method public setValue(Lcom/google/android/material/progressindicator/DeterminateDrawable;F)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "*>;F)V"
    }
  .end annotation
  .registers 4
    const v0, 1176256512
    div-float v0, p2, v0
  .line 417
    invoke-static { p1, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->access$100(Lcom/google/android/material/progressindicator/DeterminateDrawable;F)V
    float-to-int p2, p2
  .line 418
    invoke-static { p1, p2 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->access$200(Lcom/google/android/material/progressindicator/DeterminateDrawable;I)V
    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 409
    check-cast p1, Lcom/google/android/material/progressindicator/DeterminateDrawable;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/progressindicator/DeterminateDrawable$1;->setValue(Lcom/google/android/material/progressindicator/DeterminateDrawable;F)V
    return-void
.end method
