.class Lcom/previewlibrary/wight/SmoothImageView$Transform;
.super Ljava/lang/Object;
.implements Ljava/lang/Cloneable;
.source "SmoothImageView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/previewlibrary/wight/SmoothImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "Transform"
.end annotation

.field alpha:I

.field height:F

.field left:F

.field scale:F

.field final synthetic this$0:Lcom/previewlibrary/wight/SmoothImageView;

.field top:F

.field width:F

.method private constructor <init>(Lcom/previewlibrary/wight/SmoothImageView;)V
  .registers 2
  .line 539
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/previewlibrary/wight/SmoothImageView;Lcom/previewlibrary/wight/SmoothImageView$1;)V
  .registers 3
  .line 539
    invoke-direct { p0, p1 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;-><init>(Lcom/previewlibrary/wight/SmoothImageView;)V
    return-void
.end method

.method public clone()Lcom/previewlibrary/wight/SmoothImageView$Transform;
  .catch Ljava/lang/CloneNotSupportedException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 548
    invoke-super { p0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 550
    invoke-virtual { v0 }, Ljava/lang/CloneNotSupportedException;->printStackTrace()V
    const/4 v0, 0
  :L3
    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/CloneNotSupportedException;
    }
  .end annotation
  .registers 2
  .line 539
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;->clone()Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    return-object v0
.end method
