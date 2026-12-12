.class Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$8;
.super Landroid/util/Property;
.source "ExtendedFloatingActionButton.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/util/Property<",
    "Landroid/view/View;",
    "Ljava/lang/Float;",
    ">;"
  }
.end annotation

.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
  .registers 3
  .line 990
    invoke-direct { p0, p1, p2 }, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    return-void
.end method

.method public get(Landroid/view/View;)Ljava/lang/Float;
  .registers 2
  .line 1003
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingStart()I
    move-result p1
    int-to-float p1, p1
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 990
    check-cast p1, Landroid/view/View;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$8;->get(Landroid/view/View;)Ljava/lang/Float;
    move-result-object p1
    return-object p1
.end method

.method public set(Landroid/view/View;Ljava/lang/Float;)V
  .registers 6
  .line 994
    invoke-virtual { p2 }, Ljava/lang/Float;->intValue()I
    move-result p2
  .line 995
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingTop()I
    move-result v0
  .line 996
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingEnd()I
    move-result v1
  .line 997
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingBottom()I
    move-result v2
  .line 993
    invoke-virtual { p1, p2, v0, v1, v2 }, Landroid/view/View;->setPaddingRelative(IIII)V
    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 990
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/lang/Float;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$8;->set(Landroid/view/View;Ljava/lang/Float;)V
    return-void
.end method
