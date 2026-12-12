.class Lcom/hbb20/CountryCodePicker$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodePicker;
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
  .line 137
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker$1;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
  .line 140
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$1;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-static { v0 }, Lcom/hbb20/CountryCodePicker;->access$000(Lcom/hbb20/CountryCodePicker;)Landroid/view/View$OnClickListener;
    move-result-object v0
    if-nez v0, :L2
  .line 141
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker$1;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->isCcpClickable()Z
    move-result p1
    if-eqz p1, :L1
  .line 142
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker$1;->this$0:Lcom/hbb20/CountryCodePicker;
    iget-boolean p1, p1, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
    if-eqz p1, :L0
  .line 143
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker$1;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryNameCode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/hbb20/CountryCodePicker;->launchCountrySelectionDialog(Ljava/lang/String;)V
    return-void
  :L0
  .line 145
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker$1;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->launchCountrySelectionDialog()V
  :L1
    return-void
  :L2
  .line 149
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$1;->this$0:Lcom/hbb20/CountryCodePicker;
    invoke-static { v0 }, Lcom/hbb20/CountryCodePicker;->access$000(Lcom/hbb20/CountryCodePicker;)Landroid/view/View$OnClickListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V
    return-void
.end method
