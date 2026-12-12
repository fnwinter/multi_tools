.class public Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.implements Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;
.source "BottomSheetDragHandleView.java"

.field private final static DEF_STYLE_RES:I

.field private final accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "*>;"
    }
  .end annotation
.end field

.field private final bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;

.field private final clickToCollapseActionLabel:Ljava/lang/String;

.field private clickToExpand:Z

.field private final clickToExpandActionLabel:Ljava/lang/String;

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private final gestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private hasClickListener:Z

.field private hasTouchListener:Z

.method static constructor <clinit>()V
  .registers 1
  .line 58
    sget v0, Lcom/google/android/material/R$style;->Widget_Material3_BottomSheet_DragHandle:I
    sput v0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->DEF_STYLE_RES:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 124
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 128
    sget v0, Lcom/google/android/material/R$attr;->bottomSheetDragHandleStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 6
  .line 134
    sget v0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v0 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 75
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasTouchListener:Z
  .line 76
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasClickListener:Z
  .line 79
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget p2, Lcom/google/android/material/R$string;->bottomsheet_action_expand:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToExpandActionLabel:Ljava/lang/String;
  .line 81
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget p2, Lcom/google/android/material/R$string;->bottomsheet_action_collapse:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToCollapseActionLabel:Ljava/lang/String;
  .line 83
    new-instance p1, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$1;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
  .line 101
    new-instance p1, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;
    invoke-direct { p1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->gestureListener:Landroid/view/GestureDetector$OnGestureListener;
  .line 137
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->getContext()Landroid/content/Context;
    move-result-object p2
  .line 139
    new-instance p3, Landroid/view/GestureDetector;
    new-instance v0, Landroid/os/Handler;
  .line 140
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-direct { p3, p2, p1, v0 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;)V
    iput-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->gestureDetector:Landroid/view/GestureDetector;
  .line 142
    const-string p1, "accessibility"
  .line 143
    invoke-virtual { p2, p1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/accessibility/AccessibilityManager;
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
  .line 145
    new-instance p1, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$3;
    invoke-direct { p1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$3;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
    invoke-static { p0, p1 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;I)V
  .registers 2
  .line 56
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->onBottomSheetStateChanged(I)V
    return-void
.end method

.method static synthetic access$100(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)Z
  .registers 1
  .line 56
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->expandOrCollapseBottomSheetIfPossible()Z
    move-result p0
    return p0
.end method

.method static synthetic access$200(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .registers 1
  .line 56
    iget-object p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    return-object p0
.end method

.method private expandOrCollapseBottomSheetIfPossible()Z
  .registers 7
  .line 250
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasAttachedBehavior()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 253
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .line 254
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isFitToContents()Z
    move-result v0
    const/4 v2, 1
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .line 255
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldSkipHalfExpandedStateWhenDragging()Z
    move-result v0
    if-nez v0, :L1
    move v1, v2
  :L1
  .line 256
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I
    move-result v0
    const/4 v3, 6
    const/4 v4, 3
    const/4 v5, 4
    if-ne v0, v5, :L2
    if-eqz v1, :L6
    goto :L7
  :L2
    if-ne v0, v4, :L4
    if-eqz v1, :L3
    goto :L7
  :L3
    move v3, v5
    goto :L7
  :L4
  .line 270
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToExpand:Z
    if-eqz v0, :L5
    goto :L6
  :L5
    move v4, v5
  :L6
    move v3, v4
  :L7
  .line 272
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { v0, v3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
    return v2
.end method

.method private findParentBottomSheetBehavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "*>;"
    }
  .end annotation
  .registers 4
    move-object v0, p0
  :L0
  .line 283
    invoke-static { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->getParentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L1
  .line 284
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 285
    instance-of v2, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v2, :L0
  .line 286
    check-cast v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 287
    invoke-virtual { v1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    move-result-object v1
  .line 288
    instance-of v2, v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz v2, :L0
  .line 289
    check-cast v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    return-object v1
  :L1
    const/4 v0, 0
    return-object v0
.end method

.method private static getParentView(Landroid/view/View;)Landroid/view/View;
  .registers 2
  .line 298
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p0
  .line 299
    instance-of v0, p0, Landroid/view/View;
    if-eqz v0, :L0
    check-cast p0, Landroid/view/View;
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return-object p0
.end method

.method private hasAttachedBehavior()Z
  .registers 2
  .line 236
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private onBottomSheetStateChanged(I)V
  .registers 4
    const/4 v0, 4
    if-ne p1, v0, :L0
    const/4 p1, 1
  .line 224
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToExpand:Z
    goto :L1
  :L0
    const/4 v0, 3
    if-ne p1, v0, :L1
    const/4 p1, 0
  .line 226
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToExpand:Z
  :L1
  .line 228
    sget-object p1, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_CLICK:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
  .line 231
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToExpand:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToExpandActionLabel:Ljava/lang/String;
    goto :L3
  :L2
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->clickToCollapseActionLabel:Ljava/lang/String;
  :L3
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
  .line 228
    invoke-static { p0, p1, v0, v1 }, Landroidx/core/view/ViewCompat;->replaceAccessibilityAction(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V
    return-void
.end method

.method private setBottomSheetBehavior(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "*>;)V"
    }
  .end annotation
  .registers 4
  .line 207
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz v0, :L0
  .line 208
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->removeBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
  .line 209
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setAccessibilityDelegateView(Landroid/view/View;)V
  .line 210
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setDragHandleView(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
  :L0
  .line 212
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz p1, :L1
  .line 214
    invoke-virtual { p1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setAccessibilityDelegateView(Landroid/view/View;)V
  .line 215
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setDragHandleView(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
  .line 216
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    invoke-virtual { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I
    move-result p1
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->onBottomSheetStateChanged(I)V
  .line 217
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->addBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
  :L1
  .line 219
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasAttachedBehavior()Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->setClickable(Z)V
    return-void
.end method

.method synthetic lambda$onBottomSheetStateChanged$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dbottomsheet\u002dBottomSheetDragHandleView(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityViewCommand$CommandArguments;)Z
  .registers 3
  .line 232
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->expandOrCollapseBottomSheetIfPossible()Z
    move-result p1
    return p1
.end method

.method public onAccessibilityStateChanged(Z)V
  .registers 2
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 160
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatImageView;->onAttachedToWindow()V
  .line 161
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->findParentBottomSheetBehavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->setBottomSheetBehavior(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
  .line 162
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L0
  .line 163
    invoke-virtual { v0, p0 }, Landroid/view/accessibility/AccessibilityManager;->addAccessibilityStateChangeListener(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z
  .line 164
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->onAccessibilityStateChanged(Z)V
  :L0
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 170
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L0
  .line 171
    invoke-virtual { v0, p0 }, Landroid/view/accessibility/AccessibilityManager;->removeAccessibilityStateChangeListener(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z
  :L0
    const/4 v0, 0
  .line 173
    invoke-direct { p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->setBottomSheetBehavior(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
  .line 174
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatImageView;->onDetachedFromWindow()V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .line 180
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasClickListener:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasTouchListener:Z
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 185
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->gestureDetector:Landroid/view/GestureDetector;
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L1
  .line 182
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 3
    if-eqz p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 197
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasClickListener:Z
  .line 198
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .registers 3
    if-eqz p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 191
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->hasTouchListener:Z
  .line 192
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    return-void
.end method
