.class Lcom/lxj/xpopup/photoview/Compat;
.super Ljava/lang/Object;
.source "Compat.java"

.field private final static SIXTY_FPS_INTERVAL:I = 16

.method constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "runnable"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-static { p0, p1 }, Lcom/lxj/xpopup/photoview/Compat;->postOnAnimationJellyBean(Landroid/view/View;Ljava/lang/Runnable;)V
    return-void
.end method

.method private static postOnAnimationJellyBean(Landroid/view/View;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "runnable"
    }
  .end annotation
  .registers 2
  .line 37
    invoke-virtual { p0, p1 }, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V
    return-void
.end method
