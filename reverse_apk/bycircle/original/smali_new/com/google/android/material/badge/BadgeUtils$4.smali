.class Lcom/google/android/material/badge/BadgeUtils$4;
.super Landroidx/core/view/AccessibilityDelegateCompat;
.source "BadgeUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/badge/BadgeUtils;->detachBadgeContentDescription(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Landroid/view/View$AccessibilityDelegate;Landroid/view/View;)V
  .registers 3
  .line 219
    iput-object p2, p0, Lcom/google/android/material/badge/BadgeUtils$4;->val$view:Landroid/view/View;
    invoke-direct { p0, p1 }, Landroidx/core/view/AccessibilityDelegateCompat;-><init>(Landroid/view/View$AccessibilityDelegate;)V
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 3
  .line 223
    invoke-super { p0, p1, p2 }, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .line 224
    iget-object p1, p0, Lcom/google/android/material/badge/BadgeUtils$4;->val$view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method
