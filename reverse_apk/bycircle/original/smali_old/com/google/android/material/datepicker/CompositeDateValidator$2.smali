.class Lcom/google/android/material/datepicker/CompositeDateValidator$2;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/datepicker/CompositeDateValidator$Operator;
.source "CompositeDateValidator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/datepicker/CompositeDateValidator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getId()I
  .registers 2
    const/4 v0, 2
    return v0
.end method

.method public isValid(Ljava/util/List;J)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/datepicker/CalendarConstraints$DateValidator;",
      ">;J)Z"
    }
  .end annotation
  .registers 5
  .line 70
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/datepicker/CalendarConstraints$DateValidator;
    if-nez v0, :L1
    goto :L0
  :L1
  .line 74
    invoke-interface { v0, p2, p3 }, Lcom/google/android/material/datepicker/CalendarConstraints$DateValidator;->isValid(J)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L2
    const/4 p1, 1
    return p1
.end method
