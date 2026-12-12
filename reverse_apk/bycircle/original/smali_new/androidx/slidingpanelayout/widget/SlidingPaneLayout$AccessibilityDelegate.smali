.class Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;
.super Landroidx/core/view/AccessibilityDelegateCompat;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "AccessibilityDelegate"
.end annotation

.field private final mTmpRect:Landroid/graphics/Rect;

.field final synthetic this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;

.method constructor <init>(Landroidx/slidingpanelayout/widget/SlidingPaneLayout;)V
  .registers 2
  .line 1733
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-direct { p0 }, Landroidx/core/view/AccessibilityDelegateCompat;-><init>()V
  .line 1734
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->mTmpRect:Landroid/graphics/Rect;
    return-void
.end method

.method private copyNodeInfoNoChildren(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 4
  .line 1792
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->mTmpRect:Landroid/graphics/Rect;
  .line 1794
    invoke-virtual { p2, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->getBoundsInScreen(Landroid/graphics/Rect;)V
  .line 1795
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setBoundsInScreen(Landroid/graphics/Rect;)V
  .line 1797
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isVisibleToUser()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setVisibleToUser(Z)V
  .line 1798
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setPackageName(Ljava/lang/CharSequence;)V
  .line 1799
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->getClassName()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClassName(Ljava/lang/CharSequence;)V
  .line 1800
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 1802
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isEnabled()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setEnabled(Z)V
  .line 1803
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isClickable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClickable(Z)V
  .line 1804
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isFocusable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setFocusable(Z)V
  .line 1805
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isFocused()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setFocused(Z)V
  .line 1806
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isAccessibilityFocused()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setAccessibilityFocused(Z)V
  .line 1807
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isSelected()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setSelected(Z)V
  .line 1808
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->isLongClickable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setLongClickable(Z)V
  .line 1810
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->getActions()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addAction(I)V
  .line 1812
    invoke-virtual { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->getMovementGranularities()I
    move-result p2
    invoke-virtual { p1, p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setMovementGranularities(I)V
    return-void
.end method

.method public filter(Landroid/view/View;)Z
  .registers 3
  .line 1782
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isDimmed(Landroid/view/View;)Z
    move-result p1
    return p1
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .line 1767
    invoke-super { p0, p1, p2 }, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
  .line 1769
    const-string p1, "androidx.slidingpanelayout.widget.SlidingPaneLayout"
    invoke-virtual { p2, p1 }, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 6
  .line 1738
    invoke-static { p2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->obtain(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object v0
  .line 1739
    invoke-super { p0, p1, v0 }, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .line 1740
    invoke-direct { p0, p2, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->copyNodeInfoNoChildren(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .line 1741
    invoke-virtual { v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->recycle()V
  .line 1743
    const-string v0, "androidx.slidingpanelayout.widget.SlidingPaneLayout"
    invoke-virtual { p2, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClassName(Ljava/lang/CharSequence;)V
  .line 1744
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setSource(Landroid/view/View;)V
  .line 1746
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->getParentForAccessibility(Landroid/view/View;)Landroid/view/ViewParent;
    move-result-object p1
  .line 1747
    instance-of v0, p1, Landroid/view/View;
    if-eqz v0, :L0
  .line 1748
    check-cast p1, Landroid/view/View;
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setParent(Landroid/view/View;)V
  :L0
  .line 1753
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result p1
    const/4 v0, 0
  :L1
    if-ge v0, p1, :L3
  .line 1755
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { v1, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 1756
    invoke-virtual { p0, v1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->filter(Landroid/view/View;)Z
    move-result v2
    if-nez v2, :L2
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v2
    if-nez v2, :L2
    const/4 v2, 1
  .line 1758
    invoke-static { v1, v2 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
  .line 1760
    invoke-virtual { p2, v1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addChild(Landroid/view/View;)V
  :L2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L3
    return-void
.end method

.method public onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
  .registers 5
  .line 1775
    invoke-virtual { p0, p2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;->filter(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L0
  .line 1776
    invoke-super { p0, p1, p2, p3 }, Landroidx/core/view/AccessibilityDelegateCompat;->onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
