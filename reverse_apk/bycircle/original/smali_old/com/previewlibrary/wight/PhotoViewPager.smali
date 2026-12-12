.class public Lcom/previewlibrary/wight/PhotoViewPager;
.super Landroidx/viewpager/widget/ViewPager;
.source "PhotoViewPager.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 20
    invoke-direct { p0, p1 }, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 24
    invoke-direct { p0, p1, p2 }, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 30
    invoke-super { p0, p1 }, Landroidx/viewpager/widget/ViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
  :L1
    return p1
  :L2
    move-exception p1
  .line 32
    invoke-virtual { p1 }, Ljava/lang/IllegalArgumentException;->printStackTrace()V
    const/4 p1, 0
    return p1
.end method
