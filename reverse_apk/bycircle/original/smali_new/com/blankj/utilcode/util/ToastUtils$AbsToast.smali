.class abstract Lcom/blankj/utilcode/util/ToastUtils$AbsToast;
.super Ljava/lang/Object;
.implements Lcom/blankj/utilcode/util/ToastUtils$IToast;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ToastUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1032
  name = "AbsToast"
.end annotation

.field protected mToast:Landroid/widget/Toast;

.field protected mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;

.field protected mToastView:Landroid/view/View;

.method constructor <init>(Lcom/blankj/utilcode/util/ToastUtils;)V
  .registers 5
  .line 792
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 793
    new-instance v0, Landroid/widget/Toast;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToast:Landroid/widget/Toast;
  .line 794
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
  .line 796
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$400(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result p1
    const/4 v0, -1
    if-ne p1, v0, :L1
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$500(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result p1
    if-ne p1, v0, :L1
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$600(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result p1
    if-eq p1, v0, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 797
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToast:Landroid/widget/Toast;
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ToastUtils;->access$400(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v0
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$500(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v1
    iget-object v2, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v2 }, Lcom/blankj/utilcode/util/ToastUtils;->access$600(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v2
    invoke-virtual { p1, v0, v1, v2 }, Landroid/widget/Toast;->setGravity(III)V
    return-void
.end method

.method private processRtlIfNeed()V
  .registers 2
  .line 834
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->isLayoutRtl()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, -1
  .line 835
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->getToastViewSnapshot(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->setToastView(Landroid/view/View;)V
  :L0
    return-void
.end method

.method private setBg(Landroid/widget/TextView;)V
  .registers 7
  .line 840
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ToastUtils;->access$1000(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v0
    const/4 v1, -1
    const/4 v2, 0
    if-eq v0, v1, :L0
  .line 841
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$1000(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundResource(I)V
  .line 842
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setBackgroundColor(I)V
    return-void
  :L0
  .line 843
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ToastUtils;->access$1100(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v0
    const v1, -16777217
    if-eq v0, v1, :L4
  .line 844
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 845
    invoke-virtual { p1 }, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v0, :L1
    if-eqz v1, :L1
  .line 847
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;
    iget-object v3, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v3 }, Lcom/blankj/utilcode/util/ToastUtils;->access$1100(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v3
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v1, v3, v4 }, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 848
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setBackgroundColor(I)V
    return-void
  :L1
    if-eqz v0, :L2
  .line 850
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$1100(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v1
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v0, v1, v2 }, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    return-void
  :L2
    if-eqz v1, :L3
  .line 852
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;
    iget-object v1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$1100(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v1
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v0, v1, v2 }, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    return-void
  :L3
  .line 854
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ToastUtils;->access$1100(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setBackgroundColor(I)V
  :L4
    return-void
.end method

.method public cancel()V
  .registers 2
  .line 862
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToast:Landroid/widget/Toast;
    if-eqz v0, :L0
  .line 863
    invoke-virtual { v0 }, Landroid/widget/Toast;->cancel()V
  :L0
    const/4 v0, 0
  .line 865
    iput-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToast:Landroid/widget/Toast;
  .line 866
    iput-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
    return-void
.end method

.method getToastViewSnapshot(I)Landroid/view/View;
  .registers 6
  .line 870
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 871
    new-instance v1, Landroid/widget/ImageView;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 872
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "TAG_TOAST"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V
  .line 873
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    return-object v1
.end method

.method public setToastView(Landroid/view/View;)V
  .registers 3
  .line 803
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
  .line 804
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v0, p1 }, Landroid/widget/Toast;->setView(Landroid/view/View;)V
    return-void
.end method

.method public setToastView(Ljava/lang/CharSequence;)V
  .registers 4
  .line 809
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$700(Lcom/blankj/utilcode/util/ToastUtils;Ljava/lang/CharSequence;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 811
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->setToastView(Landroid/view/View;)V
  .line 812
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->processRtlIfNeed()V
    return-void
  :L0
  .line 816
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToast:Landroid/widget/Toast;
    invoke-virtual { v0 }, Landroid/widget/Toast;->getView()Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
    const v1, 16908299
    if-eqz v0, :L1
  .line 817
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L2
  :L1
  .line 818
    sget v0, Lcom/blankj/utilcode/R$layout;->utils_toast_view:I
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->layoutId2View(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->setToastView(Landroid/view/View;)V
  :L2
  .line 821
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 822
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 823
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$800(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result p1
    const v1, -16777217
    if-eq p1, v1, :L3
  .line 824
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$800(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
  .line 826
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$900(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result p1
    const/4 v1, -1
    if-eq p1, v1, :L4
  .line 827
    iget-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->mToastUtils:Lcom/blankj/utilcode/util/ToastUtils;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ToastUtils;->access$900(Lcom/blankj/utilcode/util/ToastUtils;)I
    move-result p1
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L4
  .line 829
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->setBg(Landroid/widget/TextView;)V
  .line 830
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ToastUtils$AbsToast;->processRtlIfNeed()V
    return-void
.end method
