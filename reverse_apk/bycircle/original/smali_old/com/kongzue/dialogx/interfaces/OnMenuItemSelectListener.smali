.class public abstract Lcom/kongzue/dialogx/interfaces/OnMenuItemSelectListener;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
.source "OnMenuItemSelectListener.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<D:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
    "TD;>;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "dialog",
      "text",
      "index"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Ljava/lang/CharSequence;",
      "I)Z"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
    const/4 p1, 1
    return p1
.end method

.method public onMultiItemSelect(Ljava/lang/Object;[Ljava/lang/CharSequence;[I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "dialog",
      "text",
      "indexArray"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;[",
      "Ljava/lang/CharSequence;",
      "[I)V"
    }
  .end annotation
  .registers 4
    return-void
.end method

.method public onOneItemSelect(Ljava/lang/Object;Ljava/lang/CharSequence;IZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "dialog",
      "text",
      "index",
      "select"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Ljava/lang/CharSequence;",
      "IZ)V"
    }
  .end annotation
  .registers 5
    return-void
.end method
