.class Lcom/bigkoo/pickerview/view/WheelTime$5;
.super Ljava/lang/Object;
.implements Lcom/contrarywind/listener/OnItemSelectedListener;
.source "WheelTime.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bigkoo/pickerview/view/WheelTime;->setChangedListener(Lcom/contrarywind/view/WheelView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bigkoo/pickerview/view/WheelTime;

.method constructor <init>(Lcom/bigkoo/pickerview/view/WheelTime;)V
  .registers 2
  .line 524
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime$5;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(I)V
  .registers 2
  .line 527
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/WheelTime$5;->this$0:Lcom/bigkoo/pickerview/view/WheelTime;
    invoke-static { p1 }, Lcom/bigkoo/pickerview/view/WheelTime;->access$300(Lcom/bigkoo/pickerview/view/WheelTime;)Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/bigkoo/pickerview/listener/ISelectTimeCallback;->onTimeSelectChanged()V
    return-void
.end method
