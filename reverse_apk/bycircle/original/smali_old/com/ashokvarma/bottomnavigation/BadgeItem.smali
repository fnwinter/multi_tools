.class abstract Lcom/ashokvarma/bottomnavigation/BadgeItem;
.super Ljava/lang/Object;
.source "BadgeItem.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Lcom/ashokvarma/bottomnavigation/BadgeItem<",
    "TT;>;>",
    "Ljava/lang/Object;"
  }
.end annotation

.field private mAnimationDuration:I

.field private mGravity:I

.field private mHideOnSelect:Z

.field private mIsHidden:Z

.field private mTextViewRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/ashokvarma/bottomnavigation/BadgeTextView;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const v0, 8388661
  .line 23
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mGravity:I
    const/4 v0, 0
  .line 28
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mIsHidden:Z
    const/16 v0, 200
  .line 30
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mAnimationDuration:I
    return-void
.end method

.method private setTextView(Lcom/ashokvarma/bottomnavigation/BadgeTextView;)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ashokvarma/bottomnavigation/BadgeTextView;",
      ")TT;"
    }
  .end annotation
  .registers 3
  .line 127
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mTextViewRef:Ljava/lang/ref/WeakReference;
  .line 128
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
.end method

.method bindToBottomTab(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
  .registers 4
  .line 93
    iget-object v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->clearPrevious()V
  .line 94
    iget-object v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    if-eqz v0, :L0
  .line 96
    iget-object v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->setTextView(Lcom/ashokvarma/bottomnavigation/BadgeTextView;)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  :L0
  .line 98
    invoke-virtual { p1, p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setBadgeItem(Lcom/ashokvarma/bottomnavigation/BadgeItem;)V
  .line 99
    iget-object v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-direct { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->setTextView(Lcom/ashokvarma/bottomnavigation/BadgeTextView;)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .line 102
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->bindToBottomTabInternal(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
  .line 105
    iget-object v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setVisibility(I)V
  .line 108
    iget-object v0, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 109
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->getGravity()I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 110
    iget-object p1, p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    invoke-virtual { p1, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 113
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->isHidden()Z
    move-result p1
    if-eqz p1, :L1
  .line 116
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->hide()Lcom/ashokvarma/bottomnavigation/BadgeItem;
  :L1
    return-void
.end method

.method abstract bindToBottomTabInternal(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
.end method

.method getGravity()I
  .registers 2
  .line 135
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mGravity:I
    return v0
.end method

.method abstract getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
.end method

.method getTextView()Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/ref/WeakReference<",
      "Lcom/ashokvarma/bottomnavigation/BadgeTextView;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 149
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mTextViewRef:Ljava/lang/ref/WeakReference;
    return-object v0
.end method

.method public hide()Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
    const/4 v0, 1
  .line 246
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->hide(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object v0
    return-object v0
.end method

.method public hide(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 4
    const/4 v0, 1
  .line 254
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mIsHidden:Z
  .line 255
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->isWeakReferenceValid()Z
    move-result v0
    if-eqz v0, :L1
  .line 256
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mTextViewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    if-eqz p1, :L0
  .line 258
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
  .line 259
    invoke-virtual { p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->cancel()V
  .line 260
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mAnimationDuration:I
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
    const/4 v0, 0
  .line 261
    invoke-virtual { p1, v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->scaleX(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->scaleY(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
  .line 262
    new-instance v0, Lcom/ashokvarma/bottomnavigation/BadgeItem$1;
    invoke-direct { v0, p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem$1;-><init>(Lcom/ashokvarma/bottomnavigation/BadgeItem;)V
    invoke-virtual { p1, v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setListener(Landroidx/core/view/ViewPropertyAnimatorListener;)Landroidx/core/view/ViewPropertyAnimatorCompat;
  .line 278
    invoke-virtual { p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V
    goto :L1
  :L0
    const/16 p1, 8
  .line 280
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 283
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
.end method

.method public isHidden()Z
  .registers 2
  .line 290
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mIsHidden:Z
    return v0
.end method

.method isHideOnSelect()Z
  .registers 2
  .line 142
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mHideOnSelect:Z
    return v0
.end method

.method isWeakReferenceValid()Z
  .registers 2
  .line 160
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mTextViewRef:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method select()V
  .registers 2
  .line 171
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mHideOnSelect:Z
    if-eqz v0, :L0
    const/4 v0, 1
  .line 172
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->hide(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  :L0
    return-void
.end method

.method public setAnimationDuration(I)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 2
  .line 77
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mAnimationDuration:I
  .line 78
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
.end method

.method public setGravity(I)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 4
  .line 53
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mGravity:I
  .line 54
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->isWeakReferenceValid()Z
    move-result v0
    if-eqz v0, :L0
  .line 55
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mTextViewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 56
    invoke-virtual { v0 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;
  .line 57
    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 58
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 60
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
.end method

.method public setHideOnSelect(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 2
  .line 68
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mHideOnSelect:Z
  .line 69
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
.end method

.method public show()Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
    const/4 v0, 1
  .line 212
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->show(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object v0
    return-object v0
.end method

.method public show(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 220
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mIsHidden:Z
  .line 221
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->isWeakReferenceValid()Z
    move-result v1
    if-eqz v1, :L1
  .line 222
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mTextViewRef:Ljava/lang/ref/WeakReference;
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    const/high16 v2, 16256
    if-eqz p1, :L0
    const/4 p1, 0
  .line 224
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setScaleX(F)V
  .line 225
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setScaleY(F)V
  .line 226
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 227
    invoke-static { v1 }, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
  .line 228
    invoke-virtual { p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->cancel()V
  .line 229
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mAnimationDuration:I
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
  .line 230
    invoke-virtual { p1, v2 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->scaleX(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->scaleY(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    const/4 v0, 0
  .line 231
    invoke-virtual { p1, v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setListener(Landroidx/core/view/ViewPropertyAnimatorListener;)Landroidx/core/view/ViewPropertyAnimatorCompat;
  .line 232
    invoke-virtual { p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V
    goto :L1
  :L0
  .line 234
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setScaleX(F)V
  .line 235
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setScaleY(F)V
  .line 236
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 239
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->getSubInstance()Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
.end method

.method public toggle()Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
    const/4 v0, 1
  .line 193
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->toggle(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object v0
    return-object v0
.end method

.method public toggle(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TT;"
    }
  .end annotation
  .registers 3
  .line 201
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mIsHidden:Z
    if-eqz v0, :L0
  .line 202
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->show(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
  :L0
  .line 204
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->hide(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p1
    return-object p1
.end method

.method unSelect()V
  .registers 2
  .line 180
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BadgeItem;->mHideOnSelect:Z
    if-eqz v0, :L0
    const/4 v0, 1
  .line 181
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->show(Z)Lcom/ashokvarma/bottomnavigation/BadgeItem;
  :L0
    return-void
.end method
