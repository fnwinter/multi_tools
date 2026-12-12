.class public Lcom/google/android/material/tabs/TabLayout$Tab;
.super Ljava/lang/Object;
.source "TabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Tab"
.end annotation

.field public final static INVALID_POSITION:I = -1

.field private contentDesc:Ljava/lang/CharSequence;

.field private customView:Landroid/view/View;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private id:I

.field private labelVisibilityMode:I

.field public parent:Lcom/google/android/material/tabs/TabLayout;

.field private position:I

.field private tag:Ljava/lang/Object;

.field private text:Ljava/lang/CharSequence;

.field public view:Lcom/google/android/material/tabs/TabLayout$TabView;

.method public constructor <init>()V
  .registers 3
  .line 2169
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 2158
    iput v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->position:I
    const/4 v1, 1
  .line 2160
    iput v1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->labelVisibilityMode:I
  .line 2166
    iput v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->id:I
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/tabs/TabLayout$Tab;)I
  .registers 1
  .line 2142
    iget p0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->id:I
    return p0
.end method

.method static synthetic access$1300(Lcom/google/android/material/tabs/TabLayout$Tab;)I
  .registers 1
  .line 2142
    iget p0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->labelVisibilityMode:I
    return p0
.end method

.method static synthetic access$300(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
  .registers 1
  .line 2142
    iget-object p0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->contentDesc:Ljava/lang/CharSequence;
    return-object p0
.end method

.method static synthetic access$400(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
  .registers 1
  .line 2142
    iget-object p0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->text:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public getBadge()Lcom/google/android/material/badge/BadgeDrawable;
  .registers 2
  .line 2391
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->access$800(Lcom/google/android/material/tabs/TabLayout$TabView;)Lcom/google/android/material/badge/BadgeDrawable;
    move-result-object v0
    return-object v0
.end method

.method public getContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 2493
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
  :L1
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 2222
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->customView:Landroid/view/View;
    return-object v0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 2270
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->icon:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getId()I
  .registers 2
  .line 2211
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->id:I
    return v0
.end method

.method public getOrCreateBadge()Lcom/google/android/material/badge/BadgeDrawable;
  .registers 2
  .line 2374
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->access$600(Lcom/google/android/material/tabs/TabLayout$TabView;)Lcom/google/android/material/badge/BadgeDrawable;
    move-result-object v0
    return-object v0
.end method

.method public getPosition()I
  .registers 2
  .line 2280
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->position:I
    return v0
.end method

.method public getTabLabelVisibility()I
  .registers 2
  .line 2427
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->labelVisibilityMode:I
    return v0
.end method

.method public getTag()Ljava/lang/Object;
  .registers 2
  .line 2176
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->tag:Ljava/lang/Object;
    return-object v0
.end method

.method public getText()Ljava/lang/CharSequence;
  .registers 2
  .line 2294
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->text:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public isSelected()Z
  .registers 3
  .line 2440
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-eqz v0, :L2
  .line 2443
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 2444
    iget v1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->position:I
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
  :L2
  .line 2441
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Tab not attached to a TabLayout"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public removeBadge()V
  .registers 2
  .line 2382
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->access$700(Lcom/google/android/material/tabs/TabLayout$TabView;)V
    return-void
.end method

.method reset()V
  .registers 3
    const/4 v0, 0
  .line 2503
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
  .line 2504
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
  .line 2505
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->tag:Ljava/lang/Object;
  .line 2506
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->icon:Landroid/graphics/drawable/Drawable;
    const/4 v1, -1
  .line 2507
    iput v1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->id:I
  .line 2508
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->text:Ljava/lang/CharSequence;
  .line 2509
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->contentDesc:Ljava/lang/CharSequence;
  .line 2510
    iput v1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->position:I
  .line 2511
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->customView:Landroid/view/View;
    return-void
.end method

.method public select()V
  .registers 3
  .line 2432
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-eqz v0, :L0
  .line 2435
    invoke-virtual { v0, p0 }, Lcom/google/android/material/tabs/TabLayout;->selectTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    return-void
  :L0
  .line 2433
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Tab not attached to a TabLayout"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public setContentDescription(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 3
  .line 2459
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-eqz v0, :L0
  .line 2462
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setContentDescription(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object p1
    return-object p1
  :L0
  .line 2460
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Tab not attached to a TabLayout"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setContentDescription(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 2
  .line 2477
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->contentDesc:Ljava/lang/CharSequence;
  .line 2478
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->updateView()V
    return-object p0
.end method

.method public setCustomView(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 5
  .line 2259
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 2260
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    const/4 v2, 0
    invoke-virtual { v0, p1, v1, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setCustomView(Landroid/view/View;)Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object p1
    return-object p1
.end method

.method public setCustomView(Landroid/view/View;)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 2
  .line 2239
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->customView:Landroid/view/View;
  .line 2240
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->updateView()V
    return-object p0
.end method

.method public setIcon(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 3
  .line 2323
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-eqz v0, :L0
  .line 2326
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object p1
    return-object p1
  :L0
  .line 2324
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Tab not attached to a TabLayout"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 4
  .line 2306
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->icon:Landroid/graphics/drawable/Drawable;
  .line 2307
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    iget p1, p1, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    const/4 v0, 1
    if-eq p1, v0, :L0
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    iget p1, p1, Lcom/google/android/material/tabs/TabLayout;->mode:I
    const/4 v1, 2
    if-ne p1, v1, :L1
  :L0
  .line 2308
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tabs/TabLayout;->updateTabViews(Z)V
  :L1
  .line 2310
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->updateView()V
    return-object p0
.end method

.method public setId(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 3
  .line 2202
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->id:I
  .line 2203
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    if-eqz v0, :L0
  .line 2204
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setId(I)V
  :L0
    return-object p0
.end method

.method setPosition(I)V
  .registers 2
  .line 2284
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->position:I
    return-void
.end method

.method public setTabLabelVisibility(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 4
  .line 2410
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->labelVisibilityMode:I
  .line 2411
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    iget p1, p1, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    const/4 v0, 1
    if-eq p1, v0, :L0
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    iget p1, p1, Lcom/google/android/material/tabs/TabLayout;->mode:I
    const/4 v1, 2
    if-ne p1, v1, :L1
  :L0
  .line 2412
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tabs/TabLayout;->updateTabViews(Z)V
  :L1
  .line 2414
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->updateView()V
    return-object p0
.end method

.method public setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 2
  .line 2188
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->tag:Ljava/lang/Object;
    return-object p0
.end method

.method public setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 3
  .line 2360
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-eqz v0, :L0
  .line 2363
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object p1
    return-object p1
  :L0
  .line 2361
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Tab not attached to a TabLayout"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setText(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 3
  .line 2339
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->contentDesc:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 2342
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setContentDescription(Ljava/lang/CharSequence;)V
  :L0
  .line 2345
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->text:Ljava/lang/CharSequence;
  .line 2346
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->updateView()V
    return-object p0
.end method

.method updateView()V
  .registers 2
  .line 2497
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    if-eqz v0, :L0
  .line 2498
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->update()V
  :L0
    return-void
.end method
