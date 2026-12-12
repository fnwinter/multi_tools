.class public Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
.implements Lcom/google/android/material/motion/MaterialBackHandler;
.source "BottomSheetBehavior.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;,
    Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;,
    Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;,
    Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SaveFlags;,
    Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StableState;,
    Lcom/google/android/material/bottomsheet/BottomSheetBehavior$State;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<V:",
    "Landroid/view/View;",
    ">",
    "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
    "TV;>;",
    "Lcom/google/android/material/motion/MaterialBackHandler;"
  }
.end annotation

.field private final static CORNER_ANIMATION_DURATION:I = 500

.field final static DEFAULT_SIGNIFICANT_VEL_THRESHOLD:I = 500

.field private final static DEF_STYLE_RES:I = 0

.field private final static HIDE_FRICTION:F = 0.1F

.field private final static HIDE_THRESHOLD:F = 0.5F

.field private final static INVALID_POSITION:I = -1

.field private final static NO_MAX_SIZE:I = -1

.field public final static PEEK_HEIGHT_AUTO:I = -1

.field public final static SAVE_ALL:I = -1

.field public final static SAVE_FIT_TO_CONTENTS:I = 2

.field public final static SAVE_HIDEABLE:I = 4

.field public final static SAVE_NONE:I = 0

.field public final static SAVE_PEEK_HEIGHT:I = 1

.field public final static SAVE_SKIP_COLLAPSED:I = 8

.field public final static STATE_COLLAPSED:I = 4

.field public final static STATE_DRAGGING:I = 1

.field public final static STATE_EXPANDED:I = 3

.field public final static STATE_HALF_EXPANDED:I = 6

.field public final static STATE_HIDDEN:I = 5

.field public final static STATE_SETTLING:I = 2

.field private final static TAG:Ljava/lang/String; = "BottomSheetBehavior"

.field final static VIEW_INDEX_ACCESSIBILITY_DELEGATE_VIEW:I = 1

.field private final static VIEW_INDEX_BOTTOM_SHEET:I

.field accessibilityDelegateViewRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field activePointerId:I

.field private backgroundTint:Landroid/content/res/ColorStateList;

.field bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;

.field private final callbacks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;",
      ">;"
    }
  .end annotation
.end field

.field private childHeight:I

.field collapsedOffset:I

.field private final dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;

.field dragHandleViewRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private draggable:Z

.field private draggableOnNestedScroll:Z

.field private draggableOnNestedScrollLastDragIgnored:Z

.field elevation:F

.field final expandHalfwayActionIds:Landroid/util/SparseIntArray;

.field private expandedCornersRemoved:Z

.field expandedOffset:I

.field private fitToContents:Z

.field fitToContentsOffset:I

.field private gestureInsetBottom:I

.field private gestureInsetBottomIgnored:Z

.field halfExpandedOffset:I

.field halfExpandedRatio:F

.field private hideFriction:F

.field hideable:Z

.field private ignoreEvents:Z

.field private importantForAccessibilityMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroid/view/View;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private initialY:I

.field private insetBottom:I

.field private insetTop:I

.field private interpolatorAnimator:Landroid/animation/ValueAnimator;

.field private lastNestedScrollDy:I

.field lastStableState:I

.field private marginLeftSystemWindowInsets:Z

.field private marginRightSystemWindowInsets:Z

.field private marginTopSystemWindowInsets:Z

.field private materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private maxHeight:I

.field private maxWidth:I

.field private maximumVelocity:F

.field private nestedScrolled:Z

.field nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private paddingBottomSystemWindowInsets:Z

.field private paddingLeftSystemWindowInsets:Z

.field private paddingRightSystemWindowInsets:Z

.field private paddingTopSystemWindowInsets:Z

.field parentHeight:I

.field parentWidth:I

.field private peekHeight:I

.field private peekHeightAuto:Z

.field private peekHeightGestureInsetBuffer:I

.field private peekHeightMin:I

.field private saveFlags:I

.field private shapeAppearanceModelDefault:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private shouldRemoveExpandedCorners:Z

.field private significantVelocityThreshold:I

.field private skipCollapsed:Z

.field state:I

.field private final stateSettlingTracker:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "TV;>.StateSettlingTracker;"
    }
  .end annotation
.end field

.field touchingScrollingChild:Z

.field private updateImportantForAccessibilityOnSiblings:Z

.field private velocityTracker:Landroid/view/VelocityTracker;

.field viewDragHelper:Landroidx/customview/widget/ViewDragHelper;

.field viewRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "TV;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 289
    sget v0, Lcom/google/android/material/R$style;->Widget_Design_BottomSheet_Modal:I
    sput v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->DEF_STYLE_RES:I
    return-void
.end method

.method public constructor <init>()V
  .registers 5
  .line 352
    invoke-direct { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>()V
    const/4 v0, 0
  .line 218
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    const/4 v1, 1
  .line 237
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
  .line 239
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibilityOnSiblings:Z
    const/4 v0, -1
  .line 261
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxWidth:I
  .line 263
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxHeight:I
  .line 285
    new-instance v2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;
    const/4 v3, 0
    invoke-direct { v2, p0, v3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Lcom/google/android/material/bottomsheet/BottomSheetBehavior$1;)V
    iput-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->stateSettlingTracker:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;
    const/high16 v2, 16128
  .line 297
    iput v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedRatio:F
    const/high16 v2, -16512
  .line 301
    iput v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->elevation:F
  .line 307
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
  .line 309
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScroll:Z
    const/4 v1, 4
  .line 312
    iput v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
  .line 314
    iput v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastStableState:I
    const v1, 1036831949
  .line 324
    iput v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideFriction:F
  .line 336
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
  .line 343
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
  .line 349
    new-instance v0, Landroid/util/SparseIntArray;
    invoke-direct { v0 }, Landroid/util/SparseIntArray;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandHalfwayActionIds:Landroid/util/SparseIntArray;
  .line 1899
    new-instance v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;
    invoke-direct { v0, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 11
  .line 355
    invoke-direct { p0, p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0
  .line 218
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    const/4 v1, 1
  .line 237
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
  .line 239
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibilityOnSiblings:Z
    const/4 v2, -1
  .line 261
    iput v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxWidth:I
  .line 263
    iput v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxHeight:I
  .line 285
    new-instance v3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;
    const/4 v4, 0
    invoke-direct { v3, p0, v4 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Lcom/google/android/material/bottomsheet/BottomSheetBehavior$1;)V
    iput-object v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->stateSettlingTracker:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;
    const/high16 v3, 16128
  .line 297
    iput v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedRatio:F
    const/high16 v4, -16512
  .line 301
    iput v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->elevation:F
  .line 307
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
  .line 309
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScroll:Z
    const/4 v5, 4
  .line 312
    iput v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
  .line 314
    iput v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastStableState:I
    const v5, 1036831949
  .line 324
    iput v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideFriction:F
  .line 336
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
    iput-object v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
  .line 343
    iput v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
  .line 349
    new-instance v5, Landroid/util/SparseIntArray;
    invoke-direct { v5 }, Landroid/util/SparseIntArray;-><init>()V
    iput-object v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandHalfwayActionIds:Landroid/util/SparseIntArray;
  .line 1899
    new-instance v5, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;
    invoke-direct { v5, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$5;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    iput-object v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
  .line 358
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    sget v6, Lcom/google/android/material/R$dimen;->mtrl_min_touch_target_size:I
    invoke-virtual { v5, v6 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v5
    iput v5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightGestureInsetBuffer:I
  .line 360
    sget-object v5, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout:[I
    invoke-virtual { p1, p2, v5 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v5
  .line 361
    sget v6, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_backgroundTint:I
    invoke-virtual { v5, v6 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v6
    if-eqz v6, :L0
  .line 362
    sget v6, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_backgroundTint:I
    invoke-static { p1, v5, v6 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v6
    iput-object v6, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->backgroundTint:Landroid/content/res/ColorStateList;
  :L0
  .line 365
    sget v6, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_shapeAppearance:I
    invoke-virtual { v5, v6 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v6
    if-eqz v6, :L1
  .line 366
    sget v6, Lcom/google/android/material/R$attr;->bottomSheetStyle:I
    sget v7, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->DEF_STYLE_RES:I
  .line 367
    invoke-static { p1, p2, v6, v7 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p2
  .line 368
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p2
    iput-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shapeAppearanceModelDefault:Lcom/google/android/material/shape/ShapeAppearanceModel;
  :L1
  .line 370
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->createMaterialShapeDrawableIfNeeded(Landroid/content/Context;)V
  .line 371
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->createShapeValueAnimator()V
  .line 373
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_android_elevation:I
    invoke-virtual { v5, p2, v4 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p2
    iput p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->elevation:F
  .line 375
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_android_maxWidth:I
    invoke-virtual { v5, p2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p2
    if-eqz p2, :L2
  .line 376
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_android_maxWidth:I
  .line 377
    invoke-virtual { v5, p2, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
  .line 376
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setMaxWidth(I)V
  :L2
  .line 381
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_android_maxHeight:I
    invoke-virtual { v5, p2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p2
    if-eqz p2, :L3
  .line 382
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_android_maxHeight:I
  .line 383
    invoke-virtual { v5, p2, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
  .line 382
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setMaxHeight(I)V
  :L3
  .line 387
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_peekHeight:I
    invoke-virtual { v5, p2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object p2
    if-eqz p2, :L4
  .line 388
    iget v4, p2, Landroid/util/TypedValue;->data:I
    if-ne v4, v2, :L4
  .line 389
    iget p2, p2, Landroid/util/TypedValue;->data:I
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setPeekHeight(I)V
    goto :L5
  :L4
  .line 391
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_peekHeight:I
  .line 392
    invoke-virtual { v5, p2, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
  .line 391
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setPeekHeight(I)V
  :L5
  .line 395
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_hideable:I
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setHideable(Z)V
  .line 396
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_gestureInsetBottomIgnored:I
  .line 397
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
  .line 396
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setGestureInsetBottomIgnored(Z)V
  .line 398
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_fitToContents:I
  .line 399
    invoke-virtual { v5, p2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
  .line 398
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setFitToContents(Z)V
  .line 400
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_skipCollapsed:I
  .line 401
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
  .line 400
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setSkipCollapsed(Z)V
  .line 402
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_draggable:I
    invoke-virtual { v5, p2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setDraggable(Z)V
  .line 403
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_draggableOnNestedScroll:I
  .line 404
    invoke-virtual { v5, p2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
  .line 403
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setDraggableOnNestedScroll(Z)V
  .line 406
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_saveFlags:I
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setSaveFlags(I)V
  .line 407
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_halfExpandedRatio:I
  .line 408
    invoke-virtual { v5, p2, v3 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p2
  .line 407
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setHalfExpandedRatio(F)V
  .line 410
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_expandedOffset:I
    invoke-virtual { v5, p2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object p2
    if-eqz p2, :L6
  .line 411
    iget v2, p2, Landroid/util/TypedValue;->type:I
    const/16 v3, 16
    if-ne v2, v3, :L6
  .line 412
    iget p2, p2, Landroid/util/TypedValue;->data:I
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setExpandedOffset(I)V
    goto :L7
  :L6
  .line 414
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_expandedOffset:I
  .line 415
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
  .line 414
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setExpandedOffset(I)V
  :L7
  .line 419
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_behavior_significantVelocityThreshold:I
    const/16 v2, 500
  .line 420
    invoke-virtual { v5, p2, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
  .line 419
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setSignificantVelocityThreshold(I)V
  .line 425
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_paddingBottomSystemWindowInsets:I
  .line 426
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingBottomSystemWindowInsets:Z
  .line 427
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_paddingLeftSystemWindowInsets:I
  .line 428
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingLeftSystemWindowInsets:Z
  .line 429
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_paddingRightSystemWindowInsets:I
  .line 430
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingRightSystemWindowInsets:Z
  .line 433
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_paddingTopSystemWindowInsets:I
  .line 434
    invoke-virtual { v5, p2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingTopSystemWindowInsets:Z
  .line 435
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_marginLeftSystemWindowInsets:I
  .line 436
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginLeftSystemWindowInsets:Z
  .line 437
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_marginRightSystemWindowInsets:I
  .line 438
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginRightSystemWindowInsets:Z
  .line 439
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_marginTopSystemWindowInsets:I
  .line 440
    invoke-virtual { v5, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginTopSystemWindowInsets:Z
  .line 441
    sget p2, Lcom/google/android/material/R$styleable;->BottomSheetBehavior_Layout_shouldRemoveExpandedCorners:I
  .line 442
    invoke-virtual { v5, p2, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldRemoveExpandedCorners:Z
  .line 444
    invoke-virtual { v5 }, Landroid/content/res/TypedArray;->recycle()V
  .line 445
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object p1
  .line 446
    invoke-virtual { p1 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result p1
    int-to-float p1, p1
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maximumVelocity:F
    return-void
.end method

.method static synthetic access$100(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Landroid/view/View;IZ)V
  .registers 4
  .line 100
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->startSettling(Landroid/view/View;IZ)V
    return-void
.end method

.method static synthetic access$1000(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginTopSystemWindowInsets:Z
    return p0
.end method

.method static synthetic access$1102(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;I)I
  .registers 2
  .line 100
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->gestureInsetBottom:I
    return p1
.end method

.method static synthetic access$1200(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V
  .registers 2
  .line 100
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updatePeekHeight(Z)V
    return-void
.end method

.method static synthetic access$1300(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
    return p0
.end method

.method static synthetic access$1400(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    return p0
.end method

.method static synthetic access$1500(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)I
  .registers 1
  .line 100
    iget p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->significantVelocityThreshold:I
    return p0
.end method

.method static synthetic access$1600(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->canBeHiddenByDragging()Z
    move-result p0
    return p0
.end method

.method static synthetic access$1900(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)I
  .registers 1
  .line 100
    iget p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I
    return p0
.end method

.method static synthetic access$200(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 1
  .line 100
    iget-object p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    return-object p0
.end method

.method static synthetic access$2000(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->skipCollapsed:Z
    return p0
.end method

.method static synthetic access$302(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;I)I
  .registers 2
  .line 100
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->insetTop:I
    return p1
.end method

.method static synthetic access$400(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingBottomSystemWindowInsets:Z
    return p0
.end method

.method static synthetic access$500(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)I
  .registers 1
  .line 100
    iget p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->insetBottom:I
    return p0
.end method

.method static synthetic access$502(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;I)I
  .registers 2
  .line 100
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->insetBottom:I
    return p1
.end method

.method static synthetic access$600(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingLeftSystemWindowInsets:Z
    return p0
.end method

.method static synthetic access$700(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingRightSystemWindowInsets:Z
    return p0
.end method

.method static synthetic access$800(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginLeftSystemWindowInsets:Z
    return p0
.end method

.method static synthetic access$900(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginRightSystemWindowInsets:Z
    return p0
.end method

.method private addAccessibilityActionForState(Landroid/view/View;II)I
  .registers 5
  .line 2460
    invoke-virtual { p1 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p2
  .line 2461
    invoke-direct { p0, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->createAccessibilityViewCommandForState(I)Landroidx/core/view/accessibility/AccessibilityViewCommand;
    move-result-object p3
  .line 2458
    invoke-static { p1, p2, p3 }, Landroidx/core/view/ViewCompat;->addAccessibilityAction(Landroid/view/View;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)I
    move-result p1
    return p1
.end method

.method private calculateCollapsedOffset()V
  .registers 3
  .line 1579
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculatePeekHeight()I
    move-result v0
  .line 1581
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz v1, :L0
  .line 1582
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    sub-int/2addr v1, v0
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContentsOffset:I
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    goto :L1
  :L0
  .line 1584
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    sub-int/2addr v1, v0
    iput v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
  :L1
    return-void
.end method

.method private calculateCornerInterpolation(FLandroid/view/RoundedCorner;)F
  .registers 5
    const/4 v0, 0
    if-eqz p2, :L0
  .line 1529
    invoke-virtual { p2 }, Landroid/view/RoundedCorner;->getRadius()I
    move-result p2
    int-to-float p2, p2
    cmpl-float v1, p2, v0
    if-lez v1, :L0
    cmpl-float v1, p1, v0
    if-lez v1, :L0
    div-float/2addr p2, p1
    return p2
  :L0
    return v0
.end method

.method private calculateHalfExpandedOffset()V
  .registers 4
  .line 1589
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    int-to-float v0, v0
    const/high16 v1, 16256
    iget v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedRatio:F
    sub-float/2addr v1, v2
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    return-void
.end method

.method private calculateInterpolationWithCornersRemoved()F
  .registers 5
  .line 1501
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
  .line 1503
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 31
    if-lt v0, v1, :L0
  .line 1505
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 1507
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isAtTopOfScreen()Z
    move-result v1
    if-eqz v1, :L0
  .line 1508
    invoke-virtual { v0 }, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object v0
    if-eqz v0, :L0
  .line 1510
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1512
    invoke-virtual { v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getTopLeftCornerResolvedSize()F
    move-result v1
    const/4 v2, 0
  .line 1513
    invoke-virtual { v0, v2 }, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;
    move-result-object v2
  .line 1511
    invoke-direct { p0, v1, v2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateCornerInterpolation(FLandroid/view/RoundedCorner;)F
    move-result v1
  .line 1514
    iget-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1516
    invoke-virtual { v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getTopRightCornerResolvedSize()F
    move-result v2
    const/4 v3, 1
  .line 1517
    invoke-virtual { v0, v3 }, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;
    move-result-object v0
  .line 1515
    invoke-direct { p0, v2, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateCornerInterpolation(FLandroid/view/RoundedCorner;)F
    move-result v0
  .line 1518
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private calculatePeekHeight()I
  .registers 4
  .line 1566
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightAuto:Z
    if-eqz v0, :L0
  .line 1567
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightMin:I
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    iget v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentWidth:I
    mul-int/lit8 v2, v2, 9
    div-int/lit8 v2, v2, 16
    sub-int/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1568
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->childHeight:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->insetBottom:I
    add-int/2addr v0, v1
    return v0
  :L0
  .line 1572
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->gestureInsetBottomIgnored:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingBottomSystemWindowInsets:Z
    if-nez v0, :L1
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->gestureInsetBottom:I
    if-lez v0, :L1
  .line 1573
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I
    iget v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightGestureInsetBuffer:I
    add-int/2addr v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
  :L1
  .line 1575
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->insetBottom:I
    add-int/2addr v0, v1
    return v0
.end method

.method private calculateSlideOffsetWithTop(I)F
  .registers 4
  .line 1594
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    if-gt p1, v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result v1
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 1596
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int p1, v0, p1
    int-to-float p1, p1
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
    goto :L2
  :L1
  .line 1595
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int p1, v0, p1
    int-to-float p1, p1
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    sub-int/2addr v1, v0
    int-to-float v0, v1
  :L2
    div-float/2addr p1, v0
    return p1
.end method

.method private canBeHiddenByDragging()Z
  .registers 2
  .line 2129
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isHideable()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isHideableWhenDragging()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private clearAccessibilityAction(Landroid/view/View;I)V
  .registers 5
    if-nez p1, :L0
    return-void
  :L0
    const/high16 v0, 8
  .line 2439
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
    const/high16 v0, 4
  .line 2440
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
    const/high16 v0, 16
  .line 2441
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
  .line 2443
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandHalfwayActionIds:Landroid/util/SparseIntArray;
    const/4 v1, -1
    invoke-virtual { v0, p2, v1 }, Landroid/util/SparseIntArray;->get(II)I
    move-result v0
    if-eq v0, v1, :L1
  .line 2445
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
  .line 2446
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandHalfwayActionIds:Landroid/util/SparseIntArray;
    invoke-virtual { p1, p2 }, Landroid/util/SparseIntArray;->delete(I)V
  :L1
    return-void
.end method

.method private createAccessibilityViewCommandForState(I)Landroidx/core/view/accessibility/AccessibilityViewCommand;
  .registers 3
  .line 2465
    new-instance v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$6;
    invoke-direct { v0, p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$6;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;I)V
    return-object v0
.end method

.method private createMaterialShapeDrawableIfNeeded(Landroid/content/Context;)V
  .registers 5
  .line 1733
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shapeAppearanceModelDefault:Lcom/google/android/material/shape/ShapeAppearanceModel;
    if-nez v0, :L0
    return-void
  :L0
  .line 1737
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shapeAppearanceModelDefault:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1738
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->initializeElevationOverlay(Landroid/content/Context;)V
  .line 1740
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->backgroundTint:Landroid/content/res/ColorStateList;
    if-eqz v0, :L1
  .line 1741
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
    goto :L2
  :L1
  .line 1744
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 1745
    invoke-virtual { p1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object p1
    const v1, 16842801
    const/4 v2, 1
    invoke-virtual { p1, v1, v0, v2 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
  .line 1746
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v0, v0, Landroid/util/TypedValue;->data:I
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTint(I)V
  :L2
    return-void
.end method

.method private createShapeValueAnimator()V
  .registers 4
  .line 1755
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateInterpolationWithCornersRemoved()F
    move-result v0
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    aput v0, v1, v2
    const/high16 v0, 16256
    const/4 v2, 1
    aput v0, v1, v2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 500
  .line 1756
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1757
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$3;
    invoke-direct { v1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$3;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-void
.end method

.method public static from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Landroid/view/View;",
      ">(TV;)",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "TV;>;"
    }
  .end annotation
  .registers 2
  .line 2286
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p0
  .line 2287
    instance-of v0, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v0, :L1
  .line 2290
    check-cast p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 2291
    invoke-virtual { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    move-result-object p0
  .line 2292
    instance-of v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz v0, :L0
  .line 2295
    check-cast p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    return-object p0
  :L0
  .line 2293
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "The view is not associated with BottomSheetBehavior"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L1
  .line 2288
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "The view is not a child of CoordinatorLayout"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private getChildMeasureSpec(IIII)I
  .registers 5
  .line 526
    invoke-static { p1, p2, p4 }, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result p1
    const/4 p2, -1
    if-ne p3, p2, :L0
    return p1
  :L0
  .line 530
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result p2
  .line 531
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
    const/high16 p4, 16384
    if-eq p2, p4, :L3
    if-nez p1, :L1
    goto :L2
  :L1
  .line 539
    invoke-static { p1, p3 }, Ljava/lang/Math;->min(II)I
    move-result p3
  :L2
    const/high16 p1, -32768
  .line 538
    invoke-static { p3, p1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
    return p1
  :L3
  .line 534
    invoke-static { p1, p3 }, Ljava/lang/Math;->min(II)I
    move-result p1
    invoke-static { p1, p4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
    return p1
.end method

.method private getTopOffsetForState(I)I
  .registers 5
    const/4 v0, 3
    if-eq p1, v0, :L3
    const/4 v0, 4
    if-eq p1, v0, :L2
    const/4 v0, 5
    if-eq p1, v0, :L1
    const/4 v0, 6
    if-ne p1, v0, :L0
  .line 1890
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    return p1
  :L0
  .line 1896
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid state to get top offset: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 1892
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    return p1
  :L2
  .line 1886
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    return p1
  :L3
  .line 1888
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result p1
    return p1
.end method

.method private getYVelocity()F
  .registers 4
  .line 1859
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    const/16 v1, 1000
  .line 1862
    iget v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maximumVelocity:F
    invoke-virtual { v0, v1, v2 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 1863
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->activePointerId:I
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v0
    return v0
.end method

.method private isAtTopOfScreen()Z
  .registers 4
  .line 1552
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    const/4 v1, 0
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 2
  .line 1555
    new-array v0, v0, [I
  .line 1556
    iget-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 v2, 1
  .line 1557
    aget v0, v0, v2
    if-nez v0, :L1
    move v1, v2
  :L1
    return v1
.end method

.method private isExpandedAndShouldRemoveCorners()Z
  .registers 3
  .line 1562
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v1, 3
    if-ne v0, v1, :L1
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldRemoveExpandedCorners:Z
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isAtTopOfScreen()Z
    move-result v0
    if-eqz v0, :L1
  :L0
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method private isLayouting(Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)Z"
    }
  .end annotation
  .registers 3
  .line 1382
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L0
  .line 1383
    invoke-interface { v0 }, Landroid/view/ViewParent;->isLayoutRequested()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private isTouchingDragHandle(Landroidx/coordinatorlayout/widget/CoordinatorLayout;II)Z
  .registers 5
  .line 1546
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dragHandleViewRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L2
  .line 1548
    invoke-virtual { p1, v0, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->isPointInChildBounds(Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 1
    goto :L3
  :L2
    const/4 p1, 0
  :L3
    return p1
.end method

.method private isTouchingScrollingChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;II)Z
  .registers 5
  .line 1539
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L2
  .line 1541
    invoke-virtual { p1, v0, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->isPointInChildBounds(Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 1
    goto :L3
  :L2
    const/4 p1, 0
  :L3
    return p1
.end method

.method private replaceAccessibilityActionForState(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;I)V
  .registers 5
    const/4 v0, 0
  .line 2453
    invoke-direct { p0, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->createAccessibilityViewCommandForState(I)Landroidx/core/view/accessibility/AccessibilityViewCommand;
    move-result-object p3
  .line 2452
    invoke-static { p1, p2, v0, p3 }, Landroidx/core/view/ViewCompat;->replaceAccessibilityAction(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V
    return-void
.end method

.method private reset()V
  .registers 2
    const/4 v0, -1
  .line 1600
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->activePointerId:I
  .line 1601
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
  .line 1602
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 1603
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
    const/4 v0, 0
  .line 1604
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
  :L0
    return-void
.end method

.method private restoreOptionalState(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;)V
  .registers 5
  .line 1609
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    if-nez v0, :L0
    return-void
  :L0
    const/4 v1, -1
    if-eq v0, v1, :L1
    const/4 v2, 1
    and-int/2addr v0, v2
    if-ne v0, v2, :L2
  :L1
  .line 1613
    iget v0, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->peekHeight:I
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I
  :L2
  .line 1615
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    if-eq v0, v1, :L3
    const/4 v2, 2
    and-int/2addr v0, v2
    if-ne v0, v2, :L4
  :L3
  .line 1617
    iget-boolean v0, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->fitToContents:Z
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
  :L4
  .line 1619
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    if-eq v0, v1, :L5
    const/4 v2, 4
    and-int/2addr v0, v2
    if-ne v0, v2, :L6
  :L5
  .line 1620
    iget-boolean v0, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->hideable:Z
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
  :L6
  .line 1622
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    if-eq v0, v1, :L7
    const/16 v1, 8
    and-int/2addr v0, v1
    if-ne v0, v1, :L8
  :L7
  .line 1624
    iget-boolean p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->skipCollapsed:Z
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->skipCollapsed:Z
  :L8
    return-void
.end method

.method private runAfterLayout(Landroid/view/View;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 1374
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isLayouting(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1375
    invoke-virtual { p1, p2 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto :L1
  :L0
  .line 1377
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
  :L1
    return-void
.end method

.method private setWindowInsetsListener(Landroid/view/View;)V
  .registers 4
  .line 1772
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
  .line 1773
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isGestureInsetBottomIgnored()Z
    move-result v0
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightAuto:Z
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 1776
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingBottomSystemWindowInsets:Z
    if-nez v1, :L2
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingLeftSystemWindowInsets:Z
    if-nez v1, :L2
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingRightSystemWindowInsets:Z
    if-nez v1, :L2
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginLeftSystemWindowInsets:Z
    if-nez v1, :L2
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginRightSystemWindowInsets:Z
    if-nez v1, :L2
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->marginTopSystemWindowInsets:Z
    if-nez v1, :L2
    if-nez v0, :L2
    return-void
  :L2
  .line 1785
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$4;
    invoke-direct { v1, p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$4;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V
    invoke-static { p1, v1 }, Lcom/google/android/material/internal/ViewUtils;->doOnApplyWindowInsets(Landroid/view/View;Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
    return-void
.end method

.method private shouldHandleDraggingWithHelper()Z
  .registers 3
  .line 1729
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
    const/4 v1, 1
    if-nez v0, :L1
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method private startSettling(Landroid/view/View;IZ)V
  .registers 6
  .line 1867
    invoke-direct { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getTopOffsetForState(I)I
    move-result v0
  .line 1868
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-eqz v1, :L2
    if-eqz p3, :L0
  .line 1871
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p1
    invoke-virtual { v1, p1, v0 }, Landroidx/customview/widget/ViewDragHelper;->settleCapturedViewAt(II)Z
    move-result p1
    if-eqz p1, :L2
    goto :L1
  :L0
  .line 1872
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p3
    invoke-virtual { v1, p1, p3, v0 }, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L2
  :L1
    const/4 p1, 2
  .line 1874
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
    const/4 p1, 1
  .line 1876
    invoke-direct { p0, p2, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateDrawableForTargetState(IZ)V
  .line 1877
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->stateSettlingTracker:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$StateSettlingTracker;->continueSettlingToState(I)V
    goto :L3
  :L2
  .line 1879
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
  :L3
    return-void
.end method

.method private updateAccessibilityActions()V
  .registers 3
  .line 2378
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
  .line 2379
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateAccessibilityActions(Landroid/view/View;I)V
  :L0
  .line 2381
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->accessibilityDelegateViewRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L1
  .line 2383
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    const/4 v1, 1
  .line 2382
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateAccessibilityActions(Landroid/view/View;I)V
  :L1
    return-void
.end method

.method private updateAccessibilityActions(Landroid/view/View;I)V
  .registers 6
    if-nez p1, :L0
    return-void
  :L0
  .line 2391
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->clearAccessibilityAction(Landroid/view/View;I)V
  .line 2393
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    const/4 v1, 6
    if-nez v0, :L1
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    if-eq v0, v1, :L1
  .line 2394
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandHalfwayActionIds:Landroid/util/SparseIntArray;
    sget v2, Lcom/google/android/material/R$string;->bottomsheet_action_expand_halfway:I
  .line 2396
    invoke-direct { p0, p1, v2, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->addAccessibilityActionForState(Landroid/view/View;II)I
    move-result v2
  .line 2394
    invoke-virtual { v0, p2, v2 }, Landroid/util/SparseIntArray;->put(II)V
  :L1
  .line 2400
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eqz p2, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isHideableWhenDragging()Z
    move-result p2
    if-eqz p2, :L2
    iget p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v0, 5
    if-eq p2, v0, :L2
  .line 2401
    sget-object p2, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_DISMISS:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->replaceAccessibilityActionForState(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;I)V
  :L2
  .line 2405
    iget p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v0, 4
    const/4 v2, 3
    if-eq p2, v2, :L6
    if-eq p2, v0, :L4
    if-eq p2, v1, :L3
    goto :L8
  :L3
  .line 2415
    sget-object p2, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_COLLAPSE:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->replaceAccessibilityActionForState(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;I)V
  .line 2417
    sget-object p2, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_EXPAND:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { p0, p1, p2, v2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->replaceAccessibilityActionForState(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;I)V
    goto :L8
  :L4
  .line 2423
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz p2, :L5
    move v1, v2
  :L5
  .line 2424
    sget-object p2, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_EXPAND:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { p0, p1, p2, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->replaceAccessibilityActionForState(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;I)V
    goto :L8
  :L6
  .line 2408
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz p2, :L7
    move v1, v0
  :L7
  .line 2409
    sget-object p2, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_COLLAPSE:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-direct { p0, p1, p2, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->replaceAccessibilityActionForState(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;I)V
  :L8
    return-void
.end method

.method private updateDrawableForTargetState(IZ)V
  .registers 6
    const/4 v0, 2
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1477
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isExpandedAndShouldRemoveCorners()Z
    move-result p1
  .line 1478
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandedCornersRemoved:Z
    if-eq v1, p1, :L7
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-nez v1, :L1
    goto :L7
  :L1
  .line 1481
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandedCornersRemoved:Z
    const/high16 v1, 16256
    if-eqz p2, :L4
  .line 1482
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    if-eqz p2, :L4
  .line 1483
    invoke-virtual { p2 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p2
    if-eqz p2, :L2
  .line 1484
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->reverse()V
    goto :L7
  :L2
  .line 1486
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { p2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getInterpolation()F
    move-result p2
    if-eqz p1, :L3
  .line 1487
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateInterpolationWithCornersRemoved()F
    move-result v1
  :L3
  .line 1488
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    new-array v0, v0, [F
    const/4 v2, 0
    aput p2, v0, v2
    const/4 p2, 1
    aput v1, v0, p2
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  .line 1489
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    goto :L7
  :L4
  .line 1492
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    if-eqz p1, :L5
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p1
    if-eqz p1, :L5
  .line 1493
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L5
  .line 1495
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1496
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandedCornersRemoved:Z
    if-eqz p2, :L6
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateInterpolationWithCornersRemoved()F
    move-result v1
  :L6
  .line 1495
    invoke-virtual { p1, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setInterpolation(F)V
  :L7
    return-void
.end method

.method private updateImportantForAccessibility(Z)V
  .registers 8
  .line 2311
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    return-void
  :L0
  .line 2315
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 2316
    instance-of v1, v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    if-nez v1, :L1
    return-void
  :L1
  .line 2320
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
  .line 2321
    invoke-virtual { v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildCount()I
    move-result v1
    if-eqz p1, :L3
  .line 2323
    iget-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    if-nez v2, :L2
  .line 2324
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2, v1 }, Ljava/util/HashMap;-><init>(I)V
    iput-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    goto :L3
  :L2
    return-void
  :L3
    const/4 v2, 0
  :L4
    if-ge v2, v1, :L8
  .line 2332
    invoke-virtual { v0, v2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 2333
    iget-object v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v4 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v4
    if-ne v3, v4, :L5
    goto :L7
  :L5
    if-eqz p1, :L6
  .line 2339
    iget-object v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    invoke-virtual { v3 }, Landroid/view/View;->getImportantForAccessibility()I
    move-result v5
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface { v4, v3, v5 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 2340
    iget-boolean v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibilityOnSiblings:Z
    if-eqz v4, :L7
    const/4 v4, 4
  .line 2341
    invoke-virtual { v3, v4 }, Landroid/view/View;->setImportantForAccessibility(I)V
    goto :L7
  :L6
  .line 2344
    iget-boolean v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibilityOnSiblings:Z
    if-eqz v4, :L7
    iget-object v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    if-eqz v4, :L7
  .line 2346
    invoke-interface { v4, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L7
  .line 2348
    iget-object v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    invoke-interface { v4, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/view/View;->setImportantForAccessibility(I)V
  :L7
    add-int/lit8 v2, v2, 1
    goto :L4
  :L8
    if-nez p1, :L9
    const/4 p1, 0
  .line 2354
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->importantForAccessibilityMap:Ljava/util/Map;
    goto :L10
  :L9
  .line 2355
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibilityOnSiblings:Z
    if-eqz p1, :L10
  .line 2358
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/View;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/view/View;->sendAccessibilityEvent(I)V
  :L10
    return-void
.end method

.method private updatePeekHeight(Z)V
  .registers 4
  .line 1029
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L1
  .line 1030
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateCollapsedOffset()V
  .line 1031
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v1, 4
    if-ne v0, v1, :L1
  .line 1032
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    if-eqz v0, :L1
    if-eqz p1, :L0
  .line 1035
    invoke-virtual { p0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
    goto :L1
  :L0
  .line 1037
    invoke-virtual { v0 }, Landroid/view/View;->requestLayout()V
  :L1
    return-void
.end method

.method public addBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
  .registers 3
  .line 1316
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 1317
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method public calculateSlideOffset()F
  .registers 2
  .line 1133
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 1137
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateSlideOffsetWithTop(I)F
    move-result v0
    return v0
  :L1
    const/high16 v0, -16512
    return v0
.end method

.method public cancelBackProgress()V
  .registers 2
  .line 1693
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    if-nez v0, :L0
    return-void
  :L0
  .line 1696
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;->cancelBackProgress()V
    return-void
.end method

.method public disableShapeAnimations()V
  .registers 2
    const/4 v0, 0
  .line 2083
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->interpolatorAnimator:Landroid/animation/ValueAnimator;
    return-void
.end method

.method dispatchOnSlide(I)V
  .registers 5
  .line 2058
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    if-eqz v0, :L1
  .line 2059
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-nez v1, :L1
  .line 2060
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateSlideOffsetWithTop(I)F
    move-result p1
    const/4 v1, 0
  :L0
  .line 2061
    iget-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :L1
  .line 2062
    iget-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
    invoke-virtual { v2, v0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;->onSlide(Landroid/view/View;F)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method findScrollingChild(Landroid/view/View;)Landroid/view/View;
  .registers 6
  .line 1708
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 1711
    invoke-virtual { p1 }, Landroid/view/View;->isNestedScrollingEnabled()Z
    move-result v0
    if-eqz v0, :L1
    return-object p1
  :L1
  .line 1714
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :L4
  .line 1715
    check-cast p1, Landroid/view/ViewGroup;
  .line 1716
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v2, 0
  :L2
    if-ge v2, v0, :L4
  .line 1717
    invoke-virtual { p1, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { p0, v3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->findScrollingChild(Landroid/view/View;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :L3
    return-object v3
  :L3
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
    return-object v1
.end method

.method getBackHelper()Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
  .registers 2
  .line 1702
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    return-object v0
.end method

.method public getExpandedOffset()I
  .registers 3
  .line 1117
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz v0, :L0
  .line 1118
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContentsOffset:I
    goto :L3
  :L0
  .line 1119
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandedOffset:I
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingTopSystemWindowInsets:Z
    if-eqz v1, :L1
    const/4 v1, 0
    goto :L2
  :L1
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->insetTop:I
  :L2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L3
    return v0
.end method

.method public getHalfExpandedRatio()F
  .registers 2
  .line 1088
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedRatio:F
    return v0
.end method

.method public getHideFriction()F
  .registers 2
  .line 1285
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideFriction:F
    return v0
.end method

.method public getLastStableState()I
  .registers 2
  .line 2167
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastStableState:I
    return v0
.end method

.method getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 2
  .line 1751
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    return-object v0
.end method

.method public getMaxHeight()I
  .registers 2
  .line 984
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxHeight:I
    return v0
.end method

.method public getMaxWidth()I
  .registers 2
  .line 961
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxWidth:I
    return v0
.end method

.method public getPeekHeight()I
  .registers 2
  .line 1053
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightAuto:Z
    if-eqz v0, :L0
    const/4 v0, -1
    goto :L1
  :L0
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I
  :L1
    return v0
.end method

.method getPeekHeightMin()I
  .registers 2
  .line 2069
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightMin:I
    return v0
.end method

.method public getSaveFlags()I
  .registers 2
  .line 1263
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    return v0
.end method

.method public getSignificantVelocityThreshold()I
  .registers 2
  .line 1241
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->significantVelocityThreshold:I
    return v0
.end method

.method public getSkipCollapsed()Z
  .registers 2
  .line 1188
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->skipCollapsed:Z
    return v0
.end method

.method public getState()I
  .registers 2
  .line 1434
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    return v0
.end method

.method public handleBackInvoked()V
  .registers 5
  .line 1662
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    if-nez v0, :L0
    return-void
  :L0
  .line 1665
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;->onHandleBackInvoked()Landroidx/activity/BackEventCompat;
    move-result-object v0
    const/4 v1, 4
    if-eqz v0, :L4
  .line 1666
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 34
    if-ge v2, v3, :L1
    goto :L4
  :L1
  .line 1671
    iget-boolean v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eqz v2, :L2
  .line 1672
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    new-instance v2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$2;
    invoke-direct { v2, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$2;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    invoke-virtual { v1, v0, v2 }, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;->finishBackProgressNotPersistent(Landroidx/activity/BackEventCompat;Landroid/animation/Animator$AnimatorListener;)V
    goto :L3
  :L2
  .line 1685
    iget-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    const/4 v3, 0
    invoke-virtual { v2, v0, v3 }, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;->finishBackProgressPersistent(Landroidx/activity/BackEventCompat;Landroid/animation/Animator$AnimatorListener;)V
  .line 1687
    invoke-virtual { p0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
  :L3
    return-void
  :L4
  .line 1668
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eqz v0, :L5
    const/4 v1, 5
  :L5
    invoke-virtual { p0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
    return-void
.end method

.method public isDraggable()Z
  .registers 2
  .line 1203
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
    return v0
.end method

.method public isDraggableOnNestedScroll()Z
  .registers 2
  .line 1219
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScroll:Z
    return v0
.end method

.method public isFitToContents()Z
  .registers 2
  .line 912
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    return v0
.end method

.method public isGestureInsetBottomIgnored()Z
  .registers 2
  .line 1403
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->gestureInsetBottomIgnored:Z
    return v0
.end method

.method public isHideable()Z
  .registers 2
  .line 1164
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    return v0
.end method

.method public isHideableWhenDragging()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public isNestedScrollingCheckEnabled()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public isShouldRemoveExpandedCorners()Z
  .registers 2
  .line 1423
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldRemoveExpandedCorners:Z
    return v0
.end method

.method public onAttachedToLayoutParams(Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;)V
  .registers 2
  .line 474
    invoke-super { p0, p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onAttachedToLayoutParams(Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;)V
    const/4 p1, 0
  .line 477
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
  .line 478
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
  .line 479
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    return-void
.end method

.method public onDetachedFromLayoutParams()V
  .registers 2
  .line 484
    invoke-super { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onDetachedFromLayoutParams()V
    const/4 v0, 0
  .line 486
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
  .line 487
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
  .line 488
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    return-void
.end method

.method public onInterceptTouchEvent(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/MotionEvent;",
      ")Z"
    }
  .end annotation
  .registers 12
  .line 623
    invoke-virtual { p2 }, Landroid/view/View;->isShown()Z
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L13
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
    if-nez v0, :L0
    goto/16 :L13
  :L0
  .line 627
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L1
  .line 630
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->reset()V
  :L1
  .line 632
    iget-object v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-nez v3, :L2
  .line 633
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v3
    iput-object v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
  :L2
  .line 635
    iget-object v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v3, p3 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
    const/4 v3, 2
    const/4 v4, -1
    if-eqz v0, :L4
    if-eq v0, v2, :L3
    const/4 p2, 3
    if-eq v0, p2, :L3
    goto :L8
  :L3
  .line 639
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->touchingScrollingChild:Z
  .line 640
    iput v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->activePointerId:I
  .line 642
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
    if-eqz p2, :L8
  .line 643
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
    return v1
  :L4
  .line 648
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getX()F
    move-result v5
    float-to-int v5, v5
  .line 649
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result v6
    float-to-int v6, v6
    iput v6, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
  .line 652
    iget v7, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    if-eq v7, v3, :L5
  .line 653
    invoke-direct { p0, p1, v5, v6 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isTouchingScrollingChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;II)Z
    move-result v6
    if-eqz v6, :L5
  .line 654
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v6
    invoke-virtual { p3, v6 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v6
    iput v6, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->activePointerId:I
  .line 655
    iget v6, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
    invoke-direct { p0, p1, v5, v6 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isTouchingDragHandle(Landroidx/coordinatorlayout/widget/CoordinatorLayout;II)Z
    move-result v6
    if-nez v6, :L5
  .line 656
    iput-boolean v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->touchingScrollingChild:Z
  :L5
  .line 660
    iget v6, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->activePointerId:I
    if-ne v6, v4, :L6
    iget v6, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
  .line 662
    invoke-virtual { p1, p2, v5, v6 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->isPointInChildBounds(Landroid/view/View;II)Z
    move-result p2
    if-nez p2, :L6
    move p2, v2
    goto :L7
  :L6
    move p2, v1
  :L7
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
  :L8
  .line 666
    iget-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
    if-nez p2, :L9
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-eqz p2, :L9
  .line 668
    invoke-virtual { p2, p3 }, Landroidx/customview/widget/ViewDragHelper;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p2
    if-eqz p2, :L9
    return v2
  :L9
  .line 674
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    if-eqz p2, :L10
    invoke-virtual { p2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/view/View;
    goto :L11
  :L10
    const/4 p2, 0
  :L11
    if-ne v0, v3, :L12
    if-eqz p2, :L12
  .line 675
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
    if-nez v0, :L12
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    if-eq v0, v2, :L12
  .line 679
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    float-to-int v3, v3
    invoke-virtual { p1, p2, v0, v3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->isPointInChildBounds(Landroid/view/View;II)Z
    move-result p1
    if-nez p1, :L12
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-eqz p1, :L12
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
    if-eq p1, v4, :L12
    int-to-float p1, p1
  .line 682
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result p2
    sub-float/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    iget-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p2 }, Landroidx/customview/widget/ViewDragHelper;->getTouchSlop()I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L12
    move v1, v2
  :L12
    return v1
  :L13
  .line 624
    iput-boolean v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
    return v1
.end method

.method public onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;I)Z"
    }
  .end annotation
  .registers 8
  .line 547
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getFitsSystemWindows()Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    invoke-virtual { p2 }, Landroid/view/View;->getFitsSystemWindows()Z
    move-result v0
    if-nez v0, :L0
  .line 548
    invoke-virtual { p2, v1 }, Landroid/view/View;->setFitsSystemWindows(Z)V
  :L0
  .line 551
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-nez v0, :L4
  .line 554
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v2, Lcom/google/android/material/R$dimen;->design_bottom_sheet_peek_height_min:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightMin:I
  .line 555
    invoke-direct { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setWindowInsetsListener(Landroid/view/View;)V
  .line 556
    new-instance v0, Lcom/google/android/material/bottomsheet/InsetsAnimationCallback;
    invoke-direct { v0, p2 }, Lcom/google/android/material/bottomsheet/InsetsAnimationCallback;-><init>(Landroid/view/View;)V
    invoke-static { p2, v0 }, Landroidx/core/view/ViewCompat;->setWindowInsetsAnimationCallback(Landroid/view/View;Landroidx/core/view/WindowInsetsAnimationCompat$Callback;)V
  .line 557
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p2 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
  .line 558
    new-instance v0, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    invoke-direct { v0, p2 }, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
  .line 561
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L2
  .line 562
    invoke-virtual { p2, v0 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 564
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->materialShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->elevation:F
    const/high16 v3, -16512
    cmpl-float v3, v2, v3
    if-nez v3, :L1
    invoke-virtual { p2 }, Landroid/view/View;->getElevation()F
    move-result v2
  :L1
    invoke-virtual { v0, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setElevation(F)V
    goto :L3
  :L2
  .line 565
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->backgroundTint:Landroid/content/res/ColorStateList;
    if-eqz v0, :L3
  .line 566
    invoke-static { p2, v0 }, Landroidx/core/view/ViewCompat;->setBackgroundTintList(Landroid/view/View;Landroid/content/res/ColorStateList;)V
  :L3
  .line 568
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateAccessibilityActions()V
  .line 569
    invoke-virtual { p2 }, Landroid/view/View;->getImportantForAccessibility()I
    move-result v0
    if-nez v0, :L4
  .line 570
    invoke-virtual { p2, v1 }, Landroid/view/View;->setImportantForAccessibility(I)V
  :L4
  .line 573
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-nez v0, :L5
  .line 574
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    invoke-static { p1, v0 }, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;Landroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
  :L5
  .line 577
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result v0
  .line 579
    invoke-virtual { p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onLayoutChild(Landroid/view/View;I)V
  .line 581
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getWidth()I
    move-result p3
    iput p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentWidth:I
  .line 582
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getHeight()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
  .line 583
    invoke-virtual { p2 }, Landroid/view/View;->getHeight()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->childHeight:I
  .line 584
    iget p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    sub-int p1, p3, p1
    iget v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->insetTop:I
    if-ge p1, v2, :L11
  .line 585
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->paddingTopSystemWindowInsets:Z
    const/4 v3, -1
    if-eqz p1, :L8
  .line 588
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxHeight:I
    if-ne p1, v3, :L6
    goto :L7
  :L6
    invoke-static { p3, p1 }, Ljava/lang/Math;->min(II)I
    move-result p3
  :L7
    iput p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->childHeight:I
    goto :L11
  :L8
    sub-int/2addr p3, v2
  .line 592
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxHeight:I
    if-ne p1, v3, :L9
    goto :L10
  :L9
    invoke-static { p3, p1 }, Ljava/lang/Math;->min(II)I
    move-result p3
  :L10
    iput p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->childHeight:I
  :L11
  .line 595
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    iget p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->childHeight:I
    sub-int/2addr p1, p3
    const/4 p3, 0
    invoke-static { p3, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContentsOffset:I
  .line 596
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateHalfExpandedOffset()V
  .line 597
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateCollapsedOffset()V
  .line 599
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v2, 3
    if-ne p1, v2, :L12
  .line 600
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result p1
    invoke-static { p2, p1 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
    goto :L17
  :L12
    const/4 v2, 6
    if-ne p1, v2, :L13
  .line 602
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    invoke-static { p2, p1 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
    goto :L17
  :L13
  .line 603
    iget-boolean v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eqz v2, :L14
    const/4 v2, 5
    if-ne p1, v2, :L14
  .line 604
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->parentHeight:I
    invoke-static { p2, p1 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
    goto :L17
  :L14
    const/4 v2, 4
    if-ne p1, v2, :L15
  .line 606
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    invoke-static { p2, p1 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
    goto :L17
  :L15
    if-eq p1, v1, :L16
    const/4 v2, 2
    if-ne p1, v2, :L17
  :L16
  .line 608
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p1
    sub-int/2addr v0, p1
    invoke-static { p2, v0 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
  :L17
  .line 610
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    invoke-direct { p0, p1, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateDrawableForTargetState(IZ)V
  .line 612
    new-instance p1, Ljava/lang/ref/WeakReference;
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->findScrollingChild(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
  :L18
  .line 614
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-ge p3, p1, :L19
  .line 615
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { p1, p3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;->onLayout(Landroid/view/View;)V
    add-int/lit8 p3, p3, 1
    goto :L18
  :L19
    return v1
.end method

.method public onMeasureChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIII)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;IIII)Z"
    }
  .end annotation
  .registers 10
  .line 499
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 503
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getPaddingLeft()I
    move-result v1
  .line 504
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v1, v2
    add-int/2addr v1, p4
    iget p4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxWidth:I
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
  .line 501
    invoke-direct { p0, p3, v1, p4, v2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getChildMeasureSpec(IIII)I
    move-result p3
  .line 513
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getPaddingTop()I
    move-result p4
  .line 514
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getPaddingBottom()I
    move-result p1
    add-int/2addr p4, p1
    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr p4, p1
    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr p4, p1
    add-int/2addr p4, p6
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxHeight:I
    iget p6, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I
  .line 511
    invoke-direct { p0, p5, p4, p1, p6 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getChildMeasureSpec(IIII)I
    move-result p1
  .line 520
    invoke-virtual { p2, p3, p1 }, Landroid/view/View;->measure(II)V
    const/4 p1, 1
    return p1
.end method

.method public onNestedPreFling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;FF)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "FF)Z"
    }
  .end annotation
  .registers 9
  .line 897
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isNestedScrollingCheckEnabled()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L2
  .line 898
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-ne p3, v0, :L2
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v2, 3
    if-eq v0, v2, :L0
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScrollLastDragIgnored:Z
    if-eqz v0, :L1
  :L0
  .line 900
    invoke-super/range { p0 .. p5 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onNestedPreFling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;FF)Z
    move-result p1
    if-eqz p1, :L2
  :L1
    const/4 v1, 1
  :L2
    return v1
.end method

.method public onNestedPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "II[II)V"
    }
  .end annotation
  .registers 11
    const/4 p1, 1
    if-ne p7, p1, :L0
    return-void
  :L0
  .line 742
    iget-object p4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    if-eqz p4, :L1
    invoke-virtual { p4 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Landroid/view/View;
    goto :L2
  :L1
    const/4 p4, 0
  :L2
  .line 743
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isNestedScrollingCheckEnabled()Z
    move-result p7
    if-eqz p7, :L3
    if-eq p3, p4, :L3
    return-void
  :L3
  .line 746
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p7
    sub-int v0, p7, p5
    if-lez p5, :L7
  .line 749
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrolled:Z
    if-nez v1, :L4
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScroll:Z
    if-nez v1, :L4
    if-ne p3, p4, :L4
  .line 752
    invoke-virtual { p3, p1 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result p3
    if-eqz p3, :L4
  .line 754
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScrollLastDragIgnored:Z
    return-void
  :L4
  .line 757
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result p3
    if-ge v0, p3, :L5
  .line 758
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result p3
    sub-int/2addr p7, p3
    aput p7, p6, p1
    neg-int p3, p7
  .line 759
    invoke-static { p2, p3 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
    const/4 p3, 3
  .line 760
    invoke-virtual { p0, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
    goto :L12
  :L5
  .line 762
    iget-boolean p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
    if-nez p3, :L6
    return-void
  :L6
  .line 767
    aput p5, p6, p1
    neg-int p3, p5
  .line 768
    invoke-static { p2, p3 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
  .line 769
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
    goto :L12
  :L7
    if-gez p5, :L12
    const/4 v1, -1
  .line 772
    invoke-virtual { p3, v1 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result v1
  .line 773
    iget-boolean v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrolled:Z
    if-nez v2, :L8
    iget-boolean v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScroll:Z
    if-nez v2, :L8
    if-ne p3, p4, :L8
    if-eqz v1, :L8
  .line 775
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScrollLastDragIgnored:Z
    return-void
  :L8
    if-nez v1, :L12
  .line 779
    iget p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    if-le v0, p3, :L10
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->canBeHiddenByDragging()Z
    move-result p3
    if-eqz p3, :L9
    goto :L10
  :L9
  .line 789
    iget p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int/2addr p7, p3
    aput p7, p6, p1
    neg-int p3, p7
  .line 790
    invoke-static { p2, p3 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
    const/4 p3, 4
  .line 791
    invoke-virtual { p0, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
    goto :L12
  :L10
  .line 780
    iget-boolean p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
    if-nez p3, :L11
    return-void
  :L11
  .line 785
    aput p5, p6, p1
    neg-int p3, p5
  .line 786
    invoke-static { p2, p3 }, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V
  .line 787
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
  :L12
  .line 795
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dispatchOnSlide(I)V
  .line 796
    iput p5, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastNestedScrollDy:I
  .line 797
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrolled:Z
    const/4 p1, 0
  .line 798
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScrollLastDragIgnored:Z
    return-void
.end method

.method public onNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;IIIII[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "IIIII[I)V"
    }
  .end annotation
  .registers 10
    return-void
.end method

.method public onRestoreInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/os/Parcelable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/os/Parcelable;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 458
    check-cast p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;
  .line 459
    invoke-virtual { p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, p1, p2, v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onRestoreInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/os/Parcelable;)V
  .line 461
    invoke-direct { p0, p3 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->restoreOptionalState(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;)V
  .line 463
    iget p1, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->state:I
    const/4 p2, 1
    if-eq p1, p2, :L1
    iget p1, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->state:I
    const/4 p2, 2
    if-ne p1, p2, :L0
    goto :L1
  :L0
  .line 467
    iget p1, p3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;->state:I
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
  .line 468
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastStableState:I
    goto :L2
  :L1
    const/4 p1, 4
  .line 464
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
  .line 465
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastStableState:I
  :L2
    return-void
.end method

.method public onSaveInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Landroid/os/Parcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;)",
      "Landroid/os/Parcelable;"
    }
  .end annotation
  .registers 4
  .line 452
    new-instance v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;
    invoke-super { p0, p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onSaveInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Landroid/os/Parcelable;
    move-result-object p1
    invoke-direct { v0, p1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$SavedState;-><init>(Landroid/os/Parcelable;Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    return-object v0
.end method

.method public onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;II)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "Landroid/view/View;",
      "II)Z"
    }
  .end annotation
  .registers 7
    const/4 p1, 0
  .line 724
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastNestedScrollDy:I
  .line 725
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrolled:Z
    and-int/lit8 p2, p5, 2
    if-eqz p2, :L0
    const/4 p1, 1
  :L0
    return p1
.end method

.method public onStopNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "I)V"
    }
  .end annotation
  .registers 7
  .line 807
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p1
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getExpandedOffset()I
    move-result p4
    const/4 v0, 3
    if-ne p1, p4, :L0
  .line 808
    invoke-virtual { p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
    return-void
  :L0
  .line 811
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isNestedScrollingCheckEnabled()Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L1
  .line 813
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    if-ne p3, p1, :L1
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrolled:Z
    if-nez p1, :L2
  :L1
    return-void
  :L2
  .line 818
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastNestedScrollDy:I
    const/4 p3, 6
    if-lez p1, :L4
  .line 819
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz p1, :L3
    goto/16 :L13
  :L3
  .line 822
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p1
  .line 823
    iget p4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    if-le p1, p4, :L13
    goto/16 :L12
  :L4
  .line 829
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eqz p1, :L5
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getYVelocity()F
    move-result p1
    invoke-virtual { p0, p2, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldHide(Landroid/view/View;F)Z
    move-result p1
    if-eqz p1, :L5
    const/4 v0, 5
    goto :L13
  :L5
  .line 831
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastNestedScrollDy:I
    const/4 p4, 4
    if-nez p1, :L9
  .line 832
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p1
  .line 833
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz v1, :L6
  .line 834
    iget p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContentsOffset:I
    sub-int p3, p1, p3
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p3
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int/2addr p1, v1
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    if-ge p3, p1, :L10
    goto :L13
  :L6
  .line 840
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    if-ge p1, v1, :L8
  .line 841
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int v1, p1, v1
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    if-ge p1, v1, :L7
    goto :L13
  :L7
  .line 844
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldSkipHalfExpandedStateWhenDragging()Z
    move-result p1
    if-eqz p1, :L12
    goto :L10
  :L8
    sub-int v0, p1, v1
  .line 851
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int/2addr p1, v1
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    if-ge v0, p1, :L10
    goto :L12
  :L9
  .line 859
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz p1, :L11
  :L10
    move v0, p4
    goto :L13
  :L11
  .line 863
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p1
  .line 864
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedOffset:I
    sub-int v0, p1, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    sub-int/2addr p1, v1
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    if-ge v0, p1, :L10
  :L12
    move v0, p3
  :L13
    const/4 p1, 0
  .line 871
    invoke-direct { p0, p2, v0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->startSettling(Landroid/view/View;IZ)V
  .line 872
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->nestedScrolled:Z
    return-void
.end method

.method public onTouchEvent(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/MotionEvent;",
      ")Z"
    }
  .end annotation
  .registers 6
  .line 688
    invoke-virtual { p2 }, Landroid/view/View;->isShown()Z
    move-result p1
    if-nez p1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 691
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result p1
  .line 692
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v1, 1
    if-ne v0, v1, :L1
    if-nez p1, :L1
    return v1
  :L1
  .line 695
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldHandleDraggingWithHelper()Z
    move-result v0
    if-eqz v0, :L2
  .line 696
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0, p3 }, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V
  :L2
    if-nez p1, :L3
  .line 700
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->reset()V
  :L3
  .line 702
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L4
  .line 703
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
  :L4
  .line 705
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p3 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 708
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldHandleDraggingWithHelper()Z
    move-result v0
    if-eqz v0, :L5
    const/4 v0, 2
    if-ne p1, v0, :L5
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
    if-nez p1, :L5
  .line 709
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->initialY:I
    int-to-float p1, p1
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    sub-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0 }, Landroidx/customview/widget/ViewDragHelper;->getTouchSlop()I
    move-result v0
    int-to-float v0, v0
    cmpl-float p1, p1, v0
    if-lez p1, :L5
  .line 710
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
    invoke-virtual { p3, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result p3
    invoke-virtual { p1, p2, p3 }, Landroidx/customview/widget/ViewDragHelper;->captureChildView(Landroid/view/View;I)V
  :L5
  .line 713
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->ignoreEvents:Z
    xor-int/2addr p1, v1
    return p1
.end method

.method public removeBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
  .registers 3
  .line 1327
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method setAccessibilityDelegateView(Landroid/view/View;)V
  .registers 4
    const/4 v0, 1
    if-nez p1, :L0
  .line 2367
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->accessibilityDelegateViewRef:Ljava/lang/ref/WeakReference;
    if-eqz v1, :L0
  .line 2369
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/View;
  .line 2368
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->clearAccessibilityAction(Landroid/view/View;I)V
    const/4 p1, 0
  .line 2370
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->accessibilityDelegateViewRef:Ljava/lang/ref/WeakReference;
    return-void
  :L0
  .line 2373
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->accessibilityDelegateViewRef:Ljava/lang/ref/WeakReference;
  .line 2374
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateAccessibilityActions(Landroid/view/View;I)V
    return-void
.end method

.method public setBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 1297
    const-string v0, "BottomSheetBehavior"
    const-string v1, "BottomSheetBehavior now supports multiple callbacks. `setBottomSheetCallback()` removes all existing callbacks, including ones set internally by library authors, which may result in unintended behavior. This may change in the future. Please use `addBottomSheetCallback()` and `removeBottomSheetCallback()` instead to set your own callbacks."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1304
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    if-eqz p1, :L0
  .line 1306
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method setDragHandleView(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
  .registers 3
    if-eqz p1, :L0
  .line 2363
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->dragHandleViewRef:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public setDraggable(Z)V
  .registers 2
  .line 1199
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggable:Z
    return-void
.end method

.method public setDraggableOnNestedScroll(Z)V
  .registers 2
  .line 1215
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->draggableOnNestedScroll:Z
    return-void
.end method

.method public setExpandedOffset(I)V
  .registers 3
    if-ltz p1, :L0
  .line 1105
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->expandedOffset:I
  .line 1106
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateDrawableForTargetState(IZ)V
    return-void
  :L0
  .line 1103
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "offset must be greater than or equal to 0"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setFitToContents(Z)V
  .registers 3
  .line 923
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 926
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
  .line 930
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L1
  .line 931
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateCollapsedOffset()V
  :L1
  .line 934
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz p1, :L2
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v0, 6
    if-ne p1, v0, :L2
    const/4 p1, 3
    goto :L3
  :L2
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
  :L3
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
  .line 936
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateDrawableForTargetState(IZ)V
  .line 937
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateAccessibilityActions()V
    return-void
.end method

.method public setGestureInsetBottomIgnored(Z)V
  .registers 2
  .line 1396
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->gestureInsetBottomIgnored:Z
    return-void
.end method

.method public setHalfExpandedRatio(F)V
  .registers 3
    const/4 v0, 0
    cmpg-float v0, p1, v0
    if-lez v0, :L1
    const/high16 v0, 16256
    cmpl-float v0, p1, v0
    if-gez v0, :L1
  .line 1072
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->halfExpandedRatio:F
  .line 1075
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L0
  .line 1076
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculateHalfExpandedOffset()V
  :L0
    return-void
  :L1
  .line 1070
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "ratio must be a float value between 0 and 1"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setHideFriction(F)V
  .registers 2
  .line 1274
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideFriction:F
    return-void
.end method

.method public setHideable(Z)V
  .registers 3
  .line 1147
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eq v0, p1, :L1
  .line 1148
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-nez p1, :L0
  .line 1149
    iget p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v0, 5
    if-ne p1, v0, :L0
    const/4 p1, 4
  .line 1151
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
  :L0
  .line 1153
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateAccessibilityActions()V
  :L1
    return-void
.end method

.method public setHideableInternal(Z)V
  .registers 2
  .line 2154
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    return-void
.end method

.method public setMaxHeight(I)V
  .registers 2
  .line 973
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxHeight:I
    return-void
.end method

.method public setMaxWidth(I)V
  .registers 2
  .line 950
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->maxWidth:I
    return-void
.end method

.method public setPeekHeight(I)V
  .registers 3
    const/4 v0, 0
  .line 996
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setPeekHeight(IZ)V
    return-void
.end method

.method public final setPeekHeight(IZ)V
  .registers 4
    const/4 v0, -1
    if-ne p1, v0, :L0
  .line 1012
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightAuto:Z
    if-nez p1, :L3
    const/4 p1, 1
  .line 1013
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightAuto:Z
    goto :L2
  :L0
  .line 1016
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightAuto:Z
    if-nez v0, :L1
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I
    if-eq v0, p1, :L3
  :L1
    const/4 v0, 0
  .line 1017
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeightAuto:Z
  .line 1018
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->peekHeight:I
  :L2
  .line 1024
    invoke-direct { p0, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updatePeekHeight(Z)V
  :L3
    return-void
.end method

.method public setSaveFlags(I)V
  .registers 2
  .line 1253
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->saveFlags:I
    return-void
.end method

.method public setShouldRemoveExpandedCorners(Z)V
  .registers 3
  .line 1413
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldRemoveExpandedCorners:Z
    if-eq v0, p1, :L0
  .line 1414
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->shouldRemoveExpandedCorners:Z
  .line 1415
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I
    move-result p1
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateDrawableForTargetState(IZ)V
  :L0
    return-void
.end method

.method public setSignificantVelocityThreshold(I)V
  .registers 2
  .line 1231
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->significantVelocityThreshold:I
    return-void
.end method

.method public setSkipCollapsed(Z)V
  .registers 2
  .line 1176
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->skipCollapsed:Z
    return-void
.end method

.method public setState(I)V
  .registers 6
    const/4 v0, 1
    if-eq p1, v0, :L7
    const/4 v1, 2
    if-ne p1, v1, :L0
    goto :L7
  :L0
  .line 1344
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-nez v0, :L1
    const/4 v0, 5
    if-ne p1, v0, :L1
  .line 1345
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Cannot set state: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "BottomSheetBehavior"
    invoke-static { v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L1
    const/4 v0, 6
    if-ne p1, v0, :L2
  .line 1349
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContents:Z
    if-eqz v0, :L2
  .line 1351
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getTopOffsetForState(I)I
    move-result v0
    iget v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->fitToContentsOffset:I
    if-gt v0, v1, :L2
    const/4 v0, 3
    goto :L3
  :L2
    move v0, p1
  :L3
  .line 1357
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-eqz v1, :L5
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    if-nez v1, :L4
    goto :L5
  :L4
  .line 1361
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/View;
  .line 1362
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$1;
    invoke-direct { v1, p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$1;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Landroid/view/View;I)V
    invoke-direct { p0, p1, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->runAfterLayout(Landroid/view/View;Ljava/lang/Runnable;)V
    goto :L6
  :L5
  .line 1359
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setStateInternal(I)V
  :L6
    return-void
  :L7
  .line 1339
    new-instance v1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "STATE_"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    if-ne p1, v0, :L8
  .line 1341
    const-string p1, "DRAGGING"
    goto :L9
  :L8
    const-string p1, "SETTLING"
  :L9
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " should not be set externally."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method setStateInternal(I)V
  .registers 9
  .line 1438
    iget v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 1441
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->state:I
    const/4 v0, 5
    const/4 v1, 6
    const/4 v2, 3
    const/4 v3, 4
    if-eq p1, v3, :L1
    if-eq p1, v2, :L1
    if-eq p1, v1, :L1
  .line 1442
    iget-boolean v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideable:Z
    if-eqz v4, :L2
    if-ne p1, v0, :L2
  :L1
  .line 1446
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->lastStableState:I
  :L2
  .line 1449
    iget-object v4, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->viewRef:Ljava/lang/ref/WeakReference;
    if-nez v4, :L3
    return-void
  :L3
  .line 1453
    invoke-virtual { v4 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/view/View;
    if-nez v4, :L4
    return-void
  :L4
    const/4 v5, 0
    const/4 v6, 1
    if-ne p1, v2, :L5
  .line 1459
    invoke-direct { p0, v6 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibility(Z)V
    goto :L7
  :L5
    if-eq p1, v1, :L6
    if-eq p1, v0, :L6
    if-ne p1, v3, :L7
  :L6
  .line 1461
    invoke-direct { p0, v5 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibility(Z)V
  :L7
  .line 1464
    invoke-direct { p0, p1, v6 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateDrawableForTargetState(IZ)V
  :L8
  .line 1465
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v5, v0, :L9
  .line 1466
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->callbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
    invoke-virtual { v0, v4, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;->onStateChanged(Landroid/view/View;I)V
    add-int/lit8 v5, v5, 1
    goto :L8
  :L9
  .line 1468
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateAccessibilityActions()V
    return-void
.end method

.method public setUpdateImportantForAccessibilityOnSiblings(Z)V
  .registers 2
  .line 2307
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->updateImportantForAccessibilityOnSiblings:Z
    return-void
.end method

.method public shouldExpandOnUpwardDrag(JF)Z
  .registers 4
    const/4 p1, 0
    return p1
.end method

.method shouldHide(Landroid/view/View;F)Z
  .registers 7
  .line 1629
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->skipCollapsed:Z
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
  .line 1632
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isHideableWhenDragging()Z
    move-result v0
    const/4 v2, 0
    if-nez v0, :L1
    return v2
  :L1
  .line 1635
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v0
    iget v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    if-ge v0, v3, :L2
    return v2
  :L2
  .line 1639
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->calculatePeekHeight()I
    move-result v0
  .line 1640
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    int-to-float p1, p1
    iget v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->hideFriction:F
    mul-float/2addr p2, v3
    add-float/2addr p1, p2
  .line 1641
    iget p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->collapsedOffset:I
    int-to-float p2, p2
    sub-float/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    int-to-float p2, v0
    div-float/2addr p1, p2
    const/high16 p2, 16128
    cmpl-float p1, p1, p2
    if-lez p1, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
.end method

.method public shouldSkipHalfExpandedStateWhenDragging()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public shouldSkipSmoothAnimation()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public startBackProgress(Landroidx/activity/BackEventCompat;)V
  .registers 3
  .line 1646
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    if-nez v0, :L0
    return-void
  :L0
  .line 1649
    invoke-virtual { v0, p1 }, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;->startBackProgress(Landroidx/activity/BackEventCompat;)V
    return-void
.end method

.method public updateBackProgress(Landroidx/activity/BackEventCompat;)V
  .registers 3
  .line 1654
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->bottomContainerBackHelper:Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;
    if-nez v0, :L0
    return-void
  :L0
  .line 1657
    invoke-virtual { v0, p1 }, Lcom/google/android/material/motion/MaterialBottomContainerBackHelper;->updateBackProgress(Landroidx/activity/BackEventCompat;)V
    return-void
.end method
