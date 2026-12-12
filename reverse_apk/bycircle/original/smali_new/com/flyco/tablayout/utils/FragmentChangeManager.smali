.class public Lcom/flyco/tablayout/utils/FragmentChangeManager;
.super Ljava/lang/Object;
.source "FragmentChangeManager.java"

.field private mContainerViewId:I

.field private mCurrentTab:I

.field private mFragmentManager:Landroidx/fragment/app/FragmentManager;

.field private mFragments:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/fragment/app/Fragment;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroidx/fragment/app/FragmentManager;ILjava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "fm",
      "containerViewId",
      "fragments"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/fragment/app/FragmentManager;",
      "I",
      "Ljava/util/ArrayList<",
      "Landroidx/fragment/app/Fragment;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    iput-object p1, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragmentManager:Landroidx/fragment/app/FragmentManager;
  .line 19
    iput p2, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mContainerViewId:I
  .line 20
    iput-object p3, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragments:Ljava/util/ArrayList;
  .line 21
    invoke-direct { p0 }, Lcom/flyco/tablayout/utils/FragmentChangeManager;->initFragments()V
    return-void
.end method

.method private initFragments()V
  .registers 5
  .line 26
    iget-object v0, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/fragment/app/Fragment;
  .line 27
    iget-object v2, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragmentManager:Landroidx/fragment/app/FragmentManager;
    invoke-virtual { v2 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object v2
    iget v3, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mContainerViewId:I
    invoke-virtual { v2, v3, v1 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
    move-result-object v1
    invoke-virtual { v1 }, Landroidx/fragment/app/FragmentTransaction;->commit()I
    goto :L0
  :L1
    const/4 v0, 0
  .line 30
    invoke-virtual { p0, v0 }, Lcom/flyco/tablayout/utils/FragmentChangeManager;->setFragments(I)V
    return-void
.end method

.method public getCurrentFragment()Landroidx/fragment/app/Fragment;
  .registers 3
  .line 53
    iget-object v0, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragments:Ljava/util/ArrayList;
    iget v1, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mCurrentTab:I
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/fragment/app/Fragment;
    return-object v0
.end method

.method public getCurrentTab()I
  .registers 2
  .line 49
    iget v0, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mCurrentTab:I
    return v0
.end method

.method public setFragments(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "index"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  :L0
  .line 35
    iget-object v1, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragments:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v0, v1, :L3
  .line 36
    iget-object v1, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragmentManager:Landroidx/fragment/app/FragmentManager;
    invoke-virtual { v1 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object v1
  .line 37
    iget-object v2, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mFragments:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/fragment/app/Fragment;
    if-ne v0, p1, :L1
  .line 39
    invoke-virtual { v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
    goto :L2
  :L1
  .line 41
    invoke-virtual { v1, v2 }, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;
  :L2
  .line 43
    invoke-virtual { v1 }, Landroidx/fragment/app/FragmentTransaction;->commit()I
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 45
    iput p1, p0, Lcom/flyco/tablayout/utils/FragmentChangeManager;->mCurrentTab:I
    return-void
.end method
