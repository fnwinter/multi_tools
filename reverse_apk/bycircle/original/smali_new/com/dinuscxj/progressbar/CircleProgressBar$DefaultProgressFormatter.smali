.class final Lcom/dinuscxj/progressbar/CircleProgressBar$DefaultProgressFormatter;
.super Ljava/lang/Object;
.implements Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;
.source "CircleProgressBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/dinuscxj/progressbar/CircleProgressBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "DefaultProgressFormatter"
.end annotation

.field private final static DEFAULT_PATTERN:Ljava/lang/String; = "%d%%"

.method private constructor <init>()V
  .registers 1
  .line 525
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/dinuscxj/progressbar/CircleProgressBar$1;)V
  .registers 2
  .line 525
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar$DefaultProgressFormatter;-><init>()V
    return-void
.end method

.method public format(II)Ljava/lang/CharSequence;
  .registers 3
    int-to-float p1, p1
    int-to-float p2, p2
    div-float/2addr p1, p2
    const/high16 p2, 17096
    mul-float/2addr p1, p2
    float-to-int p1, p1
  .line 530
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "%d%%"
    invoke-static { p2, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method
