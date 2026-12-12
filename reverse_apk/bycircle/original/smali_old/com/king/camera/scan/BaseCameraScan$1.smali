.class Lcom/king/camera/scan/BaseCameraScan$1;
.super Ljava/lang/Object;
.implements Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;
.source "BaseCameraScan.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/camera/scan/BaseCameraScan;->initData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener<",
    "TT;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/king/camera/scan/BaseCameraScan;

.method constructor <init>(Lcom/king/camera/scan/BaseCameraScan;)V
  .registers 2
  .line 199
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan$1;->this$0:Lcom/king/camera/scan/BaseCameraScan;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onFailure(Ljava/lang/Exception;)V
  .registers 3
  .line 207
    iget-object p1, p0, Lcom/king/camera/scan/BaseCameraScan$1;->this$0:Lcom/king/camera/scan/BaseCameraScan;
    invoke-static { p1 }, Lcom/king/camera/scan/BaseCameraScan;->access$000(Lcom/king/camera/scan/BaseCameraScan;)Landroidx/lifecycle/MutableLiveData;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V
    return-void
.end method

.method public onSuccess(Lcom/king/camera/scan/AnalyzeResult;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/AnalyzeResult<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
  .line 202
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan$1;->this$0:Lcom/king/camera/scan/BaseCameraScan;
    invoke-static { v0 }, Lcom/king/camera/scan/BaseCameraScan;->access$000(Lcom/king/camera/scan/BaseCameraScan;)Landroidx/lifecycle/MutableLiveData;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V
    return-void
.end method
