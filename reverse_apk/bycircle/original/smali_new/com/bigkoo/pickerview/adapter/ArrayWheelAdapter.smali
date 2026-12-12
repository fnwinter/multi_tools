.class public Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/adapter/WheelAdapter;
.source "ArrayWheelAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/contrarywind/adapter/WheelAdapter;"
  }
.end annotation

.field private items:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 22
    iput-object p1, p0, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;->items:Ljava/util/List;
    return-void
.end method

.method public getItem(I)Ljava/lang/Object;
  .registers 3
    if-ltz p1, :L0
  .line 28
    iget-object v0, p0, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
  .line 29
    iget-object v0, p0, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L0
  .line 31
    const-string p1, ""
    return-object p1
.end method

.method public getItemsCount()I
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
  .registers 3
  .line 41
    iget-object v0, p0, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
    move-result p1
    return p1
.end method
