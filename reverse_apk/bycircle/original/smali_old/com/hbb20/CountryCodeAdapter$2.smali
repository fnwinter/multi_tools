.class Lcom/hbb20/CountryCodeAdapter$2;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "CountryCodeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/hbb20/CountryCodeAdapter;->setTextWatcher()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/hbb20/CountryCodeAdapter;

.method constructor <init>(Lcom/hbb20/CountryCodeAdapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 78
    iput-object p1, p0, Lcom/hbb20/CountryCodeAdapter$2;->this$0:Lcom/hbb20/CountryCodeAdapter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "s",
      "start",
      "count",
      "after"
    }
  .end annotation
  .registers 5
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "s",
      "start",
      "before",
      "count"
    }
  .end annotation
  .registers 5
  .line 90
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$2;->this$0:Lcom/hbb20/CountryCodeAdapter;
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-static { p2, p3 }, Lcom/hbb20/CountryCodeAdapter;->access$000(Lcom/hbb20/CountryCodeAdapter;Ljava/lang/String;)V
  .line 91
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
    const-string p2, ""
    invoke-virtual { p1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
  .line 92
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$2;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object p1, p1, Lcom/hbb20/CountryCodeAdapter;->imgClearQuery:Landroid/widget/ImageView;
    const/16 p2, 8
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L1
  :L0
  .line 94
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$2;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object p1, p1, Lcom/hbb20/CountryCodeAdapter;->imgClearQuery:Landroid/widget/ImageView;
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L1
    return-void
.end method
