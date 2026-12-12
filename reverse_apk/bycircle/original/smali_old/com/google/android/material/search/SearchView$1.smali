.class Lcom/google/android/material/search/SearchView$1;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "SearchView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/search/SearchView;->setUpClearButton()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/search/SearchView;

.method constructor <init>(Lcom/google/android/material/search/SearchView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 414
    iput-object p1, p0, Lcom/google/android/material/search/SearchView$1;->this$0:Lcom/google/android/material/search/SearchView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 2
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .line 420
    iget-object p2, p0, Lcom/google/android/material/search/SearchView$1;->this$0:Lcom/google/android/material/search/SearchView;
    iget-object p2, p2, Lcom/google/android/material/search/SearchView;->clearButton:Landroid/widget/ImageButton;
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p1
    if-lez p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
    const/16 p1, 8
  :L1
    invoke-virtual { p2, p1 }, Landroid/widget/ImageButton;->setVisibility(I)V
    return-void
.end method
