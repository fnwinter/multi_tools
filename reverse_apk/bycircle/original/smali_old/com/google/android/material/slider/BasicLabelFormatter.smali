.class public final Lcom/google/android/material/slider/BasicLabelFormatter;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/slider/LabelFormatter;
.source "BasicLabelFormatter.java"

.field private final static BILLION:I = 1000000000

.field private final static MILLION:I = 1000000

.field private final static THOUSAND:I = 1000

.field private final static TRILLION:J = 1000000000000L

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getFormattedValue(F)Ljava/lang/String;
  .registers 4
    const v0, 1399379109
    cmpl-float v1, p1, v0
    if-ltz v1, :L0
  .line 38
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    div-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v0, "%.1fT"
    invoke-static { v1, v0, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
    const v0, 1315859240
    cmpl-float v1, p1, v0
    if-ltz v1, :L1
  .line 40
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    div-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v0, "%.1fB"
    invoke-static { v1, v0, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
    const v0, 1232348160
    cmpl-float v1, p1, v0
    if-ltz v1, :L2
  .line 42
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    div-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v0, "%.1fM"
    invoke-static { v1, v0, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L2
    const/high16 v0, 17530
    cmpl-float v1, p1, v0
    if-ltz v1, :L3
  .line 44
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    div-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v0, "%.1fK"
    invoke-static { v1, v0, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L3
  .line 47
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v1, "%.0f"
    invoke-static { v0, v1, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method
