.class Lcom/hbb20/CountryCodeDialog$3;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnCancelListener;
.source "CountryCodeDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/hbb20/CountryCodeDialog;->openCountryCodeDialog(Lcom/hbb20/CountryCodePicker;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$codePicker:Lcom/hbb20/CountryCodePicker;

.method constructor <init>(Lcom/hbb20/CountryCodePicker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      "val$codePicker"
    }
  .end annotation
  .registers 2
  .line 228
    iput-object p1, p0, Lcom/hbb20/CountryCodeDialog$3;->val$codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogInterface"
    }
  .end annotation
  .registers 3
  .line 231
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    invoke-static { v0 }, Lcom/hbb20/CountryCodeDialog;->access$000(Landroid/content/Context;)V
  .line 232
    iget-object v0, p0, Lcom/hbb20/CountryCodeDialog$3;->val$codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogEventsListener()Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 233
    iget-object v0, p0, Lcom/hbb20/CountryCodeDialog$3;->val$codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogEventsListener()Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/hbb20/CountryCodePicker$DialogEventsListener;->onCcpDialogCancel(Landroid/content/DialogInterface;)V
  :L0
    return-void
.end method
