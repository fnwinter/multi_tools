.class Lcom/hbb20/CountryCodeDialog$2;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnDismissListener;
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
  .line 218
    iput-object p1, p0, Lcom/hbb20/CountryCodeDialog$2;->val$codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogInterface"
    }
  .end annotation
  .registers 3
  .line 221
    sget-object v0, Lcom/hbb20/CountryCodeDialog;->context:Landroid/content/Context;
    invoke-static { v0 }, Lcom/hbb20/CountryCodeDialog;->access$000(Landroid/content/Context;)V
  .line 222
    iget-object v0, p0, Lcom/hbb20/CountryCodeDialog$2;->val$codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogEventsListener()Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 223
    iget-object v0, p0, Lcom/hbb20/CountryCodeDialog$2;->val$codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogEventsListener()Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/hbb20/CountryCodePicker$DialogEventsListener;->onCcpDialogDismiss(Landroid/content/DialogInterface;)V
  :L0
    return-void
.end method
