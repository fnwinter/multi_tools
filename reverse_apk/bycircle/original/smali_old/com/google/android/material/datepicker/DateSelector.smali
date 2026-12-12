.class public interface abstract Lcom/google/android/material/datepicker/DateSelector;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "DateSelector.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<S:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable;"
  }
.end annotation

.method public static isTouchExplorationEnabled(Landroid/content/Context;)Z
  .registers 2
  .line 160
    const-string v0, "accessibility"
  .line 161
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/accessibility/AccessibilityManager;
    if-eqz p0, :L0
  .line 162
    invoke-virtual { p0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static synthetic lambda$showKeyboardWithAutoHideBehavior$0([Landroid/widget/EditText;Landroid/view/View;Z)V
  .registers 6
  .line 138
    array-length p2, p0
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, p2, :L2
    aget-object v2, p0, v1
  .line 139
    invoke-virtual { v2 }, Landroid/widget/EditText;->hasFocus()Z
    move-result v2
    if-eqz v2, :L1
    return-void
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 143
    invoke-static { p1, v0 }, Lcom/google/android/material/internal/ViewUtils;->hideKeyboard(Landroid/view/View;Z)V
    return-void
.end method

.method public static synthetic lambda$showKeyboardWithAutoHideBehavior$1(Landroid/view/View;)V
  .registers 2
    const/4 v0, 0
  .line 154
    invoke-static { p0, v0 }, Lcom/google/android/material/internal/ViewUtils;->requestFocusAndShowKeyboard(Landroid/view/View;Z)V
    return-void
.end method

.method public static varargs showKeyboardWithAutoHideBehavior([Landroid/widget/EditText;)V
  .registers 6
  .line 132
    array-length v0, p0
    if-nez v0, :L0
    return-void
  :L0
  .line 136
    new-instance v0, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda0;-><init>([Landroid/widget/EditText;)V
  .line 146
    array-length v1, p0
    const/4 v2, 0
    move v3, v2
  :L1
    if-ge v3, v1, :L2
    aget-object v4, p0, v3
  .line 147
    invoke-virtual { v4, v0 }, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V
    add-int/lit8 v3, v3, 1
    goto :L1
  :L2
  .line 151
    aget-object p0, p0, v2
  .line 152
    new-instance v0, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;)V
    const-wide/16 v1, 100
    invoke-virtual { p0, v0, v1, v2 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public abstract getDefaultThemeResId(Landroid/content/Context;)I
.end method

.method public abstract getDefaultTitleResId()I
.end method

.method public abstract getError()Ljava/lang/String;
.end method

.method public abstract getSelectedDays()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end method

.method public abstract getSelectedRanges()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection<",
      "Landroidx/core/util/Pair<",
      "Ljava/lang/Long;",
      "Ljava/lang/Long;",
      ">;>;"
    }
  .end annotation
.end method

.method public abstract getSelection()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TS;"
    }
  .end annotation
.end method

.method public abstract getSelectionContentDescription(Landroid/content/Context;)Ljava/lang/String;
.end method

.method public abstract getSelectionDisplayString(Landroid/content/Context;)Ljava/lang/String;
.end method

.method public abstract isSelectionComplete()Z
.end method

.method public abstract onCreateTextInputView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;Lcom/google/android/material/datepicker/CalendarConstraints;Lcom/google/android/material/datepicker/OnSelectionChangedListener;)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/LayoutInflater;",
      "Landroid/view/ViewGroup;",
      "Landroid/os/Bundle;",
      "Lcom/google/android/material/datepicker/CalendarConstraints;",
      "Lcom/google/android/material/datepicker/OnSelectionChangedListener<",
      "TS;>;)",
      "Landroid/view/View;"
    }
  .end annotation
.end method

.method public abstract select(J)V
.end method

.method public abstract setSelection(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TS;)V"
    }
  .end annotation
.end method

.method public abstract setTextInputFormat(Ljava/text/SimpleDateFormat;)V
.end method
