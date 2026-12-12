.class Lcom/bigkoo/pickerview/view/WheelTime$1;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/listener/OnItemSelectedListener;
.source "WheelTime.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bigkoo/pickerview/view/WheelTime;->setLunar(IIIZIII)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bigkoo/pickerview/view/WheelTime;

.method constructor <init>(Lcom/bigkoo/pickerview/view/WheelTime;)V
  .registers 2
  .line 145
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(I)V
  .registers 6
  .line 148
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$000(Lcom/bigkoo/pickerview/view/WheelTime;)I
    move-result v0
    add-int/2addr p1, v0
  .line 150
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v0
    new-instance v1, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getMonths(I)Ljava/util/ArrayList;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 151
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v0
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-le v0, v1, :L0
  .line 152
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v0
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    add-int/lit8 v1, v1, 1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
    goto :L1
  :L0
  .line 154
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v0
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  :L1
  .line 157
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$200(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v0
  .line 159
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v1
    if-eqz v1, :L3
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-le v1, v2, :L3
  .line 160
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapMonth(I)I
    move-result v2
    add-int/lit8 v2, v2, 1
    if-ne v1, v2, :L2
  .line 161
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$200(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    new-instance v2, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapDays(I)I
    move-result v3
    invoke-static { v3 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getLunarDays(I)Ljava/util/ArrayList;
    move-result-object v3
    invoke-direct { v2, v3 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 162
    invoke-static { p1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->leapDays(I)I
    move-result p1
    goto :L4
  :L2
  .line 164
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$200(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    new-instance v2, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    iget-object v3, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v3 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v3
    invoke-static { p1, v3 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->monthDays(II)I
    move-result v3
    invoke-static { v3 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getLunarDays(I)Ljava/util/ArrayList;
    move-result-object v3
    invoke-direct { v2, v3 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 165
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    invoke-static { p1, v1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->monthDays(II)I
    move-result p1
    goto :L4
  :L3
  .line 168
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$200(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    new-instance v2, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;
    iget-object v3, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v3 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v3
    add-int/lit8 v3, v3, 1
    invoke-static { p1, v3 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->monthDays(II)I
    move-result v3
    invoke-static { v3 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->getLunarDays(I)Ljava/util/ArrayList;
    move-result-object v3
    invoke-direct { v2, v3 }, Lcom/bigkoo/pickerview/adapter/ArrayWheelAdapter;-><init>(Ljava/util/List;)V
    invoke-virtual { v1, v2 }, Lcom/contrarywind/view/WheelView;->setAdapter(Lcom/contrarywind/adapter/WheelAdapter;)V
  .line 169
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$100(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    add-int/lit8 v1, v1, 1
    invoke-static { p1, v1 }, Lcom/bigkoo/pickerview/utils/ChinaDate;->monthDays(II)I
    move-result p1
  :L4
    add-int/lit8 p1, p1, -1
    if-le v0, p1, :L5
  .line 173
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$200(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/contrarywind/view/WheelView;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/contrarywind/view/WheelView;->setCurrentItem(I)V
  :L5
  .line 176
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { p1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$300(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;
    move-result-object p1
    if-eqz p1, :L6
  .line 177
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime$1;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { p1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$300(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;->onTimeSelectChanged()V
  :L6
    return-void
.end method
