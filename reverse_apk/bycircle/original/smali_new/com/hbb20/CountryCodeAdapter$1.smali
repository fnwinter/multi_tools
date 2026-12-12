.class Lcom/hbb20/CountryCodeAdapter$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "CountryCodeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/hbb20/CountryCodeAdapter;->setQueryClearListener()V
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
  .line 65
    iput-object p1, p0, Lcom/hbb20/CountryCodeAdapter$1;->this$0:Lcom/hbb20/CountryCodeAdapter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
  .line 68
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$1;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object p1, p1, Lcom/hbb20/CountryCodeAdapter;->editText_search:Landroid/widget/EditText;
    const-string v0, ""
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
