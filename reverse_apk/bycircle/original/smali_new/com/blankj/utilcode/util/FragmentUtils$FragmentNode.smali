.class public Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;
.super Ljava/lang/Object;
.source "FragmentUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/FragmentUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "FragmentNode"
.end annotation

.field final fragment:Landroidx/fragment/app/Fragment;

.field final next:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroidx/fragment/app/Fragment;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/fragment/app/Fragment;",
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 1853
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1854
    iput-object p1, p0, Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;->fragment:Landroidx/fragment/app/Fragment;
  .line 1855
    iput-object p2, p0, Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;->next:Ljava/util/List;
    return-void
.end method

.method public getFragment()Landroidx/fragment/app/Fragment;
  .registers 2
  .line 1859
    iget-object v0, p0, Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;->fragment:Landroidx/fragment/app/Fragment;
    return-object v0
.end method

.method public getNext()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1863
    iget-object v0, p0, Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;->next:Ljava/util/List;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 1868
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;->fragment:Landroidx/fragment/app/Fragment;
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "->"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 1870
    iget-object v1, p0, Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;->next:Ljava/util/List;
    if-eqz v1, :L1
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
    goto :L1
  :L0
    iget-object v1, p0, Lcom/blankj/utilcode/util/FragmentUtils$FragmentNode;->next:Ljava/util/List;
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L2
  :L1
    const-string v1, "no child"
  :L2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
