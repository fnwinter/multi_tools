.class public Lcom/google/android/material/button/MaterialButtonToggleGroup;
.super Lcom/google/android/material/button/MaterialButtonGroup;
.source "MaterialButtonToggleGroup.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener;
  }
.end annotation

.field private final static DEF_STYLE_RES:I = 0

.field private final static LOG_TAG:Ljava/lang/String; = "MButtonToggleGroup"

.field private checkedIds:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final defaultCheckId:I

.field private final onButtonCheckedListeners:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet<",
      "Lcom/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener;",
      ">;"
    }
  .end annotation
.end field

.field private selectionRequired:Z

.field private singleSelection:Z

.field private skipCheckedStateTracker:Z

.method static constructor <clinit>()V
  .registers 1
  .line 141
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_MaterialButtonToggleGroup:I
    sput v0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->DEF_STYLE_RES:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 154
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 158
    sget v0, Lcom/google/android/material/R$attr;->materialButtonToggleGroupStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 10
  .line 163
    sget v4, Lcom/google/android/material/button/MaterialButtonToggleGroup;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/button/MaterialButtonGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 143
    new-instance p1, Ljava/util/LinkedHashSet;
    invoke-direct { p1 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->onButtonCheckedListeners:Ljava/util/LinkedHashSet;
    const/4 p1, 0
  .line 146
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->skipCheckedStateTracker:Z
  .line 151
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkedIds:Ljava/util/Set;
  .line 165
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 166
    sget-object v2, Lcom/google/android/material/R$styleable;->MaterialButtonToggleGroup:[I
    new-array v5, p1, [I
    move-object v1, p2
    move v3, p3
  .line 167
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 170
    sget p3, Lcom/google/android/material/R$styleable;->MaterialButtonToggleGroup_singleSelection:I
  .line 171
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p3
  .line 170
    invoke-virtual { p0, p3 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->setSingleSelection(Z)V
  .line 172
    sget p3, Lcom/google/android/material/R$styleable;->MaterialButtonToggleGroup_checkedButton:I
    const/4 v0, -1
  .line 173
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->defaultCheckId:I
  .line 174
    sget p3, Lcom/google/android/material/R$styleable;->MaterialButtonToggleGroup_selectionRequired:I
  .line 175
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->selectionRequired:Z
  .line 178
    iget-object p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->innerCornerSize:Lcom/google/android/material/shape/StateListCornerSize;
    if-nez p1, :L0
  .line 179
    new-instance p1, Lcom/google/android/material/shape/AbsoluteCornerSize;
    const/4 p3, 0
    invoke-direct { p1, p3 }, Lcom/google/android/material/shape/AbsoluteCornerSize;-><init>(F)V
    invoke-static { p1 }, Lcom/google/android/material/shape/StateListCornerSize;->create(Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/StateListCornerSize;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->innerCornerSize:Lcom/google/android/material/shape/StateListCornerSize;
  :L0
  .line 182
    sget p1, Lcom/google/android/material/R$styleable;->MaterialButtonToggleGroup_android_enabled:I
    const/4 p3, 1
    invoke-virtual { p2, p1, p3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->setEnabled(Z)V
  .line 183
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 185
    invoke-virtual { p0, p3 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->setImportantForAccessibility(I)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/button/MaterialButtonToggleGroup;Landroid/view/View;)I
  .registers 2
  .line 123
    invoke-direct { p0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getIndexWithinVisibleButtons(Landroid/view/View;)I
    move-result p0
    return p0
.end method

.method private checkInternal(IZ)V
  .registers 5
    const/4 v0, -1
    if-ne p1, v0, :L0
  .line 473
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Button ID is not valid: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "MButtonToggleGroup"
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 476
    new-instance v0, Ljava/util/HashSet;
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkedIds:Ljava/util/Set;
    invoke-direct { v0, v1 }, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    if-eqz p2, :L2
  .line 477
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
  .line 478
    iget-boolean p2, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->singleSelection:Z
    if-eqz p2, :L1
    invoke-interface { v0 }, Ljava/util/Set;->isEmpty()Z
    move-result p2
    if-nez p2, :L1
  .line 479
    invoke-interface { v0 }, Ljava/util/Set;->clear()V
  :L1
  .line 481
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    goto :L4
  :L2
    if-nez p2, :L5
  .line 482
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { v0, p2 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L5
  .line 484
    iget-boolean p2, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->selectionRequired:Z
    if-eqz p2, :L3
    invoke-interface { v0 }, Ljava/util/Set;->size()I
    move-result p2
    const/4 v1, 1
    if-le p2, v1, :L4
  :L3
  .line 485
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
  :L4
  .line 491
    invoke-direct { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->updateCheckedIds(Ljava/util/Set;)V
  :L5
    return-void
.end method

.method private dispatchOnButtonChecked(IZ)V
  .registers 5
  .line 508
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->onButtonCheckedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener;
  .line 509
    invoke-interface { v1, p0, p1, p2 }, Lcom/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener;->onButtonChecked(Lcom/google/android/material/button/MaterialButtonToggleGroup;IZ)V
    goto :L0
  :L1
    return-void
.end method

.method private getChildrenA11yClassName()Ljava/lang/String;
  .registers 2
  .line 398
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->singleSelection:Z
    if-eqz v0, :L0
    const-class v0, Landroid/widget/RadioButton;
    goto :L1
  :L0
    const-class v0, Landroid/widget/ToggleButton;
  :L1
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private getIndexWithinVisibleButtons(Landroid/view/View;)I
  .registers 6
  .line 456
    instance-of v0, p1, Lcom/google/android/material/button/MaterialButton;
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
    const/4 v0, 0
    move v2, v0
  :L1
  .line 460
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildCount()I
    move-result v3
    if-ge v0, v3, :L4
  .line 461
    invoke-virtual { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    if-ne v3, p1, :L2
    return v2
  :L2
  .line 464
    invoke-virtual { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    instance-of v3, v3, Lcom/google/android/material/button/MaterialButton;
    if-eqz v3, :L3
    invoke-direct { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->isChildVisible(I)Z
    move-result v3
    if-eqz v3, :L3
    add-int/lit8 v2, v2, 1
  :L3
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
    return v1
.end method

.method private getVisibleButtonCount()I
  .registers 4
    const/4 v0, 0
    move v1, v0
  :L0
  .line 447
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L2
  .line 448
    invoke-virtual { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    instance-of v2, v2, Lcom/google/android/material/button/MaterialButton;
    if-eqz v2, :L1
    invoke-direct { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->isChildVisible(I)Z
    move-result v2
    if-eqz v2, :L1
    add-int/lit8 v1, v1, 1
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return v1
.end method

.method private isChildVisible(I)Z
  .registers 3
  .line 441
    invoke-virtual { p0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildAt(I)Landroid/view/View;
    move-result-object p1
  .line 442
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result p1
    const/16 v0, 8
    if-eq p1, v0, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private setCheckedStateForView(IZ)V
  .registers 4
  .line 432
    invoke-virtual { p0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->findViewById(I)Landroid/view/View;
    move-result-object p1
  .line 433
    instance-of v0, p1, Lcom/google/android/material/button/MaterialButton;
    if-eqz v0, :L0
    const/4 v0, 1
  .line 434
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->skipCheckedStateTracker:Z
  .line 435
    check-cast p1, Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V
    const/4 p1, 0
  .line 436
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->skipCheckedStateTracker:Z
  :L0
    return-void
.end method

.method private setupButtonChild(Lcom/google/android/material/button/MaterialButton;)V
  .registers 4
    const/4 v0, 1
  .line 521
    invoke-virtual { p1, v0 }, Lcom/google/android/material/button/MaterialButton;->setMaxLines(I)V
  .line 522
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { p1, v1 }, Lcom/google/android/material/button/MaterialButton;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 523
    invoke-virtual { p1, v0 }, Lcom/google/android/material/button/MaterialButton;->setCheckable(Z)V
  .line 524
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildrenA11yClassName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/button/MaterialButton;->setA11yClassName(Ljava/lang/String;)V
    return-void
.end method

.method private updateCheckedIds(Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 495
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkedIds:Ljava/util/Set;
  .line 496
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1, p1 }, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    iput-object v1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkedIds:Ljava/util/Set;
    const/4 v1, 0
  :L0
  .line 497
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildCount()I
    move-result v2
    if-ge v1, v2, :L2
  .line 498
    invoke-virtual { p0, v1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildButton(I)Lcom/google/android/material/button/MaterialButton;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/android/material/button/MaterialButton;->getId()I
    move-result v2
  .line 499
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { p1, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    invoke-direct { p0, v2, v3 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->setCheckedStateForView(IZ)V
  .line 500
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { p1, v4 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-eq v3, v4, :L1
  .line 501
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { p1, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    invoke-direct { p0, v2, v3 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->dispatchOnButtonChecked(IZ)V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 504
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->invalidate()V
    return-void
.end method

.method private updateChildrenA11yClassName()V
  .registers 4
  .line 390
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildrenA11yClassName()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
  :L0
  .line 391
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildCount()I
    move-result v2
    if-ge v1, v2, :L1
  .line 392
    invoke-virtual { p0, v1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildButton(I)Lcom/google/android/material/button/MaterialButton;
    move-result-object v2
    invoke-virtual { v2, v0 }, Lcom/google/android/material/button/MaterialButton;->setA11yClassName(Ljava/lang/String;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public addOnButtonCheckedListener(Lcom/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener;)V
  .registers 3
  .line 345
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->onButtonCheckedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 5
  .line 202
    instance-of v0, p1, Lcom/google/android/material/button/MaterialButton;
    if-nez v0, :L0
  .line 203
    const-string p1, "MButtonToggleGroup"
    const-string p2, "Child views must be of type MaterialButton."
    invoke-static { p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 207
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/button/MaterialButtonGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 208
    check-cast p1, Lcom/google/android/material/button/MaterialButton;
  .line 211
    invoke-direct { p0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->setupButtonChild(Lcom/google/android/material/button/MaterialButton;)V
  .line 214
    invoke-virtual { p1 }, Lcom/google/android/material/button/MaterialButton;->getId()I
    move-result p2
    invoke-virtual { p1 }, Lcom/google/android/material/button/MaterialButton;->isChecked()Z
    move-result p3
    invoke-direct { p0, p2, p3 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkInternal(IZ)V
  .line 216
    new-instance p2, Lcom/google/android/material/button/MaterialButtonToggleGroup$1;
    invoke-direct { p2, p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup$1;-><init>(Lcom/google/android/material/button/MaterialButtonToggleGroup;)V
    invoke-static { p1, p2 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    return-void
.end method

.method public check(I)V
  .registers 3
    const/4 v0, 1
  .line 262
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkInternal(IZ)V
    return-void
.end method

.method public clearChecked()V
  .registers 2
  .line 288
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    invoke-direct { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->updateCheckedIds(Ljava/util/Set;)V
    return-void
.end method

.method public clearOnButtonCheckedListeners()V
  .registers 2
  .line 360
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->onButtonCheckedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->clear()V
    return-void
.end method

.method public getCheckedButtonId()I
  .registers 2
  .line 307
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->singleSelection:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkedIds:Ljava/util/Set;
    invoke-interface { v0 }, Ljava/util/Set;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkedIds:Ljava/util/Set;
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, -1
  :L1
    return v0
.end method

.method public getCheckedButtonIds()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 324
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0
  :L0
  .line 325
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildCount()I
    move-result v2
    if-ge v1, v2, :L2
  .line 326
    invoke-virtual { p0, v1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getChildButton(I)Lcom/google/android/material/button/MaterialButton;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/android/material/button/MaterialButton;->getId()I
    move-result v2
  .line 327
    iget-object v3, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkedIds:Ljava/util/Set;
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { v3, v4 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L1
  .line 328
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-object v0
.end method

.method public isSelectionRequired()Z
  .registers 2
  .line 416
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->selectionRequired:Z
    return v0
.end method

.method public isSingleSelection()Z
  .registers 2
  .line 370
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->singleSelection:Z
    return v0
.end method

.method onButtonCheckedStateChanged(Lcom/google/android/material/button/MaterialButton;Z)V
  .registers 4
  .line 529
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->skipCheckedStateTracker:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 532
    invoke-virtual { p1 }, Lcom/google/android/material/button/MaterialButton;->getId()I
    move-result p1
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkInternal(IZ)V
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .line 190
    invoke-super { p0 }, Lcom/google/android/material/button/MaterialButtonGroup;->onFinishInflate()V
  .line 191
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->defaultCheckId:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 192
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->updateCheckedIds(Ljava/util/Set;)V
  :L0
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 6
  .line 237
    invoke-super { p0, p1 }, Lcom/google/android/material/button/MaterialButtonGroup;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 238
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->wrap(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object p1
  .line 242
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getVisibleButtonCount()I
    move-result v0
  .line 244
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->isSingleSelection()Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L0
    move v1, v2
    goto :L1
  :L0
    const/4 v1, 2
  :L1
    const/4 v3, 0
  .line 240
    invoke-static { v2, v0, v3, v1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;->obtain(IIZI)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;
    move-result-object v0
  .line 239
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionInfo(Ljava/lang/Object;)V
    return-void
.end method

.method public removeOnButtonCheckedListener(Lcom/google/android/material/button/MaterialButtonToggleGroup$OnButtonCheckedListener;)V
  .registers 3
  .line 355
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->onButtonCheckedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public setSelectionRequired(Z)V
  .registers 2
  .line 407
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->selectionRequired:Z
    return-void
.end method

.method public setSingleSelection(I)V
  .registers 3
  .line 428
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->setSingleSelection(Z)V
    return-void
.end method

.method public setSingleSelection(Z)V
  .registers 3
  .line 382
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->singleSelection:Z
    if-eq v0, p1, :L0
  .line 383
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->singleSelection:Z
  .line 384
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->clearChecked()V
  :L0
  .line 386
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->updateChildrenA11yClassName()V
    return-void
.end method

.method public uncheck(I)V
  .registers 3
    const/4 v0, 0
  .line 275
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/button/MaterialButtonToggleGroup;->checkInternal(IZ)V
    return-void
.end method
