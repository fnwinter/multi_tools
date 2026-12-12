.class public interface abstract Lcom/google/android/material/slider/Slider$OnChangeListener;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/slider/BaseOnChangeListener;
.source "Slider.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/slider/Slider;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "OnChangeListener"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/google/android/material/slider/BaseOnChangeListener<",
    "Lcom/google/android/material/slider/Slider;",
    ">;"
  }
.end annotation

.method public abstract onValueChange(Lcom/google/android/material/slider/Slider;FZ)V
.end method

.method public bridge synthetic onValueChange(Ljava/lang/Object;FZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null
    }
  .end annotation
  .registers 4
  .line 50
    check-cast p1, Lcom/google/android/material/slider/Slider;
    invoke-interface { p0, p1, p2, p3 }, Lcom/google/android/material/slider/Slider$OnChangeListener;->onValueChange(Lcom/google/android/material/slider/Slider;FZ)V
    return-void
.end method
