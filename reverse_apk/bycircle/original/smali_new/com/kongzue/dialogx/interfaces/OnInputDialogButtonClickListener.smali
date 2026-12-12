.class public interface abstract Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
.source "OnInputDialogButtonClickListener.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<D:",
    "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;"
  }
.end annotation

.method public abstract onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "dialog",
      "v",
      "inputStr"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Landroid/view/View;",
      "Ljava/lang/String;",
      ")Z"
    }
  .end annotation
.end method
