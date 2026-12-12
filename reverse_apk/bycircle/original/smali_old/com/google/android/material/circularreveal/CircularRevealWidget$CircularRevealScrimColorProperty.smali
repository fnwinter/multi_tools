.class public Lcom/google/android/material/circularreveal/CircularRevealWidget$CircularRevealScrimColorProperty;
.super Landroid/util/Property;
.source "CircularRevealWidget.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/circularreveal/CircularRevealWidget;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "CircularRevealScrimColorProperty"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/util/Property<",
    "Lcom/google/android/material/circularreveal/CircularRevealWidget;",
    "Ljava/lang/Integer;",
    ">;"
  }
.end annotation

.field public final static CIRCULAR_REVEAL_SCRIM_COLOR:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Lcom/google/android/material/circularreveal/CircularRevealWidget;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
  .line 230
    new-instance v0, Lcom/google/android/material/circularreveal/CircularRevealWidget$CircularRevealScrimColorProperty;
    const-string v1, "circularRevealScrimColor"
    invoke-direct { v0, v1 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$CircularRevealScrimColorProperty;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/google/android/material/circularreveal/CircularRevealWidget$CircularRevealScrimColorProperty;->CIRCULAR_REVEAL_SCRIM_COLOR:Landroid/util/Property;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
  .registers 3
  .line 234
    const-class v0, Ljava/lang/Integer;
    invoke-direct { p0, v0, p1 }, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    return-void
.end method

.method public get(Lcom/google/android/material/circularreveal/CircularRevealWidget;)Ljava/lang/Integer;
  .registers 2
  .line 240
    invoke-interface { p1 }, Lcom/google/android/material/circularreveal/CircularRevealWidget;->getCircularRevealScrimColor()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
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
  .line 228
    check-cast p1, Lcom/google/android/material/circularreveal/CircularRevealWidget;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$CircularRevealScrimColorProperty;->get(Lcom/google/android/material/circularreveal/CircularRevealWidget;)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public set(Lcom/google/android/material/circularreveal/CircularRevealWidget;Ljava/lang/Integer;)V
  .registers 3
  .line 245
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    invoke-interface { p1, p2 }, Lcom/google/android/material/circularreveal/CircularRevealWidget;->setCircularRevealScrimColor(I)V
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
  .line 228
    check-cast p1, Lcom/google/android/material/circularreveal/CircularRevealWidget;
    check-cast p2, Ljava/lang/Integer;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$CircularRevealScrimColorProperty;->set(Lcom/google/android/material/circularreveal/CircularRevealWidget;Ljava/lang/Integer;)V
    return-void
.end method
