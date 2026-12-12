.class public Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/adapter/WheelAdapter;
.source "NumericWheelAdapter.java"

.field private maxValue:I

.field private minValue:I

.method public constructor <init>(II)V
  .registers 3
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    iput p1, p0, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;->minValue:I
  .line 21
    iput p2, p0, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;->maxValue:I
    return-void
.end method

.method public getItem(I)Ljava/lang/Object;
  .registers 3
    if-ltz p1, :L0
  .line 26
    invoke-virtual { p0 }, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;->getItemsCount()I
    move-result v0
    if-ge p1, v0, :L0
  .line 27
    iget v0, p0, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;->minValue:I
    add-int/2addr v0, p1
  .line 28
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
  .line 30
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public getItemsCount()I
  .registers 3
  .line 35
    iget v0, p0, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;->maxValue:I
    iget v1, p0, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;->minValue:I
    sub-int/2addr v0, v1
    add-int/lit8 v0, v0, 1
    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 41
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    iget v0, p0, Lcom/bigkoo/pickerview/adapter/NumericWheelAdapter;->minValue:I
  :L1
    sub-int/2addr p1, v0
    return p1
  :L2
    const/4 p1, -1
    return p1
.end method
