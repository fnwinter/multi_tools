.class Landroidx/transition/Transition$ArrayListManager;
.super Ljava/lang/Object;
.source "Transition.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/Transition;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ArrayListManager"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 2606
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static add(Ljava/util/ArrayList;Ljava/lang/Object;)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/ArrayList<",
      "TT;>;TT;)",
      "Ljava/util/ArrayList<",
      "TT;>;"
    }
  .end annotation
  .registers 3
    if-nez p0, :L0
  .line 2618
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
  :L0
  .line 2620
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 2621
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L1
    return-object p0
.end method

.method static remove(Ljava/util/ArrayList;Ljava/lang/Object;)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/ArrayList<",
      "TT;>;TT;)",
      "Ljava/util/ArrayList<",
      "TT;>;"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
  .line 2633
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 2634
    invoke-virtual { p0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p0, 0
  :L0
    return-object p0
.end method
