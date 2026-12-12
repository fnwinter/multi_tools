.class public Lcom/wynsbin/vciv/DataBinderMapperImpl;
.super Landroidx/databinding/DataBinderMapper;
.source "DataBinderMapperImpl.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerLayoutIdLookup;,
    Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerBrLookup;
  }
.end annotation

.field private final static INTERNAL_LAYOUT_ID_LOOKUP:Landroid/util/SparseIntArray;

.method static constructor <clinit>()V
  .registers 2
  .line 19
    new-instance v0, Landroid/util/SparseIntArray;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Landroid/util/SparseIntArray;-><init>(I)V
    sput-object v0, Lcom/wynsbin/vciv/DataBinderMapperImpl;->INTERNAL_LAYOUT_ID_LOOKUP:Landroid/util/SparseIntArray;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Landroidx/databinding/DataBinderMapper;-><init>()V
    return-void
.end method

.method public collectDependencies()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Landroidx/databinding/DataBinderMapper;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 70
    new-instance v0, Ljava/util/ArrayList;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
  .line 71
    new-instance v1, Landroidx/databinding/library/baseAdapters/DataBinderMapperImpl;
    invoke-direct { v1 }, Landroidx/databinding/library/baseAdapters/DataBinderMapperImpl;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method public convertBrIdToString(I)Ljava/lang/String;
  .registers 3
  .line 64
    sget-object v0, Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerBrLookup;->sKeys:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
.end method

.method public getDataBinder(Landroidx/databinding/DataBindingComponent;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;
  .registers 4
  .line 26
    sget-object p1, Lcom/wynsbin/vciv/DataBinderMapperImpl;->INTERNAL_LAYOUT_ID_LOOKUP:Landroid/util/SparseIntArray;
    invoke-virtual { p1, p3 }, Landroid/util/SparseIntArray;->get(I)I
    move-result p1
    if-lez p1, :L1
  .line 28
    invoke-virtual { p2 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p1
    if-eqz p1, :L0
    goto :L1
  :L0
  .line 30
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "view must have a tag"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public getDataBinder(Landroidx/databinding/DataBindingComponent;[Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;
  .registers 5
    const/4 p1, 0
    if-eqz p2, :L2
  .line 38
    array-length v0, p2
    if-nez v0, :L0
    goto :L2
  :L0
  .line 41
    sget-object v0, Lcom/wynsbin/vciv/DataBinderMapperImpl;->INTERNAL_LAYOUT_ID_LOOKUP:Landroid/util/SparseIntArray;
    invoke-virtual { v0, p3 }, Landroid/util/SparseIntArray;->get(I)I
    move-result p3
    if-lez p3, :L2
    const/4 p3, 0
  .line 43
    aget-object p2, p2, p3
    invoke-virtual { p2 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p2
    if-eqz p2, :L1
    goto :L2
  :L1
  .line 45
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "view must have a tag"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    return-object p1
.end method

.method public getLayoutId(Ljava/lang/String;)I
  .registers 4
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
  .line 58
    sget-object v1, Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerLayoutIdLookup;->sKeys:Ljava/util/HashMap;
    invoke-virtual { v1, p1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    if-nez p1, :L1
    goto :L2
  :L1
  .line 59
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L2
    return v0
.end method
