.class public abstract Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
.super Ljava/lang/Object;
.source "Animatable2Compat.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/vectordrawable/graphics/drawable/Animatable2Compat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "AnimationCallback"
.end annotation

.field mPlatformCallback:Landroid/graphics/drawable/Animatable2$AnimationCallback;

.method public constructor <init>()V
  .registers 1
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method getPlatformCallback()Landroid/graphics/drawable/Animatable2$AnimationCallback;
  .registers 2
  .line 77
    iget-object v0, p0, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->mPlatformCallback:Landroid/graphics/drawable/Animatable2$AnimationCallback;
    if-nez v0, :L0
  .line 78
    new-instance v0, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback$1;
    invoke-direct { v0, p0 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback$1;-><init>(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
    iput-object v0, p0, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->mPlatformCallback:Landroid/graphics/drawable/Animatable2$AnimationCallback;
  :L0
  .line 90
    iget-object v0, p0, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->mPlatformCallback:Landroid/graphics/drawable/Animatable2$AnimationCallback;
    return-object v0
.end method

.method public onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
  .registers 2
    return-void
.end method

.method public onAnimationStart(Landroid/graphics/drawable/Drawable;)V
  .registers 2
    return-void
.end method
