.class Lcom/google/android/material/card/MaterialCardViewHelper$1;
.super Landroid/graphics/drawable/InsetDrawable;
.source "MaterialCardViewHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/card/MaterialCardViewHelper;->insetDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/card/MaterialCardViewHelper;

.method constructor <init>(Lcom/google/android/material/card/MaterialCardViewHelper;Landroid/graphics/drawable/Drawable;IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      null,
      null,
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 13
  .line 579
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper$1;->this$0:Lcom/google/android/material/card/MaterialCardViewHelper;
    move-object v0, p0
    move-object v1, p2
    move v2, p3
    move v3, p4
    move v4, p5
    move v5, p6
    invoke-direct/range { v0 .. v5 }, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V
    return-void
.end method

.method public getMinimumHeight()I
  .registers 2
    const/4 v0, -1
    return v0
.end method

.method public getMinimumWidth()I
  .registers 2
    const/4 v0, -1
    return v0
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
  .registers 2
    const/4 p1, 0
    return p1
.end method
