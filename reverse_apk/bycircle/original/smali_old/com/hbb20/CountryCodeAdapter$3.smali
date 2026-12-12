.class Lcom/hbb20/CountryCodeAdapter$3;
.super Ljava/lang/Object;
.implements Landroid/widget/TextView$OnEditorActionListener;
.source "CountryCodeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/hbb20/CountryCodeAdapter;->setTextWatcher()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/hbb20/CountryCodeAdapter;

.method constructor <init>(Lcom/hbb20/CountryCodeAdapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 99
    iput-object p1, p0, Lcom/hbb20/CountryCodeAdapter$3;->this$0:Lcom/hbb20/CountryCodeAdapter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "v",
      "actionId",
      "event"
    }
  .end annotation
  .registers 4
    const/4 p1, 3
    const/4 p3, 0
    if-ne p2, p1, :L0
  .line 103
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$3;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object p1, p1, Lcom/hbb20/CountryCodeAdapter;->context:Landroid/content/Context;
    const-string p2, "input_method"
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/inputmethod/InputMethodManager;
  .line 104
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$3;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object p2, p2, Lcom/hbb20/CountryCodeAdapter;->editText_search:Landroid/widget/EditText;
    invoke-virtual { p2 }, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;
    move-result-object p2
    invoke-virtual { p1, p2, p3 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    const/4 p1, 1
    return p1
  :L0
    return p3
.end method
