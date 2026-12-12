.class public Lcom/luck/picture/lib/basic/PictureCommonFragment$SelectorResult;
.super Ljava/lang/Object;
.source "PictureCommonFragment.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/basic/PictureCommonFragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SelectorResult"
.end annotation

.field public mResultCode:I

.field public mResultData:Landroid/content/Intent;

.method public constructor <init>(ILandroid/content/Intent;)V
  .registers 3
  .line 2148
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 2149
    iput p1, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$SelectorResult;->mResultCode:I
  .line 2150
    iput-object p2, p0, Lcom/luck/picture/lib/basic/PictureCommonFragment$SelectorResult;->mResultData:Landroid/content/Intent;
    return-void
.end method
