.class public Lcom/wynsbin/vciv/SoftInputUtils;
.super Ljava/lang/Object;
.source "SoftInputUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static hideSoftInput(Landroid/app/Activity;)V
  .registers 3
  .line 32
    const-string v0, "input_method"
    invoke-virtual { p0, v0 }, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :L0
  .line 34
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object p0
    const/4 v1, 0
    invoke-virtual { v0, p0, v1 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  :L0
    return-void
.end method

.method public static hideSoftInput(Landroid/content/Context;Landroid/view/View;)V
  .registers 3
  .line 27
    const-string v0, "input_method"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/inputmethod/InputMethodManager;
  .line 28
    invoke-virtual { p1 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p0, p1, v0 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    return-void
.end method

.method public static showSoftInput(Landroid/content/Context;Landroid/view/View;)V
  .registers 3
  .line 22
    const-string v0, "input_method"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/inputmethod/InputMethodManager;
    const/4 v0, 2
  .line 23
    invoke-virtual { p0, p1, v0 }, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    return-void
.end method

.method public static toggleSoftInput(Landroid/content/Context;)V
  .registers 3
  .line 17
    const-string v0, "input_method"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/inputmethod/InputMethodManager;
    const/4 v0, 0
    const/4 v1, 2
  .line 18
    invoke-virtual { p0, v0, v1 }, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V
    return-void
.end method
