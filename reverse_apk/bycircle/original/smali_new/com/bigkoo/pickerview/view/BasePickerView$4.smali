.class Lcom/bigkoo/pickerview/view/BasePickerView$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnKeyListener;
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
  .line 259
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$4;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
  .registers 4
    const/4 p1, 4
    if-ne p2, p1, :L0
  .line 262
    invoke-virtual { p3 }, Landroid/view/KeyEvent;->getAction()I
    move-result p1
    if-nez p1, :L0
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$4;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-virtual { p1 }, Lcom/bigkoo/pickerview/view/BasePickerView;->isShowing()Z
    move-result p1
    if-eqz p1, :L0
  .line 263
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$4;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-virtual { p1 }, Lcom/bigkoo/pickerview/view/BasePickerView;->dismiss()V
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
