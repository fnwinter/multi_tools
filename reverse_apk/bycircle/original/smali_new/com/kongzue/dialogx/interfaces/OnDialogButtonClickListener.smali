.class public interface abstract Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
.source "OnDialogButtonClickListener.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<D:",
    "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;"
  }
.end annotation

.method public abstract onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "v"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Landroid/view/View;",
      ")Z"
    }
  .end annotation
.end method
