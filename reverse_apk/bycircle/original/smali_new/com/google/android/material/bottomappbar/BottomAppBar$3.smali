.class Lcom/google/android/material/bottomappbar/BottomAppBar$3;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;
.source "BottomAppBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/bottomappbar/BottomAppBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;

.method constructor <init>(Lcom/google/android/material/bottomappbar/BottomAppBar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 384
    iput-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;Lcom/google/android/material/internal/ViewUtils$RelativePadding;)Landroidx/core/view/WindowInsetsCompat;
  .registers 7
  .line 395
    iget-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$700(Lcom/google/android/material/bottomappbar/BottomAppBar;)Z
    move-result p1
    if-eqz p1, :L0
  .line 396
    iget-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I
    move-result p3
    invoke-static { p1, p3 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$802(Lcom/google/android/material/bottomappbar/BottomAppBar;I)I
  :L0
  .line 398
    iget-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$900(Lcom/google/android/material/bottomappbar/BottomAppBar;)Z
    move-result p1
    const/4 p3, 1
    const/4 v0, 0
    if-eqz p1, :L3
  .line 399
    iget-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1000(Lcom/google/android/material/bottomappbar/BottomAppBar;)I
    move-result p1
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I
    move-result v1
    if-eq p1, v1, :L1
    move p1, p3
    goto :L2
  :L1
    move p1, v0
  :L2
  .line 400
    iget-object v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I
    move-result v2
    invoke-static { v1, v2 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1002(Lcom/google/android/material/bottomappbar/BottomAppBar;I)I
    goto :L4
  :L3
    move p1, v0
  :L4
  .line 402
    iget-object v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1100(Lcom/google/android/material/bottomappbar/BottomAppBar;)Z
    move-result v1
    if-eqz v1, :L7
  .line 403
    iget-object v1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { v1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1200(Lcom/google/android/material/bottomappbar/BottomAppBar;)I
    move-result v1
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I
    move-result v2
    if-eq v1, v2, :L5
    goto :L6
  :L5
    move p3, v0
  :L6
  .line 404
    iget-object v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I
    move-result v1
    invoke-static { v0, v1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1202(Lcom/google/android/material/bottomappbar/BottomAppBar;I)I
    move v0, p3
  :L7
    if-nez p1, :L9
    if-eqz v0, :L8
    goto :L9
  :L8
    return-object p2
  :L9
  .line 410
    iget-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1300(Lcom/google/android/material/bottomappbar/BottomAppBar;)V
  .line 412
    iget-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1400(Lcom/google/android/material/bottomappbar/BottomAppBar;)V
  .line 413
    iget-object p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBar$3;->this$0:Lcom/google/android/material/bottomappbar/BottomAppBar;
    invoke-static { p1 }, Lcom/google/android/material/bottomappbar/BottomAppBar;->access$1500(Lcom/google/android/material/bottomappbar/BottomAppBar;)V
    return-object p2
.end method
