.class Lcom/google/android/material/datepicker/MaterialCalendar$6;
.super Landroidx/core/view/AccessibilityDelegateCompat;
.source "MaterialCalendar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/datepicker/MaterialCalendar;->addActionsToMonthNavigation(Landroid/view/View;Lcom/google/android/material/datepicker/MonthsPagerAdapter;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/datepicker/MaterialCalendar;

.method constructor <init>(Lcom/google/android/material/datepicker/MaterialCalendar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 433
    iput-object p1, p0, Lcom/google/android/material/datepicker/MaterialCalendar$6;->this$0:Lcom/google/android/material/datepicker/MaterialCalendar;
    invoke-direct { p0 }, Landroidx/core/view/AccessibilityDelegateCompat;-><init>()V
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 5
  .line 438
    invoke-super { p0, p1, p2 }, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .line 440
    iget-object p1, p0, Lcom/google/android/material/datepicker/MaterialCalendar$6;->this$0:Lcom/google/android/material/datepicker/MaterialCalendar;
    invoke-static { p1 }, Lcom/google/android/material/datepicker/MaterialCalendar;->access$500(Lcom/google/android/material/datepicker/MaterialCalendar;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result p1
    if-nez p1, :L0
  .line 441
    iget-object p1, p0, Lcom/google/android/material/datepicker/MaterialCalendar$6;->this$0:Lcom/google/android/material/datepicker/MaterialCalendar;
    sget v0, Lcom/google/android/material/R$string;->mtrl_picker_toggle_to_year_selection:I
    invoke-virtual { p1, v0 }, Lcom/google/android/material/datepicker/MaterialCalendar;->getString(I)Ljava/lang/String;
    move-result-object p1
    goto :L1
  :L0
  .line 442
    iget-object p1, p0, Lcom/google/android/material/datepicker/MaterialCalendar$6;->this$0:Lcom/google/android/material/datepicker/MaterialCalendar;
    sget v0, Lcom/google/android/material/R$string;->mtrl_picker_toggle_to_day_selection:I
    invoke-virtual { p1, v0 }, Lcom/google/android/material/datepicker/MaterialCalendar;->getString(I)Ljava/lang/String;
    move-result-object p1
  :L1
  .line 443
    new-instance v0, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    const/16 v1, 16
    invoke-direct { v0, v1, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;-><init>(ILjava/lang/CharSequence;)V
  .line 446
    invoke-virtual { p2, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addAction(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;)V
    return-void
.end method
