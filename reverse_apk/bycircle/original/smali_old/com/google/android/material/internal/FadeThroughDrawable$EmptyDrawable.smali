.class Lcom/google/android/material/internal/FadeThroughDrawable$EmptyDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "FadeThroughDrawable.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/internal/FadeThroughDrawable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "EmptyDrawable"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 152
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/material/internal/FadeThroughDrawable$1;)V
  .registers 2
  .line 152
    invoke-direct { p0 }, Lcom/google/android/material/internal/FadeThroughDrawable$EmptyDrawable;-><init>()V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 2
    return-void
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -2
    return v0
.end method

.method public setAlpha(I)V
  .registers 2
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
    return-void
.end method
