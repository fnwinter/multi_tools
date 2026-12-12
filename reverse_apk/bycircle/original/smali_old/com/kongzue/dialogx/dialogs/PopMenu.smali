.class public Lcom/kongzue/dialogx/dialogs/PopMenu;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
  }
.end annotation

.field public static overrideEnterDuration:J = -1L

.field public static overrideExitDuration:J = -1L

.field protected alignGravity:I

.field protected backgroundRadius:F

.field protected baseView:Landroid/view/View;

.field protected baseViewLoc:[I

.field protected bkgInterceptTouch:Z

.field private closing:Z

.field protected dialogImpl:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected dialogView:Landroid/view/View;

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected height:I

.field protected hideWithExitAnim:Z

.field private isHide:Z

.field protected me:Lcom/kongzue/dialogx/dialogs/PopMenu;

.field protected menuList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;"
    }
  .end annotation
.end field

.field protected menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;

.field protected menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected offScreen:Z

.field protected onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected onIconChangeCallBack:Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected overlayBaseView:Z

.field protected width:I

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 90
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 119
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 120
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
  .line 121
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 93
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 94
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 95
    invoke-interface { v0, p2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 96
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "menuList",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 124
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 125
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
  .line 126
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 127
    invoke-interface { p1, p2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 128
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;[Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "menuList"
    }
  .end annotation
  .registers 5
  .line 99
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 100
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 101
    invoke-static { p2 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p2
    invoke-interface { v0, p2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 102
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "menuList",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "[",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 131
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 132
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
  .line 133
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 134
    invoke-static { p2 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p2
    invoke-interface { p1, p2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 135
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 115
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 116
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 105
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 106
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 107
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menuList",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 138
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 139
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 140
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 141
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>([Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .registers 4
  .line 110
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 111
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 112
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    return-void
.end method

.method public constructor <init>([Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menuList",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 144
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 64
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
  .line 65
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
  .line 73
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/4 v0, -1
  .line 76
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 77
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    const/4 v1, 0
  .line 79
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    const/high16 v1, -16512
  .line 80
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 84
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    const/4 v0, 2
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
  .line 145
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 146
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 147
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method static synthetic access$1000(Lcom/kongzue/dialogx/dialogs/PopMenu;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 59
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/PopMenu;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 59
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1200(Lcom/kongzue/dialogx/dialogs/PopMenu;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 59
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .registers 1
  .line 59
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->onDialogInit()V
    return-void
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .registers 1
  .line 59
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$1500(Lcom/kongzue/dialogx/dialogs/PopMenu;)Z
  .registers 1
  .line 59
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dismissAnimFlag:Z
    return p0
.end method

.method static synthetic access$1602(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .registers 2
  .line 59
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$1700(Landroid/view/View;)V
  .registers 1
  .line 59
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dismiss(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$1800(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$1900(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/dialogs/PopMenu;)Z
  .registers 1
  .line 59
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->closing:Z
    return p0
.end method

.method static synthetic access$2000(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
  .registers 1
  .line 59
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getBodyRealHeight()I
    move-result p0
    return p0
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .registers 2
  .line 59
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->closing:Z
    return p1
.end method

.method static synthetic access$2300(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
  .registers 1
  .line 59
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2400(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
  .registers 1
  .line 59
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2500(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
  .registers 1
  .line 59
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2600(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
  .registers 1
  .line 59
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2702(Lcom/kongzue/dialogx/dialogs/PopMenu;J)J
  .registers 3
  .line 59
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->exitAnimDuration:J
    return-wide p1
.end method

.method static synthetic access$2800(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2900(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$3000(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$302(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .registers 2
  .line 59
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isShow:Z
    return p1
.end method

.method static synthetic access$3100(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$3200(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$3300(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
  .registers 3
  .line 59
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$402(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .registers 2
  .line 59
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->preShow:Z
    return p1
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/dialogs/PopMenu;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 59
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$600(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .registers 1
  .line 59
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->onDialogShow()V
    return-void
.end method

.method static synthetic access$702(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .registers 2
  .line 59
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isShow:Z
    return p1
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/PopMenu;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 59
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/PopMenu;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 59
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/PopMenu;
  .registers 1
  .line 151
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 155
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopMenu;
    move-result-object p0
    return-object p0
.end method

.method private getBodyRealHeight()I
  .registers 4
  .line 708
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 712
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    const/high16 v1, 16384
    invoke-static { v0, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 713
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v1
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    const/high16 v2, -32768
    invoke-static { v1, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 714
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v2
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v2
    invoke-virtual { v2, v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->measure(II)V
  .line 716
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getMeasuredHeight()I
    move-result v0
    return v0
.end method

.method public static show(Landroid/view/View;Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 3
  .line 177
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>(Landroid/view/View;Ljava/util/List;)V
  .line 178
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public static show(Landroid/view/View;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "menuList",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 4
  .line 189
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>(Landroid/view/View;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 190
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public static show(Landroid/view/View;[Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "baseView",
      "menus"
    }
  .end annotation
  .registers 3
  .line 171
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>(Landroid/view/View;[Ljava/lang/CharSequence;)V
  .line 172
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public static show(Landroid/view/View;[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "baseView",
      "menus",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "[",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 4
  .line 183
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>(Landroid/view/View;[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 184
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public static show(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 2
  .line 165
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>(Ljava/util/List;)V
  .line 166
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public static show(Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menuList",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 3
  .line 201
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>(Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 202
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public static show([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menus"
    }
  .end annotation
  .registers 2
  .line 159
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>([Ljava/lang/CharSequence;)V
  .line 160
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public static show([Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menus",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 3
  .line 195
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;-><init>([Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 196
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-object v0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 809
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public dismiss()V
  .registers 2
    const/4 v0, 1
  .line 722
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->closing:Z
  .line 723
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$3;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getAlignGravity()I
  .registers 2
  .line 910
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    return v0
.end method

.method public getBaseView()Landroid/view/View;
  .registers 2
  .line 1046
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 865
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 868
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
  .registers 2
  .line 804
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 813
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu$5;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$5;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  :L0
    return-object v0
.end method

.method public getDialogView()Landroid/view/View;
  .registers 2
  .line 753
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogView:Landroid/view/View;
    if-nez v0, :L0
    const/4 v0, 0
  :L0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1028
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getHeight()I
  .registers 2
  .line 894
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    return v0
.end method

.method public getMenuList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 760
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
    return-object v0
.end method

.method public getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 934
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L0
  .line 935
    sget-object v0, Lcom/kongzue/dialogx/DialogX;->menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L0
    return-object v0
.end method

.method public getOnBackPressedListener()Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1037
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 971
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 850
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onIconChangeCallBack:Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    return-object v0
.end method

.method public getOnMenuItemClickListener()Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 836
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu$6;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$6;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  :L0
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 996
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
    return v0
.end method

.method public getWidth()I
  .registers 2
  .line 878
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
    return v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
  .line 1002
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isHide:Z
    const/4 v0, 0
  .line 1003
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->hideWithExitAnim:Z
  .line 1004
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 1005
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method

.method public hideWithExitAnim()V
  .registers 4
    const/4 v0, 1
  .line 1012
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->hideWithExitAnim:Z
  .line 1013
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isHide:Z
  .line 1014
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 1015
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$7;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$7;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  :L0
    return-void
.end method

.method public isAlignGravity(I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "gravity"
    }
  .end annotation
  .registers 3
  .line 920
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    and-int/2addr v0, p1
    if-ne v0, p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 962
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public isOffScreen()Z
  .registers 2
  .line 946
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    return v0
.end method

.method public isOverlayBaseView()Z
  .registers 2
  .line 826
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    return v0
.end method

.method public refreshUI()V
  .registers 2
  .line 785
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 788
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$4;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/PopMenu;
  .registers 2
  .line 872
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 873
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public restartDialog()V
  .registers 2
  .line 736
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
  .line 737
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dismiss(Landroid/view/View;)V
    const/4 v0, 0
  .line 738
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isShow:Z
  :L0
  .line 740
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$3400(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Landroid/widget/RelativeLayout;
    move-result-object v0
    if-eqz v0, :L1
  .line 741
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$3400(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Landroid/widget/RelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L1
  .line 743
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    return-void
.end method

.method public setAlignGravity(I)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "alignGravity"
    }
  .end annotation
  .registers 2
  .line 924
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    return-object p0
.end method

.method public setBaseView(Landroid/view/View;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "baseView"
    }
  .end annotation
  .registers 2
  .line 1050
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
  .line 1051
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 966
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 2
  .line 859
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 860
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 929
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogLifecycleCallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 3
  .line 818
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 819
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isShow:Z
    if-eqz v0, :L0
  .line 820
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 2
  .line 1032
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setHeight(I)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "height"
    }
  .end annotation
  .registers 2
  .line 904
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
  .line 905
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 3
  .line 764
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 765
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 766
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .registers 3
  .line 778
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 779
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 780
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .registers 3
  .line 771
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
  .line 772
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 773
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setMenuTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuTextInfo"
    }
  .end annotation
  .registers 2
  .line 941
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object p0
.end method

.method public setOffScreen(Z)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "offScreen"
    }
  .end annotation
  .registers 2
  .line 957
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    return-object p0
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 2
  .line 1041
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object p0
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 2
  .line 975
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setOnIconChangeCallBack(Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onIconChangeCallBack"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 2
  .line 854
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onIconChangeCallBack:Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    return-object p0
.end method

.method public setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;"
    }
  .end annotation
  .registers 2
  .line 845
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    return-object p0
.end method

.method public setOverlayBaseView(Z)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "overlayBaseView"
    }
  .end annotation
  .registers 2
  .line 830
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
  .line 831
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 990
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
  .line 991
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 980
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 985
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public setWidth(I)Lcom/kongzue/dialogx/dialogs/PopMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "width"
    }
  .end annotation
  .registers 2
  .line 888
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
  .line 889
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-object p0
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/PopMenu;
  .registers 4
  .line 207
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isHide:Z
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->isShow:Z
    if-eqz v0, :L2
  .line 208
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->hideWithExitAnim:Z
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 209
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 210
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    goto :L1
  :L0
  .line 217
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-object p0
  :L2
  .line 222
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 223
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L6
  .line 224
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popmenu_material:I
    goto :L4
  :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popmenu_material_dark:I
  :L4
  .line 225
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v1
    if-eqz v1, :L5
  .line 226
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->layout(Z)I
    move-result v1
    if-eqz v1, :L5
  .line 227
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->layout(Z)I
    move-result v0
  :L5
  .line 231
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogView:Landroid/view/View;
  .line 232
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
  .line 233
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogView:Landroid/view/View;
    if-eqz v0, :L6
  .line 234
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L6
  .line 237
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show(Landroid/view/View;)V
  .line 238
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    if-eqz v0, :L7
  .line 239
    invoke-virtual { v0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopMenu$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$2;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  :L7
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 59
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->show()Lcom/kongzue/dialogx/dialogs/PopMenu;
    move-result-object v0
    return-object v0
.end method

.method protected shutdown()V
  .registers 1
    return-void
.end method
