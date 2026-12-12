.class Lcom/google/android/material/internal/ViewUtils$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;
.source "ViewUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/internal/ViewUtils;->doOnApplyWindowInsets(Landroid/view/View;Landroid/util/AttributeSet;IILcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$listener:Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;

.field final synthetic val$paddingBottomSystemWindowInsets:Z

.field final synthetic val$paddingLeftSystemWindowInsets:Z

.field final synthetic val$paddingRightSystemWindowInsets:Z

.method constructor <init>(ZZZLcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .line 269
    iput-boolean p1, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$paddingBottomSystemWindowInsets:Z
    iput-boolean p2, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$paddingLeftSystemWindowInsets:Z
    iput-boolean p3, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$paddingRightSystemWindowInsets:Z
    iput-object p4, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$listener:Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;Lcom/google/android/material/internal/ViewUtils$RelativePadding;)Landroidx/core/view/WindowInsetsCompat;
  .registers 7
  .line 276
    iget-boolean v0, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$paddingBottomSystemWindowInsets:Z
    if-eqz v0, :L0
  .line 277
    iget v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->bottom:I
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I
    move-result v1
    add-int/2addr v0, v1
    iput v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->bottom:I
  :L0
  .line 279
    invoke-static { p1 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v0
  .line 280
    iget-boolean v1, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$paddingLeftSystemWindowInsets:Z
    if-eqz v1, :L2
    if-eqz v0, :L1
  .line 282
    iget v1, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->end:I
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I
    move-result v2
    add-int/2addr v1, v2
    iput v1, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->end:I
    goto :L2
  :L1
  .line 284
    iget v1, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->start:I
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I
    move-result v2
    add-int/2addr v1, v2
    iput v1, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->start:I
  :L2
  .line 287
    iget-boolean v1, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$paddingRightSystemWindowInsets:Z
    if-eqz v1, :L4
    if-eqz v0, :L3
  .line 289
    iget v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->start:I
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I
    move-result v1
    add-int/2addr v0, v1
    iput v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->start:I
    goto :L4
  :L3
  .line 291
    iget v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->end:I
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I
    move-result v1
    add-int/2addr v0, v1
    iput v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->end:I
  :L4
  .line 294
    invoke-virtual { p3, p1 }, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->applyToView(Landroid/view/View;)V
  .line 295
    iget-object v0, p0, Lcom/google/android/material/internal/ViewUtils$1;->val$listener:Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;
    if-eqz v0, :L5
  .line 296
    invoke-interface { v0, p1, p2, p3 }, Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;->onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;Lcom/google/android/material/internal/ViewUtils$RelativePadding;)Landroidx/core/view/WindowInsetsCompat;
    move-result-object p1
    return-object p1
  :L5
    return-object p2
.end method
