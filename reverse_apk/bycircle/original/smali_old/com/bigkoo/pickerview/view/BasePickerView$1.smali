.class Lcom/bigkoo/pickerview/view/BasePickerView$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BasePickerView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bigkoo/pickerview/view/BasePickerView;->initViews()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/bigkoo/pickerview/view/BasePickerView;

.method constructor <init>(Lcom/bigkoo/pickerview/view/BasePickerView;)V
  .registers 2
  .line 74
    iput-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$1;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 2
  .line 77
    iget-object p1, p0, Lcom/bigkoo/pickerview/view/BasePickerView$1;->this$0:Lcom/bigkoo/pickerview/view/BasePickerView;
    invoke-virtual { p1 }, Lcom/bigkoo/pickerview/view/BasePickerView;->dismiss()V
    return-void
.end method
