.class public Lcom/google/android/material/chip/ChipGroup;
.super Lcom/google/android/material/internal/FlowLayout;
.source "ChipGroup.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;,
    Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;,
    Lcom/google/android/material/chip/ChipGroup$LayoutParams;,
    Lcom/google/android/material/chip/ChipGroup$OnCheckedChangeListener;
  }
.end annotation

.field private final static DEF_STYLE_RES:I

.field private final checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/internal/CheckableGroup<",
      "Lcom/google/android/material/chip/Chip;",
      ">;"
    }
  .end annotation
.end field

.field private chipSpacingHorizontal:I

.field private chipSpacingVertical:I

.field private final defaultCheckedId:I

.field private onCheckedStateChangeListener:Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;

.field private final passThroughListener:Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;

.method static constructor <clinit>()V
  .registers 1
  .line 117
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_ChipGroup:I
    sput v0, Lcom/google/android/material/chip/ChipGroup;->DEF_STYLE_RES:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 132
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/chip/ChipGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 136
    sget v0, Lcom/google/android/material/R$attr;->chipGroupStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/chip/ChipGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 12
  .line 140
    sget v4, Lcom/google/android/material/chip/ChipGroup;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/internal/FlowLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 124
    new-instance p1, Lcom/google/android/material/internal/CheckableGroup;
    invoke-direct { p1 }, Lcom/google/android/material/internal/CheckableGroup;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
  .line 127
    new-instance v6, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;
    const/4 v0, 0
    invoke-direct { v6, p0, v0 }, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;-><init>(Lcom/google/android/material/chip/ChipGroup;Lcom/google/android/material/chip/ChipGroup$1;)V
    iput-object v6, p0, Lcom/google/android/material/chip/ChipGroup;->passThroughListener:Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;
  .line 142
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 144
    sget-object v2, Lcom/google/android/material/R$styleable;->ChipGroup:[I
    const/4 v7, 0
    new-array v5, v7, [I
    move-object v1, p2
    move v3, p3
  .line 145
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 148
    sget p3, Lcom/google/android/material/R$styleable;->ChipGroup_chipSpacing:I
    invoke-virtual { p2, p3, v7 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p3
  .line 149
    sget v0, Lcom/google/android/material/R$styleable;->ChipGroup_chipSpacingHorizontal:I
  .line 150
    invoke-virtual { p2, v0, p3 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
  .line 149
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/ChipGroup;->setChipSpacingHorizontal(I)V
  .line 151
    sget v0, Lcom/google/android/material/R$styleable;->ChipGroup_chipSpacingVertical:I
  .line 152
    invoke-virtual { p2, v0, p3 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p3
  .line 151
    invoke-virtual { p0, p3 }, Lcom/google/android/material/chip/ChipGroup;->setChipSpacingVertical(I)V
  .line 153
    sget p3, Lcom/google/android/material/R$styleable;->ChipGroup_singleLine:I
    invoke-virtual { p2, p3, v7 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p3
    invoke-virtual { p0, p3 }, Lcom/google/android/material/chip/ChipGroup;->setSingleLine(Z)V
  .line 154
    sget p3, Lcom/google/android/material/R$styleable;->ChipGroup_singleSelection:I
    invoke-virtual { p2, p3, v7 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p3
    invoke-virtual { p0, p3 }, Lcom/google/android/material/chip/ChipGroup;->setSingleSelection(Z)V
  .line 155
    sget p3, Lcom/google/android/material/R$styleable;->ChipGroup_selectionRequired:I
    invoke-virtual { p2, p3, v7 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p3
    invoke-virtual { p0, p3 }, Lcom/google/android/material/chip/ChipGroup;->setSelectionRequired(Z)V
  .line 156
    sget p3, Lcom/google/android/material/R$styleable;->ChipGroup_checkedChip:I
    const/4 v0, -1
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/chip/ChipGroup;->defaultCheckedId:I
  .line 158
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 160
    new-instance p2, Lcom/google/android/material/chip/ChipGroup$1;
    invoke-direct { p2, p0 }, Lcom/google/android/material/chip/ChipGroup$1;-><init>(Lcom/google/android/material/chip/ChipGroup;)V
    invoke-virtual { p1, p2 }, Lcom/google/android/material/internal/CheckableGroup;->setOnCheckedStateChangeListener(Lcom/google/android/material/internal/CheckableGroup$OnCheckedStateChangeListener;)V
  .line 171
    invoke-super { p0, v6 }, Lcom/google/android/material/internal/FlowLayout;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V
    const/4 p1, 1
  .line 173
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setImportantForAccessibility(I)V
    return-void
.end method

.method static synthetic access$100(Lcom/google/android/material/chip/ChipGroup;)Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;
  .registers 1
  .line 64
    iget-object p0, p0, Lcom/google/android/material/chip/ChipGroup;->onCheckedStateChangeListener:Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;
    return-object p0
.end method

.method static synthetic access$200(Lcom/google/android/material/chip/ChipGroup;)Lcom/google/android/material/internal/CheckableGroup;
  .registers 1
  .line 64
    iget-object p0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    return-object p0
.end method

.method private getVisibleChipCount()I
  .registers 4
    const/4 v0, 0
    move v1, v0
  :L0
  .line 363
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L2
  .line 364
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    instance-of v2, v2, Lcom/google/android/material/chip/Chip;
    if-eqz v2, :L1
    invoke-direct { p0, v0 }, Lcom/google/android/material/chip/ChipGroup;->isChildVisible(I)Z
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
  .registers 2
  .line 395
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result p1
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public check(I)V
  .registers 3
  .line 279
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableGroup;->check(I)V
    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
  .registers 3
  .line 212
    invoke-super { p0, p1 }, Lcom/google/android/material/internal/FlowLayout;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    move-result v0
    if-eqz v0, :L0
    instance-of p1, p1, Lcom/google/android/material/chip/ChipGroup$LayoutParams;
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public clearCheck()V
  .registers 2
  .line 322
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableGroup;->clearCheck()V
    return-void
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .line 207
    new-instance v0, Lcom/google/android/material/chip/ChipGroup$LayoutParams;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Lcom/google/android/material/chip/ChipGroup$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .line 195
    new-instance v0, Lcom/google/android/material/chip/ChipGroup$LayoutParams;
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/google/android/material/chip/ChipGroup$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .line 201
    new-instance v0, Lcom/google/android/material/chip/ChipGroup$LayoutParams;
    invoke-direct { v0, p1 }, Lcom/google/android/material/chip/ChipGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method public getCheckedChipId()I
  .registers 2
  .line 294
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableGroup;->getSingleCheckedId()I
    move-result v0
    return v0
.end method

.method public getCheckedChipIds()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 310
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0, p0 }, Lcom/google/android/material/internal/CheckableGroup;->getCheckedIdsSortedByChildOrder(Landroid/view/ViewGroup;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getChipSpacingHorizontal()I
  .registers 2
  .line 412
    iget v0, p0, Lcom/google/android/material/chip/ChipGroup;->chipSpacingHorizontal:I
    return v0
.end method

.method public getChipSpacingVertical()I
  .registers 2
  .line 432
    iget v0, p0, Lcom/google/android/material/chip/ChipGroup;->chipSpacingVertical:I
    return v0
.end method

.method getIndexOfChip(Landroid/view/View;)I
  .registers 7
  .line 377
    instance-of v0, p1, Lcom/google/android/material/chip/Chip;
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
    const/4 v0, 0
    move v2, v0
  :L1
  .line 381
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I
    move-result v3
    if-ge v0, v3, :L4
  .line 382
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 383
    instance-of v4, v3, Lcom/google/android/material/chip/Chip;
    if-eqz v4, :L3
    invoke-direct { p0, v0 }, Lcom/google/android/material/chip/ChipGroup;->isChildVisible(I)Z
    move-result v4
    if-eqz v4, :L3
  .line 384
    check-cast v3, Lcom/google/android/material/chip/Chip;
    if-ne v3, p1, :L2
    return v2
  :L2
    add-int/lit8 v2, v2, 1
  :L3
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
    return v1
.end method

.method public isSelectionRequired()Z
  .registers 2
  .line 509
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableGroup;->isSelectionRequired()Z
    move-result v0
    return v0
.end method

.method public isSingleLine()Z
  .registers 2
  .line 453
    invoke-super { p0 }, Lcom/google/android/material/internal/FlowLayout;->isSingleLine()Z
    move-result v0
    return v0
.end method

.method public isSingleSelection()Z
  .registers 2
  .line 470
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableGroup;->isSingleSelection()Z
    move-result v0
    return v0
.end method

.method protected onFinishInflate()V
  .registers 3
  .line 223
    invoke-super { p0 }, Lcom/google/android/material/internal/FlowLayout;->onFinishInflate()V
  .line 226
    iget v0, p0, Lcom/google/android/material/chip/ChipGroup;->defaultCheckedId:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 227
    iget-object v1, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v1, v0 }, Lcom/google/android/material/internal/CheckableGroup;->check(I)V
  :L0
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 6
  .line 178
    invoke-super { p0, p1 }, Lcom/google/android/material/internal/FlowLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 179
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->wrap(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object p1
  .line 181
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->isSingleLine()Z
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/chip/ChipGroup;->getVisibleChipCount()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, -1
  :L1
  .line 184
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getRowCount()I
    move-result v1
  .line 187
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->isSingleSelection()Z
    move-result v2
    if-eqz v2, :L2
    const/4 v2, 1
    goto :L3
  :L2
    const/4 v2, 2
  :L3
    const/4 v3, 0
  .line 183
    invoke-static { v1, v0, v3, v2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;->obtain(IIZI)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;
    move-result-object v0
  .line 182
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionInfo(Ljava/lang/Object;)V
    return-void
.end method

.method public setChipSpacing(I)V
  .registers 2
  .line 400
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setChipSpacingHorizontal(I)V
  .line 401
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setChipSpacingVertical(I)V
    return-void
.end method

.method public setChipSpacingHorizontal(I)V
  .registers 3
  .line 417
    iget v0, p0, Lcom/google/android/material/chip/ChipGroup;->chipSpacingHorizontal:I
    if-eq v0, p1, :L0
  .line 418
    iput p1, p0, Lcom/google/android/material/chip/ChipGroup;->chipSpacingHorizontal:I
  .line 419
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setItemSpacing(I)V
  .line 420
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->requestLayout()V
  :L0
    return-void
.end method

.method public setChipSpacingHorizontalResource(I)V
  .registers 3
  .line 426
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setChipSpacingHorizontal(I)V
    return-void
.end method

.method public setChipSpacingResource(I)V
  .registers 3
  .line 406
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setChipSpacing(I)V
    return-void
.end method

.method public setChipSpacingVertical(I)V
  .registers 3
  .line 437
    iget v0, p0, Lcom/google/android/material/chip/ChipGroup;->chipSpacingVertical:I
    if-eq v0, p1, :L0
  .line 438
    iput p1, p0, Lcom/google/android/material/chip/ChipGroup;->chipSpacingVertical:I
  .line 439
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setLineSpacing(I)V
  .line 440
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->requestLayout()V
  :L0
    return-void
.end method

.method public setChipSpacingVerticalResource(I)V
  .registers 3
  .line 446
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setChipSpacingVertical(I)V
    return-void
.end method

.method public setDividerDrawableHorizontal(Landroid/graphics/drawable/Drawable;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 234
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setDividerDrawableVertical(Landroid/graphics/drawable/Drawable;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 242
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setFlexWrap(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 264
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Changing flex wrap not allowed. ChipGroup exposes a singleLine attribute instead."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setOnCheckedChangeListener(Lcom/google/android/material/chip/ChipGroup$OnCheckedChangeListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    if-nez p1, :L0
    const/4 p1, 0
  .line 335
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setOnCheckedStateChangeListener(Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;)V
    return-void
  :L0
  .line 338
    new-instance v0, Lcom/google/android/material/chip/ChipGroup$2;
    invoke-direct { v0, p0, p1 }, Lcom/google/android/material/chip/ChipGroup$2;-><init>(Lcom/google/android/material/chip/ChipGroup;Lcom/google/android/material/chip/ChipGroup$OnCheckedChangeListener;)V
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/ChipGroup;->setOnCheckedStateChangeListener(Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;)V
    return-void
.end method

.method public setOnCheckedStateChangeListener(Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;)V
  .registers 2
  .line 358
    iput-object p1, p0, Lcom/google/android/material/chip/ChipGroup;->onCheckedStateChangeListener:Lcom/google/android/material/chip/ChipGroup$OnCheckedStateChangeListener;
    return-void
.end method

.method public setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V
  .registers 3
  .line 218
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->passThroughListener:Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;
    invoke-static { v0, p1 }, Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;->access$302(Lcom/google/android/material/chip/ChipGroup$PassThroughHierarchyChangeListener;Landroid/view/ViewGroup$OnHierarchyChangeListener;)Landroid/view/ViewGroup$OnHierarchyChangeListener;
    return-void
.end method

.method public setSelectionRequired(Z)V
  .registers 3
  .line 498
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableGroup;->setSelectionRequired(Z)V
    return-void
.end method

.method public setShowDividerHorizontal(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 250
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setShowDividerVertical(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 257
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSingleLine(I)V
  .registers 3
  .line 465
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setSingleLine(Z)V
    return-void
.end method

.method public setSingleLine(Z)V
  .registers 2
  .line 460
    invoke-super { p0, p1 }, Lcom/google/android/material/internal/FlowLayout;->setSingleLine(Z)V
    return-void
.end method

.method public setSingleSelection(I)V
  .registers 3
  .line 488
    invoke-virtual { p0 }, Lcom/google/android/material/chip/ChipGroup;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/ChipGroup;->setSingleSelection(Z)V
    return-void
.end method

.method public setSingleSelection(Z)V
  .registers 3
  .line 479
    iget-object v0, p0, Lcom/google/android/material/chip/ChipGroup;->checkableGroup:Lcom/google/android/material/internal/CheckableGroup;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableGroup;->setSingleSelection(Z)V
    return-void
.end method
