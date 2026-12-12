.class public abstract Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;
.super Ljava/lang/Object;
.source "VisibilityAnimationManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "AbsBuilder"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field protected hideAnimatorResource:I

.field protected hideDelay:I

.field protected pivotX:F

.field protected pivotY:F

.field protected showAnimatorResource:I

.field protected final view:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 3
  .line 86
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 80
    sget v0, Lcom/hbb20/R$animator;->fastscroll__default_show:I
    iput v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->showAnimatorResource:I
  .line 81
    sget v0, Lcom/hbb20/R$animator;->fastscroll__default_hide:I
    iput v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->hideAnimatorResource:I
    const/16 v0, 1000
  .line 82
    iput v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->hideDelay:I
    const/high16 v0, 16128
  .line 83
    iput v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->pivotX:F
  .line 84
    iput v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->pivotY:F
  .line 87
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->view:Landroid/view/View;
    return-void
.end method

.method public abstract build()Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
.end method

.method public withHideAnimator(I)Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "hideAnimatorResource"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 96
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->hideAnimatorResource:I
    return-object p0
.end method

.method public withHideDelay(I)Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "hideDelay"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 101
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->hideDelay:I
    return-object p0
.end method

.method public withPivotX(F)Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "pivotX"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(F)",
      "Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 106
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->pivotX:F
    return-object p0
.end method

.method public withPivotY(F)Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "pivotY"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(F)",
      "Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 111
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->pivotY:F
    return-object p0
.end method

.method public withShowAnimator(I)Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showAnimatorResource"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 91
    iput p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;->showAnimatorResource:I
    return-object p0
.end method
