.class Lcom/google/android/material/bottomnavigation/BottomNavigationView$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;
.source "BottomNavigationView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/bottomnavigation/BottomNavigationView;->applyWindowInsets()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/bottomnavigation/BottomNavigationView;

.method constructor <init>(Lcom/google/android/material/bottomnavigation/BottomNavigationView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 143
    iput-object p1, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationView$1;->this$0:Lcom/google/android/material/bottomnavigation/BottomNavigationView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;Lcom/google/android/material/internal/ViewUtils$RelativePadding;)Landroidx/core/view/WindowInsetsCompat;
  .registers 9
  .line 152
    iget v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->bottom:I
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I
    move-result v1
    add-int/2addr v0, v1
    iput v0, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->bottom:I
  .line 154
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
  .line 155
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I
    move-result v0
  .line 156
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I
    move-result v2
  .line 157
    iget v3, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->start:I
    if-eqz v1, :L2
    move v4, v2
    goto :L3
  :L2
    move v4, v0
  :L3
    add-int/2addr v3, v4
    iput v3, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->start:I
  .line 158
    iget v3, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->end:I
    if-eqz v1, :L4
    goto :L5
  :L4
    move v0, v2
  :L5
    add-int/2addr v3, v0
    iput v3, p3, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->end:I
  .line 159
    invoke-virtual { p3, p1 }, Lcom/google/android/material/internal/ViewUtils$RelativePadding;->applyToView(Landroid/view/View;)V
    return-object p2
.end method
