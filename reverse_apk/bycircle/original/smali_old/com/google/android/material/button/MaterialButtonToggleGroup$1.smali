.class Lcom/google/android/material/button/MaterialButtonToggleGroup$1;
.super Landroidx/core/view/AccessibilityDelegateCompat;
.source "MaterialButtonToggleGroup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/button/MaterialButtonToggleGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/button/MaterialButtonToggleGroup;

.method constructor <init>(Lcom/google/android/material/button/MaterialButtonToggleGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 218
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup$1;->this$0:Lcom/google/android/material/button/MaterialButtonToggleGroup;
    invoke-direct { p0 }, Landroidx/core/view/AccessibilityDelegateCompat;-><init>()V
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 10
  .line 222
    invoke-super { p0, p1, p2 }, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .line 223
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup$1;->this$0:Lcom/google/android/material/button/MaterialButtonToggleGroup;
  .line 227
    invoke-static { v0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->access$000(Lcom/google/android/material/button/MaterialButtonToggleGroup;Landroid/view/View;)I
    move-result v3
    check-cast p1, Lcom/google/android/material/button/MaterialButton;
  .line 230
    invoke-virtual { p1 }, Lcom/google/android/material/button/MaterialButton;->isChecked()Z
    move-result v6
    const/4 v1, 0
    const/4 v2, 1
    const/4 v4, 1
    const/4 v5, 0
  .line 224
    invoke-static/range { v1 .. v6 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;->obtain(IIIIZZ)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;
    move-result-object p1
  .line 223
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionItemInfo(Ljava/lang/Object;)V
    return-void
.end method
