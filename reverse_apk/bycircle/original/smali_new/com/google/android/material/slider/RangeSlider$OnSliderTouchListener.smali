.class public interface abstract Lcom/google/android/material/slider/RangeSlider$OnSliderTouchListener;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/slider/BaseOnSliderTouchListener;
.source "RangeSlider.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/slider/RangeSlider;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "OnSliderTouchListener"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/google/android/material/slider/BaseOnSliderTouchListener<",
    "Lcom/google/android/material/slider/RangeSlider;",
    ">;"
  }
.end annotation

.method public abstract onStartTrackingTouch(Lcom/google/android/material/slider/RangeSlider;)V
.end method

.method public bridge synthetic onStartTrackingTouch(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 98
    check-cast p1, Lcom/google/android/material/slider/RangeSlider;
    invoke-interface { p0, p1 }, Lcom/google/android/material/slider/RangeSlider$OnSliderTouchListener;->onStartTrackingTouch(Lcom/google/android/material/slider/RangeSlider;)V
    return-void
.end method

.method public abstract onStopTrackingTouch(Lcom/google/android/material/slider/RangeSlider;)V
.end method

.method public bridge synthetic onStopTrackingTouch(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 98
    check-cast p1, Lcom/google/android/material/slider/RangeSlider;
    invoke-interface { p0, p1 }, Lcom/google/android/material/slider/RangeSlider$OnSliderTouchListener;->onStopTrackingTouch(Lcom/google/android/material/slider/RangeSlider;)V
    return-void
.end method
