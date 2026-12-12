.class Landroidx/viewpager2/widget/ViewPager2$BasicAccessibilityProvider;
.super Landroidx/viewpager2/widget/ViewPager2$AccessibilityProvider;
.source "ViewPager2.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/viewpager2/widget/ViewPager2;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "BasicAccessibilityProvider"
.end annotation

.field final synthetic this$0:Landroidx/viewpager2/widget/ViewPager2;

.method constructor <init>(Landroidx/viewpager2/widget/ViewPager2;)V
  .registers 3
  .line 1288
    iput-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$BasicAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Landroidx/viewpager2/widget/ViewPager2$AccessibilityProvider;-><init>(Landroidx/viewpager2/widget/ViewPager2;Landroidx/viewpager2/widget/ViewPager2$1;)V
    return-void
.end method

.method public handlesLmPerformAccessibilityAction(I)Z
  .registers 3
    const/16 v0, 8192
    if-eq p1, v0, :L0
    const/16 v0, 4096
    if-ne p1, v0, :L1
  :L0
  .line 1291
    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2$BasicAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
  .line 1293
    invoke-virtual { p1 }, Landroidx/viewpager2/widget/ViewPager2;->isUserInputEnabled()Z
    move-result p1
    if-nez p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    return p1
.end method

.method public handlesRvGetAccessibilityClassName()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public onLmInitializeAccessibilityNodeInfo(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 3
  .line 1307
    iget-object v0, p0, Landroidx/viewpager2/widget/ViewPager2$BasicAccessibilityProvider;->this$0:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->isUserInputEnabled()Z
    move-result v0
    if-nez v0, :L0
  .line 1308
    sget-object v0, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_SCROLL_BACKWARD:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->removeAction(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;)Z
  .line 1309
    sget-object v0, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_SCROLL_FORWARD:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->removeAction(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;)Z
    const/4 v0, 0
  .line 1310
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setScrollable(Z)V
  :L0
    return-void
.end method

.method public onLmPerformAccessibilityAction(I)Z
  .registers 2
  .line 1298
    invoke-virtual { p0, p1 }, Landroidx/viewpager2/widget/ViewPager2$BasicAccessibilityProvider;->handlesLmPerformAccessibilityAction(I)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1299
    new-instance p1, Ljava/lang/IllegalStateException;
    invoke-direct { p1 }, Ljava/lang/IllegalStateException;-><init>()V
    throw p1
.end method

.method public onRvGetAccessibilityClassName()Ljava/lang/CharSequence;
  .registers 2
  .line 1321
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ViewPager2$BasicAccessibilityProvider;->handlesRvGetAccessibilityClassName()Z
    move-result v0
    if-eqz v0, :L0
  .line 1324
    const-string v0, "androidx.viewpager.widget.ViewPager"
    return-object v0
  :L0
  .line 1322
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
.end method
