.class public final Landroidx/room/util/TableInfo$Index;
.super Ljava/lang/Object;
.source "TableInfo.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/util/TableInfo;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Index"
.end annotation

.field public final static DEFAULT_PREFIX:Ljava/lang/String; = "index_"

.field public final columns:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public final name:Ljava/lang/String;

.field public final orders:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public final unique:Z

.method public constructor <init>(Ljava/lang/String;ZLjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Z",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 685
    invoke-direct { p0, p1, p2, p3, v0 }, Landroidx/room/util/TableInfo$Index;-><init>(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Z",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 688
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 689
    iput-object p1, p0, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
  .line 690
    iput-boolean p2, p0, Landroidx/room/util/TableInfo$Index;->unique:Z
  .line 691
    iput-object p3, p0, Landroidx/room/util/TableInfo$Index;->columns:Ljava/util/List;
    if-eqz p4, :L0
  .line 692
    invoke-interface { p4 }, Ljava/util/List;->size()I
    move-result p1
    if-nez p1, :L1
  :L0
  .line 693
    invoke-interface { p3 }, Ljava/util/List;->size()I
    move-result p1
    sget-object p2, Landroidx/room/Index$Order;->ASC:Landroidx/room/Index$Order;
    invoke-virtual { p2 }, Landroidx/room/Index$Order;->name()Ljava/lang/String;
    move-result-object p2
    invoke-static { p1, p2 }, Ljava/util/Collections;->nCopies(ILjava/lang/Object;)Ljava/util/List;
    move-result-object p4
  :L1
  .line 694
    iput-object p4, p0, Landroidx/room/util/TableInfo$Index;->orders:Ljava/util/List;
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
    if-ne p0, p1, :L0
    const/4 p1, 1
    return p1
  :L0
  .line 700
    instance-of v0, p1, Landroidx/room/util/TableInfo$Index;
    const/4 v1, 0
    if-nez v0, :L1
    return v1
  :L1
  .line 702
    check-cast p1, Landroidx/room/util/TableInfo$Index;
  .line 703
    iget-boolean v0, p0, Landroidx/room/util/TableInfo$Index;->unique:Z
    iget-boolean v2, p1, Landroidx/room/util/TableInfo$Index;->unique:Z
    if-eq v0, v2, :L2
    return v1
  :L2
  .line 706
    iget-object v0, p0, Landroidx/room/util/TableInfo$Index;->columns:Ljava/util/List;
    iget-object v2, p1, Landroidx/room/util/TableInfo$Index;->columns:Ljava/util/List;
    invoke-virtual { v0, v2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    return v1
  :L3
  .line 709
    iget-object v0, p0, Landroidx/room/util/TableInfo$Index;->orders:Ljava/util/List;
    iget-object v2, p1, Landroidx/room/util/TableInfo$Index;->orders:Ljava/util/List;
    invoke-virtual { v0, v2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    return v1
  :L4
  .line 712
    iget-object v0, p0, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
    const-string v1, "index_"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L5
  .line 713
    iget-object p1, p1, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
    invoke-virtual { p1, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p1
    return p1
  :L5
  .line 715
    iget-object v0, p0, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
    iget-object p1, p1, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public hashCode()I
  .registers 3
  .line 722
    iget-object v0, p0, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
    const-string v1, "index_"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 723
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v0
    goto :L1
  :L0
  .line 725
    iget-object v0, p0, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
  :L1
    mul-int/lit8 v0, v0, 31
  .line 727
    iget-boolean v1, p0, Landroidx/room/util/TableInfo$Index;->unique:Z
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 728
    iget-object v1, p0, Landroidx/room/util/TableInfo$Index;->columns:Ljava/util/List;
    invoke-virtual { v1 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 729
    iget-object v1, p0, Landroidx/room/util/TableInfo$Index;->orders:Ljava/util/List;
    invoke-virtual { v1 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 735
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Index{name='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Landroidx/room/util/TableInfo$Index;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', unique="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Landroidx/room/util/TableInfo$Index;->unique:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", columns="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/TableInfo$Index;->columns:Ljava/util/List;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", orders="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/TableInfo$Index;->orders:Ljava/util/List;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
