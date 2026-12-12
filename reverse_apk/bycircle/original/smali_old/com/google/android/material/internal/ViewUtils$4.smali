.class Lcom/google/android/material/internal/ViewUtils$4;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/internal/ViewOverlayImpl;
.source "ViewUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/internal/ViewUtils;->getOverlay(Landroid/view/View;)Lcom/google/android/material/internal/ViewOverlayImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .line 374
    iput-object p1, p0, Lcom/google/android/material/internal/ViewUtils$4;->val$view:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public add(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 377
    iget-object v0, p0, Lcom/google/android/material/internal/ViewUtils$4;->val$view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public remove(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 382
    iget-object v0, p0, Lcom/google/android/material/internal/ViewUtils$4;->val$view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method
