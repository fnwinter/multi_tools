.class Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;
.source "ExtendedFloatingActionButton.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;

.method constructor <init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 248
    iput-object p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;->this$0:Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getHeight()I
  .registers 2
  .line 256
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;->this$0:Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;
    invoke-virtual { v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getCollapsedSize()I
    move-result v0
    return v0
.end method

.method public getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .line 271
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;->getHeight()I
    move-result v2
    invoke-direct { v0, v1, v2 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method public getPaddingEnd()I
  .registers 2
  .line 266
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;->this$0:Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;
    invoke-virtual { v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getCollapsedPadding()I
    move-result v0
    return v0
.end method

.method public getPaddingStart()I
  .registers 2
  .line 261
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;->this$0:Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;
    invoke-virtual { v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getCollapsedPadding()I
    move-result v0
    return v0
.end method

.method public getWidth()I
  .registers 2
  .line 251
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;->this$0:Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;
    invoke-virtual { v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getCollapsedSize()I
    move-result v0
    return v0
.end method
