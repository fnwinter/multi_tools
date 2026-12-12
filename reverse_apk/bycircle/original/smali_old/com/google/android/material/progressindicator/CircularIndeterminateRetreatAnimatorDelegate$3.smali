.class Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate$3;
.super Landroid/util/Property;
.source "CircularIndeterminateRetreatAnimatorDelegate.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/util/Property<",
    "Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;",
    "Ljava/lang/Float;",
    ">;"
  }
.end annotation

.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
  .registers 3
  .line 272
    invoke-direct { p0, p1, p2 }, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    return-void
.end method

.method public get(Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;)Ljava/lang/Float;
  .registers 2
  .line 275
    invoke-static { p1 }, Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;->access$300(Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;)F
    move-result p1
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
  .line 272
    check-cast p1, Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate$3;->get(Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;)Ljava/lang/Float;
    move-result-object p1
    return-object p1
.end method

.method public set(Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;Ljava/lang/Float;)V
  .registers 3
  .line 280
    invoke-virtual { p2 }, Ljava/lang/Float;->floatValue()F
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;->setAnimationFraction(F)V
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
  .line 272
    check-cast p1, Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;
    check-cast p2, Ljava/lang/Float;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate$3;->set(Lcom/google/android/material/progressindicator/CircularIndeterminateRetreatAnimatorDelegate;Ljava/lang/Float;)V
    return-void
.end method
