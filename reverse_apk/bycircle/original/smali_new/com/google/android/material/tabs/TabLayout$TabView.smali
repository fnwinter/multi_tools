.class public final Lcom/google/android/material/tabs/TabLayout$TabView;
.super Landroid/widget/LinearLayout;
.source "TabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "TabView"
.end annotation

.field private badgeAnchorView:Landroid/view/View;

.field private badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;

.field private baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private customIconView:Landroid/widget/ImageView;

.field private customTextView:Landroid/widget/TextView;

.field private customView:Landroid/view/View;

.field private defaultMaxLines:I

.field private iconView:Landroid/widget/ImageView;

.field private tab:Lcom/google/android/material/tabs/TabLayout$Tab;

.field private textView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/google/android/material/tabs/TabLayout;

.method public constructor <init>(Lcom/google/android/material/tabs/TabLayout;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 6
  .line 2530
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
  .line 2531
    invoke-direct { p0, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, 2
  .line 2528
    iput v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->defaultMaxLines:I
  .line 2532
    invoke-direct { p0, p2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateBackgroundDrawable(Landroid/content/Context;)V
  .line 2533
    iget p2, p1, Lcom/google/android/material/tabs/TabLayout;->tabPaddingStart:I
    iget v0, p1, Lcom/google/android/material/tabs/TabLayout;->tabPaddingTop:I
    iget v1, p1, Lcom/google/android/material/tabs/TabLayout;->tabPaddingEnd:I
    iget v2, p1, Lcom/google/android/material/tabs/TabLayout;->tabPaddingBottom:I
    invoke-virtual { p0, p2, v0, v1, v2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setPaddingRelative(IIII)V
    const/16 p2, 17
  .line 2534
    invoke-virtual { p0, p2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setGravity(I)V
  .line 2535
    iget-boolean p1, p1, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
    const/4 p2, 1
    xor-int/2addr p1, p2
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setOrientation(I)V
  .line 2536
    invoke-virtual { p0, p2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setClickable(Z)V
  .line 2538
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getContext()Landroid/content/Context;
    move-result-object p1
    const/16 p2, 1002
    invoke-static { p1, p2 }, Landroidx/core/view/PointerIconCompat;->getSystemIcon(Landroid/content/Context;I)Landroidx/core/view/PointerIconCompat;
    move-result-object p1
  .line 2537
    invoke-static { p0, p1 }, Landroidx/core/view/ViewCompat;->setPointerIcon(Landroid/view/View;Landroidx/core/view/PointerIconCompat;)V
    return-void
.end method

.method static synthetic access$1200(Lcom/google/android/material/tabs/TabLayout$TabView;Landroid/view/View;)V
  .registers 2
  .line 2516
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryUpdateBadgeDrawableBounds(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$200(Lcom/google/android/material/tabs/TabLayout$TabView;Landroid/content/Context;)V
  .registers 2
  .line 2516
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateBackgroundDrawable(Landroid/content/Context;)V
    return-void
.end method

.method static synthetic access$500(Lcom/google/android/material/tabs/TabLayout$TabView;Landroid/graphics/Canvas;)V
  .registers 2
  .line 2516
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->drawBackground(Landroid/graphics/Canvas;)V
    return-void
.end method

.method static synthetic access$600(Lcom/google/android/material/tabs/TabLayout$TabView;)Lcom/google/android/material/badge/BadgeDrawable;
  .registers 1
  .line 2516
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getOrCreateBadge()Lcom/google/android/material/badge/BadgeDrawable;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$700(Lcom/google/android/material/tabs/TabLayout$TabView;)V
  .registers 1
  .line 2516
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->removeBadge()V
    return-void
.end method

.method static synthetic access$800(Lcom/google/android/material/tabs/TabLayout$TabView;)Lcom/google/android/material/badge/BadgeDrawable;
  .registers 1
  .line 2516
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getBadge()Lcom/google/android/material/badge/BadgeDrawable;
    move-result-object p0
    return-object p0
.end method

.method private addOnLayoutChangeListener(Landroid/view/View;)V
  .registers 3
    if-nez p1, :L0
    return-void
  :L0
  .line 2883
    new-instance v0, Lcom/google/android/material/tabs/TabLayout$TabView$1;
    invoke-direct { v0, p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView$1;-><init>(Lcom/google/android/material/tabs/TabLayout$TabView;Landroid/view/View;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    return-void
.end method

.method private approximateLineWidth(Landroid/text/Layout;IF)F
  .registers 4
  .line 3115
    invoke-virtual { p1, p2 }, Landroid/text/Layout;->getLineWidth(I)F
    move-result p2
    invoke-virtual { p1 }, Landroid/text/Layout;->getPaint()Landroid/text/TextPaint;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/text/TextPaint;->getTextSize()F
    move-result p1
    div-float/2addr p3, p1
    mul-float/2addr p2, p3
    return p2
.end method

.method private clipViewToPaddingForBadge(Z)V
  .registers 3
  .line 2960
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setClipChildren(Z)V
  .line 2961
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setClipToPadding(Z)V
  .line 2962
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    if-eqz v0, :L0
  .line 2964
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->setClipChildren(Z)V
  .line 2965
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->setClipToPadding(Z)V
  :L0
    return-void
.end method

.method private drawBackground(Landroid/graphics/Canvas;)V
  .registers 7
  .line 2591
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 2592
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getLeft()I
    move-result v1
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getTop()I
    move-result v2
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getRight()I
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getBottom()I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 2593
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L0
    return-void
.end method

.method private getBadge()Lcom/google/android/material/badge/BadgeDrawable;
  .registers 2
  .line 2869
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    return-object v0
.end method

.method private getOrCreateBadge()Lcom/google/android/material/badge/BadgeDrawable;
  .registers 3
  .line 2857
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-nez v0, :L0
  .line 2858
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/badge/BadgeDrawable;->create(Landroid/content/Context;)Lcom/google/android/material/badge/BadgeDrawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
  :L0
  .line 2860
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryUpdateBadgeAnchor()V
  .line 2861
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-eqz v0, :L1
    return-object v0
  :L1
  .line 2862
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Unable to create badge"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private hasBadgeDrawable()Z
  .registers 2
  .line 3061
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private inflateAndAddDefaultIconView()V
  .registers 4
  .line 2835
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$layout;->design_layout_tab_icon:I
    const/4 v2, 0
  .line 2836
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
  .line 2837
    invoke-virtual { p0, v0, v2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->addView(Landroid/view/View;I)V
    return-void
.end method

.method private inflateAndAddDefaultTextView()V
  .registers 4
  .line 2843
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$layout;->design_layout_tab_text:I
    const/4 v2, 0
  .line 2844
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
  .line 2845
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->addView(Landroid/view/View;)V
    return-void
.end method

.method private removeBadge()V
  .registers 2
  .line 2873
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeAnchorView:Landroid/view/View;
    if-eqz v0, :L0
  .line 2874
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryRemoveBadgeFromAnchor()V
  :L0
    const/4 v0, 0
  .line 2876
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    return-void
.end method

.method private tryAttachBadgeToAnchor(Landroid/view/View;)V
  .registers 4
  .line 2936
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->hasBadgeDrawable()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    if-eqz p1, :L1
    const/4 v0, 0
  .line 2940
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->clipViewToPaddingForBadge(Z)V
  .line 2941
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    const/4 v1, 0
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/badge/BadgeUtils;->attachBadgeDrawable(Lcom/google/android/material/badge/BadgeDrawable;Landroid/view/View;Landroid/widget/FrameLayout;)V
  .line 2942
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeAnchorView:Landroid/view/View;
  :L1
    return-void
.end method

.method private tryRemoveBadgeFromAnchor()V
  .registers 3
  .line 2947
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->hasBadgeDrawable()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 1
  .line 2950
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->clipViewToPaddingForBadge(Z)V
  .line 2951
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeAnchorView:Landroid/view/View;
    if-eqz v0, :L1
  .line 2952
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    invoke-static { v1, v0 }, Lcom/google/android/material/badge/BadgeUtils;->detachBadgeDrawable(Lcom/google/android/material/badge/BadgeDrawable;Landroid/view/View;)V
    const/4 v0, 0
  .line 2953
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeAnchorView:Landroid/view/View;
  :L1
    return-void
.end method

.method private tryUpdateBadgeAnchor()V
  .registers 3
  .line 2904
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->hasBadgeDrawable()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 2907
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    if-eqz v0, :L1
  .line 2909
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryRemoveBadgeFromAnchor()V
    return-void
  :L1
  .line 2911
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v0, :L3
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L3
  .line 2912
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeAnchorView:Landroid/view/View;
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    if-eq v0, v1, :L2
  .line 2913
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryRemoveBadgeFromAnchor()V
  .line 2915
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryAttachBadgeToAnchor(Landroid/view/View;)V
    return-void
  :L2
  .line 2917
    invoke-direct { p0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryUpdateBadgeDrawableBounds(Landroid/view/View;)V
    return-void
  :L3
  .line 2919
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v0, :L5
  .line 2921
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getTabLabelVisibility()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L5
  .line 2922
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeAnchorView:Landroid/view/View;
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    if-eq v0, v1, :L4
  .line 2923
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryRemoveBadgeFromAnchor()V
  .line 2925
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryAttachBadgeToAnchor(Landroid/view/View;)V
    return-void
  :L4
  .line 2927
    invoke-direct { p0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryUpdateBadgeDrawableBounds(Landroid/view/View;)V
    return-void
  :L5
  .line 2930
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryRemoveBadgeFromAnchor()V
    return-void
.end method

.method private tryUpdateBadgeDrawableBounds(Landroid/view/View;)V
  .registers 4
  .line 3055
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->hasBadgeDrawable()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeAnchorView:Landroid/view/View;
    if-ne p1, v0, :L0
  .line 3056
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    const/4 v1, 0
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/badge/BadgeUtils;->setBadgeDrawableBounds(Lcom/google/android/material/badge/BadgeDrawable;Landroid/view/View;Landroid/widget/FrameLayout;)V
  :L0
    return-void
.end method

.method private updateBackgroundDrawable(Landroid/content/Context;)V
  .registers 7
  .line 2542
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabBackgroundResId:I
    const/4 v1, 0
    if-eqz v0, :L0
  .line 2543
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabBackgroundResId:I
    invoke-static { p1, v0 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz p1, :L1
  .line 2544
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->isStateful()Z
    move-result p1
    if-eqz p1, :L1
  .line 2545
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getDrawableState()[I
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
    goto :L1
  :L0
  .line 2548
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;
  :L1
  .line 2552
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { p1 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 2553
    move-object v0, p1
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 2555
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabRippleColorStateList:Landroid/content/res/ColorStateList;
    if-eqz v0, :L5
  .line 2556
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, 925353388
  .line 2560
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v2, -1
  .line 2561
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 2563
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v2, v2, Lcom/google/android/material/tabs/TabLayout;->tabRippleColorStateList:Landroid/content/res/ColorStateList;
  .line 2564
    invoke-static { v2 }, Lcom/google/android/material/ripple/RippleUtils;->convertToRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
    move-result-object v2
  .line 2568
    new-instance v3, Landroid/graphics/drawable/RippleDrawable;
  .line 2571
    iget-object v4, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-boolean v4, v4, Lcom/google/android/material/tabs/TabLayout;->unboundedRipple:Z
    if-eqz v4, :L2
    move-object p1, v1
  :L2
  .line 2572
    iget-object v4, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-boolean v4, v4, Lcom/google/android/material/tabs/TabLayout;->unboundedRipple:Z
    if-eqz v4, :L3
    goto :L4
  :L3
    move-object v1, v0
  :L4
    invoke-direct { v3, v2, p1, v1 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    move-object p1, v3
  :L5
  .line 2576
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 2577
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout;->invalidate()V
    return-void
.end method

.method private updateTextAndIcon(Landroid/widget/TextView;Landroid/widget/ImageView;Z)V
  .registers 11
  .line 2983
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 2984
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
  :L0
    move-object v0, v1
  :L1
    if-eqz v0, :L2
  .line 2987
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v2, v2, Lcom/google/android/material/tabs/TabLayout;->tabIconTint:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 2988
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v2, v2, Lcom/google/android/material/tabs/TabLayout;->tabIconTintMode:Landroid/graphics/PorterDuff$Mode;
    if-eqz v2, :L2
  .line 2989
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v2, v2, Lcom/google/android/material/tabs/TabLayout;->tabIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  :L2
  .line 2993
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v2, :L3
    invoke-virtual { v2 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    goto :L4
  :L3
    move-object v2, v1
  :L4
    const/16 v3, 8
    const/4 v4, 0
    if-eqz p2, :L6
    if-eqz v0, :L5
  .line 2997
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 2998
    invoke-virtual { p2, v4 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 2999
    invoke-virtual { p0, v4 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setVisibility(I)V
    goto :L6
  :L5
  .line 3001
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 3002
    invoke-virtual { p2, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L6
  .line 3006
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz p1, :L13
    if-nez v0, :L7
  .line 3009
    iget-object v5, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-static { v5 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$1300(Lcom/google/android/material/tabs/TabLayout$Tab;)I
    move-result v5
    const/4 v6, 1
    if-ne v5, v6, :L7
    goto :L8
  :L7
    move v6, v4
  :L8
    if-nez v0, :L9
    move-object v5, v2
    goto :L10
  :L9
    move-object v5, v1
  :L10
  .line 3010
    invoke-virtual { p1, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    if-eqz v6, :L11
    move v5, v4
    goto :L12
  :L11
    move v5, v3
  :L12
  .line 3011
    invoke-virtual { p1, v5 }, Landroid/widget/TextView;->setVisibility(I)V
    if-nez v0, :L14
  .line 3014
    invoke-virtual { p0, v4 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setVisibility(I)V
    goto :L14
  :L13
    move v6, v4
  :L14
    if-eqz p3, :L18
    if-eqz p2, :L18
  .line 3021
    invoke-virtual { p2 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v6, :L15
  .line 3023
    invoke-virtual { p2 }, Landroid/widget/ImageView;->getVisibility()I
    move-result p3
    if-nez p3, :L15
  .line 3025
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getContext()Landroid/content/Context;
    move-result-object p3
    invoke-static { p3, v3 }, Lcom/google/android/material/internal/ViewUtils;->dpToPx(Landroid/content/Context;I)F
    move-result p3
    float-to-int p3, p3
    goto :L16
  :L15
    move p3, v4
  :L16
  .line 3027
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-boolean v3, v3, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
    if-eqz v3, :L17
  .line 3028
    invoke-virtual { p1 }, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I
    move-result v3
    if-eq p3, v3, :L18
  .line 3029
    invoke-virtual { p1, p3 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V
  .line 3030
    iput v4, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 3032
    invoke-virtual { p2, p1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 3033
    invoke-virtual { p2 }, Landroid/widget/ImageView;->requestLayout()V
    goto :L18
  :L17
  .line 3036
    iget v3, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    if-eq p3, v3, :L18
  .line 3037
    iput p3, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 3038
    invoke-virtual { p1, v4 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V
  .line 3040
    invoke-virtual { p2, p1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 3041
    invoke-virtual { p2 }, Landroid/widget/ImageView;->requestLayout()V
  :L18
  .line 3046
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz p1, :L19
    invoke-static { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$300(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
    move-result-object v1
  :L19
    if-nez v0, :L20
    goto :L21
  :L20
    move-object v2, v1
  :L21
  .line 3049
    invoke-static { p0, v2 }, Landroidx/appcompat/widget/TooltipCompat;->setTooltipText(Landroid/view/View;Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected drawableStateChanged()V
  .registers 3
  .line 2599
    invoke-super { p0 }, Landroid/widget/LinearLayout;->drawableStateChanged()V
  .line 2601
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getDrawableState()[I
    move-result-object v0
  .line 2602
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L0
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->isStateful()Z
    move-result v1
    if-eqz v1, :L0
  .line 2603
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->baseBackgroundDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L2
  .line 2607
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->invalidate()V
  .line 2608
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->invalidate()V
  :L2
    return-void
.end method

.method getContentHeight()I
  .registers 10
    const/4 v0, 3
  .line 3097
    new-array v1, v0, [Landroid/view/View;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    const/4 v3, 0
    aput-object v2, v1, v3
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    const/4 v4, 1
    aput-object v2, v1, v4
    const/4 v2, 2
    iget-object v5, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    aput-object v5, v1, v2
    move v2, v3
    move v5, v2
    move v6, v5
  :L0
    if-ge v3, v0, :L6
    aget-object v7, v1, v3
    if-eqz v7, :L5
  .line 3098
    invoke-virtual { v7 }, Landroid/view/View;->getVisibility()I
    move-result v8
    if-nez v8, :L5
    if-eqz v6, :L1
  .line 3099
    invoke-virtual { v7 }, Landroid/view/View;->getTop()I
    move-result v8
    invoke-static { v5, v8 }, Ljava/lang/Math;->min(II)I
    move-result v5
    goto :L2
  :L1
    invoke-virtual { v7 }, Landroid/view/View;->getTop()I
    move-result v5
  :L2
    if-eqz v6, :L3
  .line 3100
    invoke-virtual { v7 }, Landroid/view/View;->getBottom()I
    move-result v6
    invoke-static { v2, v6 }, Ljava/lang/Math;->max(II)I
    move-result v2
    goto :L4
  :L3
    invoke-virtual { v7 }, Landroid/view/View;->getBottom()I
    move-result v2
  :L4
    move v6, v4
  :L5
    add-int/lit8 v3, v3, 1
    goto :L0
  :L6
    sub-int/2addr v2, v5
    return v2
.end method

.method getContentWidth()I
  .registers 10
    const/4 v0, 3
  .line 3075
    new-array v1, v0, [Landroid/view/View;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    const/4 v3, 0
    aput-object v2, v1, v3
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    const/4 v4, 1
    aput-object v2, v1, v4
    const/4 v2, 2
    iget-object v5, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    aput-object v5, v1, v2
    move v2, v3
    move v5, v2
    move v6, v5
  :L0
    if-ge v3, v0, :L6
    aget-object v7, v1, v3
    if-eqz v7, :L5
  .line 3076
    invoke-virtual { v7 }, Landroid/view/View;->getVisibility()I
    move-result v8
    if-nez v8, :L5
    if-eqz v6, :L1
  .line 3077
    invoke-virtual { v7 }, Landroid/view/View;->getLeft()I
    move-result v8
    invoke-static { v5, v8 }, Ljava/lang/Math;->min(II)I
    move-result v5
    goto :L2
  :L1
    invoke-virtual { v7 }, Landroid/view/View;->getLeft()I
    move-result v5
  :L2
    if-eqz v6, :L3
  .line 3078
    invoke-virtual { v7 }, Landroid/view/View;->getRight()I
    move-result v6
    invoke-static { v2, v6 }, Ljava/lang/Math;->max(II)I
    move-result v2
    goto :L4
  :L3
    invoke-virtual { v7 }, Landroid/view/View;->getRight()I
    move-result v2
  :L4
    move v6, v4
  :L5
    add-int/lit8 v3, v3, 1
    goto :L0
  :L6
    sub-int/2addr v2, v5
    return v2
.end method

.method public getTab()Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 2
  .line 3110
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    return-object v0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 9
  .line 2648
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 2649
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->wrap(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object p1
  .line 2650
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/badge/BadgeDrawable;->isVisible()Z
    move-result v0
    if-eqz v0, :L0
  .line 2651
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->badgeDrawable:Lcom/google/android/material/badge/BadgeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/badge/BadgeDrawable;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setContentDescription(Ljava/lang/CharSequence;)V
  :L0
  .line 2653
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
  .line 2657
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result v3
    const/4 v5, 0
  .line 2660
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->isSelected()Z
    move-result v6
    const/4 v1, 0
    const/4 v2, 1
    const/4 v4, 1
  .line 2654
    invoke-static/range { v1 .. v6 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;->obtain(IIIIZZ)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;
    move-result-object v0
  .line 2653
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionItemInfo(Ljava/lang/Object;)V
  .line 2661
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->isSelected()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 0
  .line 2662
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClickable(Z)V
  .line 2663
    sget-object v0, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_CLICK:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->removeAction(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;)Z
  :L1
  .line 2665
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->item_view_role_description:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setRoleDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onMeasure(II)V
  .registers 10
  .line 2670
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 2671
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 2672
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v2 }, Lcom/google/android/material/tabs/TabLayout;->getTabMaxWidth()I
    move-result v2
    if-lez v2, :L1
    if-eqz v1, :L0
    if-le v0, v2, :L1
  :L0
  .line 2680
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget p1, p1, Lcom/google/android/material/tabs/TabLayout;->tabMaxWidth:I
    const/high16 v0, -32768
    invoke-static { p1, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
  :L1
  .line 2687
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
  .line 2690
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    if-eqz v0, :L8
  .line 2691
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabTextSize:F
  .line 2692
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->isSelected()Z
    move-result v1
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v1 }, Lcom/google/android/material/tabs/TabLayout;->access$900(Lcom/google/android/material/tabs/TabLayout;)I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L2
  .line 2693
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->selectedTabTextSize:F
  :L2
  .line 2695
    iget v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->defaultMaxLines:I
  .line 2697
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    const/4 v3, 1
    if-eqz v2, :L3
    invoke-virtual { v2 }, Landroid/widget/ImageView;->getVisibility()I
    move-result v2
    if-nez v2, :L3
    move v1, v3
    goto :L4
  :L3
  .line 2700
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    if-eqz v2, :L4
    invoke-virtual { v2 }, Landroid/widget/TextView;->getLineCount()I
    move-result v2
    if-le v2, v3, :L4
  .line 2702
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabTextMultiLineSize:F
  :L4
  .line 2705
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getTextSize()F
    move-result v2
  .line 2706
    iget-object v4, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-virtual { v4 }, Landroid/widget/TextView;->getLineCount()I
    move-result v4
  .line 2707
    iget-object v5, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-virtual { v5 }, Landroid/widget/TextView;->getMaxLines()I
    move-result v5
    cmpl-float v2, v0, v2
    if-nez v2, :L5
    if-ltz v5, :L8
    if-eq v1, v5, :L8
  :L5
  .line 2713
    iget-object v5, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v5, v5, Lcom/google/android/material/tabs/TabLayout;->mode:I
    const/4 v6, 0
    if-ne v5, v3, :L7
    if-lez v2, :L7
    if-ne v4, v3, :L7
  .line 2719
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;
    move-result-object v2
    if-eqz v2, :L6
  .line 2721
    invoke-direct { p0, v2, v6, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->approximateLineWidth(Landroid/text/Layout;IF)F
    move-result v2
  .line 2722
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getMeasuredWidth()I
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getPaddingLeft()I
    move-result v4
    sub-int/2addr v3, v4
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getPaddingRight()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-lez v2, :L7
  :L6
    return-void
  :L7
  .line 2728
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-virtual { v2, v6, v0 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 2729
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 2730
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
  :L8
    return-void
.end method

.method public performClick()Z
  .registers 3
  .line 2614
    invoke-super { p0 }, Landroid/widget/LinearLayout;->performClick()Z
    move-result v0
  .line 2616
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v1, :L1
    if-nez v0, :L0
    const/4 v0, 0
  .line 2618
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->playSoundEffect(I)V
  :L0
  .line 2620
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V
    const/4 v0, 1
  :L1
    return v0
.end method

.method reset()V
  .registers 2
    const/4 v0, 0
  .line 2744
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    const/4 v0, 0
  .line 2745
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setSelected(Z)V
    return-void
.end method

.method public setSelected(Z)V
  .registers 3
  .line 2629
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->isSelected()Z
  .line 2631
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->setSelected(Z)V
  .line 2635
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 2636
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setSelected(Z)V
  :L0
  .line 2638
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    if-eqz v0, :L1
  .line 2639
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setSelected(Z)V
  :L1
  .line 2641
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    if-eqz v0, :L2
  .line 2642
    invoke-virtual { v0, p1 }, Landroid/view/View;->setSelected(Z)V
  :L2
    return-void
.end method

.method setTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 3
  .line 2737
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eq p1, v0, :L0
  .line 2738
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
  .line 2739
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->update()V
  :L0
    return-void
.end method

.method final update()V
  .registers 2
  .line 2827
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateTab()V
  .line 2829
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->isSelected()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setSelected(Z)V
    return-void
.end method

.method final updateOrientation()V
  .registers 4
  .line 2970
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-boolean v0, v0, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
    const/4 v1, 1
    xor-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setOrientation(I)V
  .line 2971
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customTextView:Landroid/widget/TextView;
    if-nez v0, :L1
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customIconView:Landroid/widget/ImageView;
    if-eqz v2, :L0
    goto :L1
  :L0
  .line 2974
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    invoke-direct { p0, v0, v2, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateTextAndIcon(Landroid/widget/TextView;Landroid/widget/ImageView;Z)V
    return-void
  :L1
  .line 2972
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customIconView:Landroid/widget/ImageView;
    const/4 v2, 0
    invoke-direct { p0, v0, v1, v2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateTextAndIcon(Landroid/widget/TextView;Landroid/widget/ImageView;Z)V
    return-void
.end method

.method final updateTab()V
  .registers 6
  .line 2749
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->tab:Lcom/google/android/material/tabs/TabLayout$Tab;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 2750
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getCustomView()Landroid/view/View;
    move-result-object v2
    goto :L1
  :L0
    move-object v2, v1
  :L1
    if-eqz v2, :L8
  .line 2752
    invoke-virtual { v2 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v3
    if-eq v3, p0, :L4
    if-eqz v3, :L2
  .line 2755
    check-cast v3, Landroid/view/ViewGroup;
    invoke-virtual { v3, v2 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L2
  .line 2757
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    if-eqz v3, :L3
  .line 2758
    invoke-virtual { v3 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v3
    if-eqz v3, :L3
  .line 2760
    check-cast v3, Landroid/view/ViewGroup;
    iget-object v4, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    invoke-virtual { v3, v4 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L3
  .line 2763
    invoke-virtual { p0, v2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->addView(Landroid/view/View;)V
  :L4
  .line 2765
    iput-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
  .line 2766
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    const/16 v4, 8
    if-eqz v3, :L5
  .line 2767
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  :L5
  .line 2769
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    if-eqz v3, :L6
  .line 2770
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 2771
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v3, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L6
    const v1, 16908308
  .line 2774
    invoke-virtual { v2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customTextView:Landroid/widget/TextView;
    if-eqz v1, :L7
  .line 2776
    invoke-virtual { v1 }, Landroid/widget/TextView;->getMaxLines()I
    move-result v1
    iput v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->defaultMaxLines:I
  :L7
    const v1, 16908294
  .line 2778
    invoke-virtual { v2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customIconView:Landroid/widget/ImageView;
    goto :L10
  :L8
  .line 2781
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    if-eqz v2, :L9
  .line 2782
    invoke-virtual { p0, v2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->removeView(Landroid/view/View;)V
  .line 2783
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
  :L9
  .line 2785
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customTextView:Landroid/widget/TextView;
  .line 2786
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customIconView:Landroid/widget/ImageView;
  :L10
  .line 2789
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customView:Landroid/view/View;
    if-nez v1, :L16
  .line 2791
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    if-nez v1, :L11
  .line 2792
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->inflateAndAddDefaultIconView()V
  :L11
  .line 2794
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    if-nez v1, :L12
  .line 2795
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->inflateAndAddDefaultTextView()V
  .line 2796
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getMaxLines()I
    move-result v1
    iput v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->defaultMaxLines:I
  :L12
  .line 2798
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v2 }, Lcom/google/android/material/tabs/TabLayout;->access$1000(Lcom/google/android/material/tabs/TabLayout;)I
    move-result v2
    invoke-static { v1, v2 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  .line 2799
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->isSelected()Z
    move-result v1
    if-eqz v1, :L13
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v1 }, Lcom/google/android/material/tabs/TabLayout;->access$900(Lcom/google/android/material/tabs/TabLayout;)I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L13
  .line 2800
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v2 }, Lcom/google/android/material/tabs/TabLayout;->access$900(Lcom/google/android/material/tabs/TabLayout;)I
    move-result v2
    invoke-static { v1, v2 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
    goto :L14
  :L13
  .line 2802
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v2 }, Lcom/google/android/material/tabs/TabLayout;->access$1100(Lcom/google/android/material/tabs/TabLayout;)I
    move-result v2
    invoke-static { v1, v2 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  :L14
  .line 2804
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v1, v1, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
    if-eqz v1, :L15
  .line 2805
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v2, v2, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L15
  .line 2807
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    const/4 v3, 1
    invoke-direct { p0, v1, v2, v3 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateTextAndIcon(Landroid/widget/TextView;Landroid/widget/ImageView;Z)V
  .line 2809
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->tryUpdateBadgeAnchor()V
  .line 2810
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->iconView:Landroid/widget/ImageView;
    invoke-direct { p0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->addOnLayoutChangeListener(Landroid/view/View;)V
  .line 2811
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->textView:Landroid/widget/TextView;
    invoke-direct { p0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->addOnLayoutChangeListener(Landroid/view/View;)V
    goto :L18
  :L16
  .line 2814
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customTextView:Landroid/widget/TextView;
    if-nez v1, :L17
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customIconView:Landroid/widget/ImageView;
    if-eqz v2, :L18
  :L17
  .line 2815
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$TabView;->customIconView:Landroid/widget/ImageView;
    const/4 v3, 0
    invoke-direct { p0, v1, v2, v3 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateTextAndIcon(Landroid/widget/TextView;Landroid/widget/ImageView;Z)V
  :L18
    if-eqz v0, :L19
  .line 2819
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$300(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L19
  .line 2822
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$300(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setContentDescription(Ljava/lang/CharSequence;)V
  :L19
    return-void
.end method
