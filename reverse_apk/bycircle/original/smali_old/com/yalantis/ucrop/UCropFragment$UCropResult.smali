.class public Lcom/yalantis/ucrop/UCropFragment$UCropResult;
.super Ljava/lang/Object;
.source "UCropFragment.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/yalantis/ucrop/UCropFragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "UCropResult"
.end annotation

.field public mResultCode:I

.field public mResultData:Landroid/content/Intent;

.method public constructor <init>(ILandroid/content/Intent;)V
  .registers 3
  .line 619
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 620
    iput p1, p0, Lcom/yalantis/ucrop/UCropFragment$UCropResult;->mResultCode:I
  .line 621
    iput-object p2, p0, Lcom/yalantis/ucrop/UCropFragment$UCropResult;->mResultData:Landroid/content/Intent;
    return-void
.end method
