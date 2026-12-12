.class Lcom/bigkoo/pickerview/view/BasePickerView$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "BasePickerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bigkoo/pickerview/view/BasePickerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bigkoo/pickerview/view/BasePickerView;

.method constructor <init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
  .registers 2
  .line 298
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$5;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 3
  .line 301
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-nez p1, :L0
  .line 302
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$5;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-virtual { p1 }, Lcom/bigkoo/pickerview/view/BasePickerView;->dismiss()V
  :L0
    const/4 p1, 0
    return p1
.end method
