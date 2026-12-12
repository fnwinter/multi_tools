.class public Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;
.super Ljava/lang/Object;
.source "FeedbackListBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public content:Ljava/lang/String;

.field public createTime:I

.field public feedbackContent:Ljava/lang/String;

.field public feedbackTime:I

.field public img:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
