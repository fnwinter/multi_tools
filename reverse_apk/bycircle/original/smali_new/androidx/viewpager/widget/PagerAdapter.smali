.class public abstract Landroidx/viewpager/widget/PagerAdapter;
.super Ljava/lang/Object;
.source "PagerAdapter.java"

.field public final static POSITION_NONE:I = -2

.field public final static POSITION_UNCHANGED:I = -1

.field private final mObservable:Landroid/database/DataSetObservable;

.field private mViewPagerObserver:Landroid/database/DataSetObserver;

.method public constructor <init>()V
  .registers 2
  .line 81
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 82
    new-instance v0, Landroid/database/DataSetObservable;
    invoke-direct { v0 }, Landroid/database/DataSetObservable;-><init>()V
    iput-object v0, p0, Landroidx/viewpager/widget/PagerAdapter;->mObservable:Landroid/database/DataSetObservable;
    return-void
.end method

.method public destroyItem(Landroid/view/View;ILjava/lang/Object;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 202
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Required method destroyItem was not overridden"
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
  .registers 4
  .line 129
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/viewpager/widget/PagerAdapter;->destroyItem(Landroid/view/View;ILjava/lang/Object;)V
    return-void
.end method

.method public finishUpdate(Landroid/view/View;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
    return-void
.end method

.method public finishUpdate(Landroid/view/ViewGroup;)V
  .registers 2
  .line 154
    invoke-virtual { p0, p1 }, Landroidx/viewpager/widget/PagerAdapter;->finishUpdate(Landroid/view/View;)V
    return-void
.end method

.method public abstract getCount()I
.end method

.method public getItemPosition(Ljava/lang/Object;)I
  .registers 2
    const/4 p1, -1
    return p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
  .registers 2
    const/4 p1, 0
    return-object p1
.end method

.method public getPageWidth(I)F
  .registers 2
    const/high16 p1, 16256
    return p1
.end method

.method public instantiateItem(Landroid/view/View;I)Ljava/lang/Object;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 184
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Required method instantiateItem was not overridden"
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
  .registers 3
  .line 115
    invoke-virtual { p0, p1, p2 }, Landroidx/viewpager/widget/PagerAdapter;->instantiateItem(Landroid/view/View;I)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public abstract isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
.end method

.method public notifyDataSetChanged()V
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 2
  .line 289
    monitor-enter p0
  :L0
  .line 290
    iget-object v0, p0, Landroidx/viewpager/widget/PagerAdapter;->mViewPagerObserver:Landroid/database/DataSetObserver;
    if-eqz v0, :L1
  .line 291
    invoke-virtual { v0 }, Landroid/database/DataSetObserver;->onChanged()V
  :L1
  .line 293
    monitor-exit p0
  :L2
  .line 294
    iget-object v0, p0, Landroidx/viewpager/widget/PagerAdapter;->mObservable:Landroid/database/DataSetObservable;
    invoke-virtual { v0 }, Landroid/database/DataSetObservable;->notifyChanged()V
    return-void
  :L3
    move-exception v0
  :L4
  .line 293
    monitor-exit p0
  :L5
    throw v0
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
  .registers 3
  .line 303
    iget-object v0, p0, Landroidx/viewpager/widget/PagerAdapter;->mObservable:Landroid/database/DataSetObservable;
    invoke-virtual { v0, p1 }, Landroid/database/DataSetObservable;->registerObserver(Ljava/lang/Object;)V
    return-void
.end method

.method public restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
  .registers 3
    return-void
.end method

.method public saveState()Landroid/os/Parcelable;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public setPrimaryItem(Landroid/view/View;ILjava/lang/Object;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
  .registers 4
  .line 143
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/viewpager/widget/PagerAdapter;->setPrimaryItem(Landroid/view/View;ILjava/lang/Object;)V
    return-void
.end method

.method setViewPagerObserver(Landroid/database/DataSetObserver;)V
  .catchall { :L0 .. :L2 } :L1
  .registers 2
  .line 316
    monitor-enter p0
  :L0
  .line 317
    iput-object p1, p0, Landroidx/viewpager/widget/PagerAdapter;->mViewPagerObserver:Landroid/database/DataSetObserver;
  .line 318
    monitor-exit p0
    return-void
  :L1
    move-exception p1
    monitor-exit p0
  :L2
    throw p1
.end method

.method public startUpdate(Landroid/view/View;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
    return-void
.end method

.method public startUpdate(Landroid/view/ViewGroup;)V
  .registers 2
  .line 99
    invoke-virtual { p0, p1 }, Landroidx/viewpager/widget/PagerAdapter;->startUpdate(Landroid/view/View;)V
    return-void
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
  .registers 3
  .line 312
    iget-object v0, p0, Landroidx/viewpager/widget/PagerAdapter;->mObservable:Landroid/database/DataSetObservable;
    invoke-virtual { v0, p1 }, Landroid/database/DataSetObservable;->unregisterObserver(Ljava/lang/Object;)V
    return-void
.end method
