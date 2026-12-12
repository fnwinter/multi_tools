.class Lcom/hbb20/CountryCodeAdapter$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "CountryCodeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/hbb20/CountryCodeAdapter;->onBindViewHolder(Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/hbb20/CountryCodeAdapter;

.field final synthetic val$i:I

.method constructor <init>(Lcom/hbb20/CountryCodeAdapter;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$i"
    }
  .end annotation
  .registers 3
  .line 176
    iput-object p1, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iput p2, p0, Lcom/hbb20/CountryCodeAdapter$4;->val$i:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 5
  .line 179
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v0, v0, Lcom/hbb20/CountryCodeAdapter;->filteredCountries:Ljava/util/List;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v0, v0, Lcom/hbb20/CountryCodeAdapter;->filteredCountries:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget v1, p0, Lcom/hbb20/CountryCodeAdapter$4;->val$i:I
    if-le v0, v1, :L0
  .line 180
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v0, v0, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    iget-object v1, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v1, v1, Lcom/hbb20/CountryCodeAdapter;->filteredCountries:Ljava/util/List;
    iget v2, p0, Lcom/hbb20/CountryCodeAdapter$4;->val$i:I
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->onUserTappedCountry(Lcom/hbb20/CCPCountry;)V
  :L0
    if-eqz p1, :L1
  .line 182
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v0, v0, Lcom/hbb20/CountryCodeAdapter;->filteredCountries:Ljava/util/List;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v0, v0, Lcom/hbb20/CountryCodeAdapter;->filteredCountries:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget v1, p0, Lcom/hbb20/CountryCodeAdapter$4;->val$i:I
    if-le v0, v1, :L1
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v0, v0, Lcom/hbb20/CountryCodeAdapter;->filteredCountries:Ljava/util/List;
    iget v1, p0, Lcom/hbb20/CountryCodeAdapter$4;->val$i:I
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L1
  .line 183
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v0, v0, Lcom/hbb20/CountryCodeAdapter;->context:Landroid/content/Context;
    const-string v1, "input_method"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
  .line 184
    invoke-virtual { p1 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object p1
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  .line 185
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$4;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object p1, p1, Lcom/hbb20/CountryCodeAdapter;->dialog:Landroid/app/Dialog;
    invoke-virtual { p1 }, Landroid/app/Dialog;->dismiss()V
  :L1
    return-void
.end method
