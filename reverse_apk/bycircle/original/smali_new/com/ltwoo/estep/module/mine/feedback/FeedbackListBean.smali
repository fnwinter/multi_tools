.class public Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;
.super Ljava/lang/Object;
.source "FeedbackListBean.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;
  }
.end annotation

.field public code:I

.field public data:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field public msg:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
