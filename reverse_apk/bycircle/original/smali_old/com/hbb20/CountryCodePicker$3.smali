.class Lcom/hbb20/CountryCodePicker$3;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/hbb20/CountryCodePicker;->updateValidityTextWatcher()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/hbb20/CountryCodePicker;

.method constructor <init>(Lcom/hbb20/CountryCodePicker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 1179
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker$3;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .registers 3
  .line 1192
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker$3;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-static { p1 }, Lcom/hbb20/CountryCodePicker;->access$300(Lcom/hbb20/CountryCodePicker;)Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
    move-result-object p1
    if-eqz p1, :L0
  .line 1194
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker$3;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->isValidFullNumber()Z
    move-result p1
  .line 1195
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$3;->this$0:Lcom/hbb20/CountryCodePicker;
    iget-boolean v0, v0, Lcom/hbb20/CountryCodePicker;->reportedValidity:Z
    if-eq p1, v0, :L0
  .line 1196
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$3;->this$0:Lcom/hbb20/CountryCodePicker;
    iput-boolean p1, v0, Lcom/hbb20/CountryCodePicker;->reportedValidity:Z
  .line 1197
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker$3;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-static { p1 }, Lcom/hbb20/CountryCodePicker;->access$300(Lcom/hbb20/CountryCodePicker;)Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
    move-result-object p1
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$3;->this$0:Lcom/hbb20/CountryCodePicker;
    iget-boolean v0, v0, Lcom/hbb20/CountryCodePicker;->reportedValidity:Z
    invoke-interface { p1, v0 }, Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;->onValidityChanged(Z)V
  :L0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "s",
      "start",
      "count",
      "after"
    }
  .end annotation
  .registers 5
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "s",
      "start",
      "before",
      "count"
    }
  .end annotation
  .registers 5
    return-void
.end method
