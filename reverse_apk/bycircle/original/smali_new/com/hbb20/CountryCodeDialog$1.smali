.class Lcom/hbb20/CountryCodeDialog$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "CountryCodeDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/hbb20/CountryCodeDialog;->openCountryCodeDialog(Lcom/hbb20/CountryCodePicker;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 142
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
  .registers 2
  .line 145
    sget-object p1, Lcom/hbb20/CountryCodeDialog;->dialog:Landroid/app/Dialog;
    invoke-virtual { p1 }, Landroid/app/Dialog;->dismiss()V
    return-void
.end method
