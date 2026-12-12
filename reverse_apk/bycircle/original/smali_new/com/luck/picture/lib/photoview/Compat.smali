.class Lcom/luck/picture/lib/photoview/Compat;
.super Ljava/lang/Object;
.source "Compat.java"

.method constructor <init>()V
  .registers 1
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V
  .registers 2
  .line 10
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/photoview/Compat;->postOnAnimationJellyBean(Landroid/view/View;Ljava/lang/Runnable;)V
    return-void
.end method

.method private static postOnAnimationJellyBean(Landroid/view/View;Ljava/lang/Runnable;)V
  .registers 2
  .line 15
    invoke-virtual { p0, p1 }, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V
    return-void
.end method
