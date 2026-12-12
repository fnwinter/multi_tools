.class Lcom/bigkoo/pickerview/view/WheelOptions$5;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/listener/OnItemSelectedListener;
.source "WheelOptions.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bigkoo/pickerview/view/WheelOptions;->setNPicker(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bigkoo/pickerview/view/WheelOptions;

.method constructor <init>(Lcom/bigkoo/pickerview/view/WheelOptions;)V
  .registers 2
  .line 196
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelOptions$5;->this$0:Lcom/bigkoo/pickerview/view/WheelOptions;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(I)V
  .registers 5
  .line 199
    iget-object v0, p0, Lcom/bigkoo/pickerview/view/WheelOptions$5;->this$0:Lcom/bigkoo/pickerview/view/WheelOptions;
    invoke-static { v0 }, Lcom/bigkoo/pickerview/view/WheelOptions;->access$100(Lcom/bigkoo/pickerview/view/WheelOptions;)Lcom/bigkoo/pickerview/listener/OnOptionsSelectChangeListener;
    move-result-object v0
    iget-object v1, p0, Lcom/bigkoo/pickerview/view/WheelOptions$5;->this$0:Lcom/bigkoo/pickerview/view/WheelOptions;
    invoke-static { v1 }, Lcom/bigkoo/pickerview/view/WheelOptions;->access$200(Lcom/bigkoo/pickerview/view/WheelOptions;)Lcom/contrarywind/view/WheelView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v1
    iget-object v2, p0, Lcom/bigkoo/pickerview/view/WheelOptions$5;->this$0:Lcom/bigkoo/pickerview/view/WheelOptions;
    invoke-static { v2 }, Lcom/bigkoo/pickerview/view/WheelOptions;->access$700(Lcom/bigkoo/pickerview/view/WheelOptions;)Lcom/contrarywind/view/WheelView;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/contrarywind/view/WheelView;->getCurrentItem()I
    move-result v2
    invoke-interface { v0, v1, p1, v2 }, Lcom/bigkoo/pickerview/listener/OnOptionsSelectChangeListener;->onOptionsSelectChanged(III)V
    return-void
.end method
