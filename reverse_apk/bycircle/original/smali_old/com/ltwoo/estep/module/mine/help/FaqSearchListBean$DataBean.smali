.class public Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;
.super Ljava/lang/Object;
.source "FaqSearchListBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "DataBean"
.end annotation

.field public answer:Ljava/lang/String;

.field public isShow:Z

.field public question:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 18
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean$DataBean;->isShow:Z
    return-void
.end method
