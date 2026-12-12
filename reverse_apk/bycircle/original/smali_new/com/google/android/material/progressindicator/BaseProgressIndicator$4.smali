.class Lcom/google/android/material/progressindicator/BaseProgressIndicator$4;
.super Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
.source "BaseProgressIndicator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/progressindicator/BaseProgressIndicator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/progressindicator/BaseProgressIndicator;

.method constructor <init>(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1024
    iput-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator$4;->this$0:Lcom/google/android/material/progressindicator/BaseProgressIndicator;
    invoke-direct { p0 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 1027
    invoke-super { p0, p1 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
  .line 1028
    iget-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator$4;->this$0:Lcom/google/android/material/progressindicator/BaseProgressIndicator;
    invoke-static { p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->access$500(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)Z
    move-result p1
    if-nez p1, :L0
  .line 1031
    iget-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator$4;->this$0:Lcom/google/android/material/progressindicator/BaseProgressIndicator;
    invoke-static { p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->access$600(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setVisibility(I)V
  :L0
    return-void
.end method
