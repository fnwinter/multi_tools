.class Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;
.super Ljava/lang/Object;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.source "MaterialAutoCompleteTextView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;

.method constructor <init>(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 155
    iput-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/AdapterView<",
      "*>;",
      "Landroid/view/View;",
      "IJ)V"
    }
  .end annotation
  .registers 12
  .line 159
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    if-gez p3, :L0
    invoke-static { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$000(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/appcompat/widget/ListPopupWindow;->getSelectedItem()Ljava/lang/Object;
    move-result-object p1
    goto :L1
  :L0
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object p1
    invoke-interface { p1, p3 }, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;
    move-result-object p1
  :L1
  .line 161
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$100(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;Ljava/lang/Object;)Ljava/lang/CharSequence;
    move-result-object p1
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setText(Ljava/lang/CharSequence;Z)V
  .line 163
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;
    move-result-object v0
    if-eqz v0, :L4
    if-eqz p2, :L2
    if-gez p3, :L3
  :L2
  .line 166
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$000(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/appcompat/widget/ListPopupWindow;->getSelectedView()Landroid/view/View;
    move-result-object p2
  .line 167
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$000(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/appcompat/widget/ListPopupWindow;->getSelectedItemPosition()I
    move-result p3
  .line 168
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$000(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/appcompat/widget/ListPopupWindow;->getSelectedItemId()J
    move-result-wide p4
  :L3
    move-object v2, p2
    move v3, p3
    move-wide v4, p4
  .line 170
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 171
    invoke-static { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$000(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/appcompat/widget/ListPopupWindow;->getListView()Landroid/widget/ListView;
    move-result-object v1
  .line 170
    invoke-interface/range { v0 .. v5 }, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  :L4
  .line 174
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$000(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/appcompat/widget/ListPopupWindow;->dismiss()V
    return-void
.end method
