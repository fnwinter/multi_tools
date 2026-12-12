.class public interface abstract Lcom/hbb20/CountryCodePicker$DialogEventsListener;
.super Ljava/lang/Object;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodePicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "DialogEventsListener"
.end annotation

.method public abstract onCcpDialogCancel(Landroid/content/DialogInterface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogInterface"
    }
  .end annotation
.end method

.method public abstract onCcpDialogDismiss(Landroid/content/DialogInterface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogInterface"
    }
  .end annotation
.end method

.method public abstract onCcpDialogOpen(Landroid/app/Dialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialog"
    }
  .end annotation
.end method
