.class public abstract Lcom/kongzue/dialogx/interfaces/OnBindView;
.super Ljava/lang/Object;
.source "OnBindView.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<D:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field customView:Landroid/view/View;

.field private fragment:Landroidx/fragment/app/Fragment;

.field private fragmentParentId:I

.field layoutResId:I

.field private supportFragment:Landroid/app/Fragment;

.field private waitBindRunnable:Ljava/lang/Runnable;

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "layoutResId"
    }
  .end annotation
  .registers 5
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 72
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
  .line 33
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
  .line 34
    const-string p1, "DialogX.init: \u521d\u59cb\u5316\u5f02\u5e38\uff0ccontext \u4e3a null \u6216\u672a\u521d\u59cb\u5316\uff0c\u8be6\u60c5\u8bf7\u67e5\u770b https://github.com/kongzue/DialogX/wiki"
    invoke-static { p1 }, Lcom/kongzue/dialogx/DialogX;->error(Ljava/lang/Object;)V
    return-void
  :L0
  .line 37
    iput p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->layoutResId:I
  .line 38
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    new-instance v1, Landroid/widget/RelativeLayout;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0
    invoke-virtual { v0, p1, v1, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
    return-void
.end method

.method public constructor <init>(IZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "layoutResId",
      "async"
    }
  .end annotation
  .registers 5
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 72
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
  .line 42
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
  .line 43
    const-string p1, "DialogX.init: \u521d\u59cb\u5316\u5f02\u5e38\uff0ccontext \u4e3a null \u6216\u672a\u521d\u59cb\u5316\uff0c\u8be6\u60c5\u8bf7\u67e5\u770b https://github.com/kongzue/DialogX/wiki"
    invoke-static { p1 }, Lcom/kongzue/dialogx/DialogX;->error(Ljava/lang/Object;)V
    return-void
  :L0
  .line 46
    iput p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->layoutResId:I
    if-eqz p2, :L1
  .line 48
    new-instance p2, Lcom/kongzue/dialogx/interfaces/OnBindView$1;
    invoke-direct { p2, p0, p1 }, Lcom/kongzue/dialogx/interfaces/OnBindView$1;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;I)V
  .line 60
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView$1;->start()V
    return-void
  :L1
  .line 62
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p2
    invoke-static { p2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p2
    new-instance v0, Landroid/widget/RelativeLayout;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0
    invoke-virtual { p2, p1, v0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
    return-void
.end method

.method public constructor <init>(Landroid/app/Fragment;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "supportFragment"
    }
  .end annotation
  .registers 4
  .line 98
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 72
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
  .line 99
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 100
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
  .line 101
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getFragmentParentId()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setId(I)V
  .line 102
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->supportFragment:Landroid/app/Fragment;
    const/4 p1, 0
  .line 103
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragment:Landroidx/fragment/app/Fragment;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "customView"
    }
  .end annotation
  .registers 3
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 72
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
  .line 67
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fragment"
    }
  .end annotation
  .registers 4
  .line 90
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 72
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
  .line 91
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 92
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
  .line 93
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getFragmentParentId()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setId(I)V
  .line 94
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragment:Landroidx/fragment/app/Fragment;
    const/4 p1, 0
  .line 95
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->supportFragment:Landroid/app/Fragment;
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/interfaces/OnBindView;)Ljava/lang/Runnable;
  .registers 1
  .line 27
    iget-object p0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->waitBindRunnable:Ljava/lang/Runnable;
    return-object p0
.end method

.method static synthetic access$002(Lcom/kongzue/dialogx/interfaces/OnBindView;Ljava/lang/Runnable;)Ljava/lang/Runnable;
  .registers 2
  .line 27
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->waitBindRunnable:Ljava/lang/Runnable;
    return-object p1
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/interfaces/OnBindView;)Landroidx/fragment/app/Fragment;
  .registers 1
  .line 27
    iget-object p0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragment:Landroidx/fragment/app/Fragment;
    return-object p0
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/interfaces/OnBindView;)I
  .registers 1
  .line 27
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getFragmentParentId()I
    move-result p0
    return p0
.end method

.method static synthetic access$300(Lcom/kongzue/dialogx/interfaces/OnBindView;)Landroid/app/Fragment;
  .registers 1
  .line 27
    iget-object p0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->supportFragment:Landroid/app/Fragment;
    return-object p0
.end method

.method private createFragmentParentId()I
  .registers 3
  .line 82
    new-instance v0, Ljava/util/Random;
    invoke-direct { v0 }, Ljava/util/Random;-><init>()V
    invoke-virtual { v0 }, Ljava/util/Random;->nextInt()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
  .line 83
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    iget v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
    invoke-virtual { v0, v1 }, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 85
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->createFragmentParentId()I
    move-result v0
    return v0
  :L0
  .line 87
    iget v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
    return v0
.end method

.method private getFragmentParentId()I
  .registers 3
  .line 75
    iget v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 76
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->createFragmentParentId()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
  :L0
  .line 78
    iget v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragmentParentId:I
    return v0
.end method

.method private waitBind(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "parentView",
      "dialog"
    }
  .end annotation
  .registers 4
  .line 207
    new-instance v0, Lcom/kongzue/dialogx/interfaces/OnBindView$3;
    invoke-direct { v0, p0, p2, p1 }, Lcom/kongzue/dialogx/interfaces/OnBindView$3;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/ViewGroup;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->waitBindRunnable:Ljava/lang/Runnable;
    return-void
.end method

.method public bindParent(Landroid/view/ViewGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "parentView"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 142
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
  .line 143
    invoke-direct { p0, p1, v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->waitBind(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
    return-void
  :L0
  .line 146
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L2
  .line 147
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-ne v0, p1, :L1
    return-void
  :L1
  .line 150
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L2
  .line 152
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-nez v0, :L3
  .line 154
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  :L3
  .line 156
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p1, v1, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "parentView",
      "dialog"
    }
  .end annotation
  .registers 6
  .line 160
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    const/4 p2, 0
  .line 161
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->waitBind(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
    return-void
  :L0
  .line 164
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L2
  .line 165
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-ne v0, p1, :L1
    goto :L4
  :L1
  .line 168
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L2
  .line 170
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-nez v0, :L3
  .line 172
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  :L3
  .line 174
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { p1, v1, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 175
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0, p2, p1 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->onBind(Ljava/lang/Object;Landroid/view/View;)V
  .line 176
    iget-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->fragment:Landroidx/fragment/app/Fragment;
    if-nez p1, :L5
    iget-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->supportFragment:Landroid/app/Fragment;
    if-eqz p1, :L4
    goto :L5
  :L4
    return-void
  :L5
  .line 177
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogImplMode()Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    move-result-object p1
    sget-object v0, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->VIEW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    if-eq p1, v0, :L6
  .line 178
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->dialogKey()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string/jumbo p2, "\u975e VIEW \u5b9e\u73b0\u6a21\u5f0f\u4e0d\u652f\u6301 fragment \u4f5c\u4e3a\u5b50\u5e03\u5c40\u663e\u793a\u3002\n\u5176\u539f\u56e0\u4e3a Window \u4e2d\u4e0d\u5b58\u5728 FragmentManager\uff0c\u65e0\u6cd5\u5bf9\u5b50\u5e03\u5c40\u4e2d\u7684 fragment \u8fdb\u884c\u7ba1\u7406\u3002"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->error(Ljava/lang/Object;)V
    return-void
  :L6
  .line 182
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object p1
    new-instance v0, Lcom/kongzue/dialogx/interfaces/OnBindView$2;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView$2;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public clean()V
  .registers 2
    const/4 v0, 0
  .line 136
    iput v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->layoutResId:I
    const/4 v0, 0
  .line 137
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
    return-void
.end method

.method public getCustomView()Landroid/view/View;
  .registers 5
  .line 124
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
    if-nez v0, :L0
  .line 125
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    iget v1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->layoutResId:I
    new-instance v2, Landroid/widget/RelativeLayout;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v3
    invoke-direct { v2, v3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
  :L0
  .line 127
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
    return-object v0
.end method

.method public getLayoutResId()I
  .registers 2
  .line 115
    iget v0, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->layoutResId:I
    return v0
.end method

.method public abstract onBind(Ljava/lang/Object;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "v"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Landroid/view/View;",
      ")V"
    }
  .end annotation
.end method

.method public onFragmentBind(Ljava/lang/Object;Landroid/view/View;Landroid/app/Fragment;Landroid/app/FragmentManager;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "dialog",
      "frameLayout",
      "fragment",
      "fragmentManager"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Landroid/view/View;",
      "Landroid/app/Fragment;",
      "Landroid/app/FragmentManager;",
      ")V"
    }
  .end annotation
  .registers 5
    return-void
.end method

.method public onFragmentBind(Ljava/lang/Object;Landroid/view/View;Landroidx/fragment/app/Fragment;Landroidx/fragment/app/FragmentManager;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "dialog",
      "frameLayout",
      "fragment",
      "fragmentManager"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Landroid/view/View;",
      "Landroidx/fragment/app/Fragment;",
      "Landroidx/fragment/app/FragmentManager;",
      ")V"
    }
  .end annotation
  .registers 5
    return-void
.end method

.method public setCustomView(Landroid/view/View;)Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "customView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      ")",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "TD;>;"
    }
  .end annotation
  .registers 2
  .line 131
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->customView:Landroid/view/View;
    return-object p0
.end method

.method public setLayoutResId(I)Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "layoutResId"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "TD;>;"
    }
  .end annotation
  .registers 2
  .line 119
    iput p1, p0, Lcom/kongzue/dialogx/interfaces/OnBindView;->layoutResId:I
    return-object p0
.end method
