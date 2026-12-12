.class public Lcom/kongzue/dialogx/dialogs/BottomMenu;
.super Lcom/kongzue/dialogx/dialogs/BottomDialog;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  }
.end annotation

.field public final static ITEM_CLICK_DELAY:I = 100

.field private lastClickTime:J

.field private listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;

.field protected me:Lcom/kongzue/dialogx/dialogs/BottomMenu;

.field private menuItemTextInfoInterceptor:Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;"
    }
  .end annotation
.end field

.field private menuList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;"
    }
  .end annotation
.end field

.field private menuListAdapter:Landroid/widget/BaseAdapter;

.field private onIconChangeCallBack:Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;"
    }
  .end annotation
.end field

.field protected selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;

.field protected selectionIndex:I

.field protected selectionItems:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private touchDownY:F

.method protected constructor <init>()V
  .registers 3
  .line 75
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>()V
  .line 55
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    const/4 v0, -1
  .line 56
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
  .line 57
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->NONE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const-wide/16 v0, 0
  .line 477
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->lastClickTime:J
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/BottomMenu;)F
  .registers 1
  .line 47
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->touchDownY:F
    return p0
.end method

.method static synthetic access$002(Lcom/kongzue/dialogx/dialogs/BottomMenu;F)F
  .registers 2
  .line 47
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->touchDownY:F
    return p1
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/dialogs/BottomMenu;)J
  .registers 3
  .line 47
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->lastClickTime:J
    return-wide v0
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/dialogs/BottomMenu;J)J
  .registers 3
  .line 47
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->lastClickTime:J
    return-wide p1
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Ljava/util/List;
  .registers 1
  .line 47
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$300(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Landroid/widget/BaseAdapter;
  .registers 1
  .line 47
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
    return-object p0
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Lcom/kongzue/dialogx/util/views/BottomDialogListView;
  .registers 1
  .line 47
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    return-object p0
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .registers 1
  .line 63
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 67
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p0
    return-object p0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 71
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p0
    return-object p0
.end method

.method private isSameSize(I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuListSize"
    }
  .end annotation
  .registers 4
  .line 673
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
    const/4 v1, 1
    if-eqz v0, :L2
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L2
  :L0
  .line 676
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ne v0, p1, :L1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    return v1
.end method

.method public static show(IILjava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 314
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 315
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 316
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 317
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 318
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(IILjava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 358
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 359
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 360
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 361
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 362
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 363
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(II[Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList"
    }
  .end annotation
  .registers 4
  .line 349
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 350
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 351
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 352
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 353
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(II[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II[",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 397
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 398
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 399
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 400
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 401
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 402
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(II[Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList"
    }
  .end annotation
  .registers 4
  .line 340
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 341
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 342
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 343
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 344
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(II[Ljava/lang/String;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II[",
      "Ljava/lang/String;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 387
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 388
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 389
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 390
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 391
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 392
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(ILjava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 323
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 324
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 325
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 326
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(ILjava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 368
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 369
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 370
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 371
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 372
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(I[Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "menuList"
    }
  .end annotation
  .registers 3
  .line 441
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 442
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 443
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 444
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(I[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I[",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 457
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 458
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 459
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 460
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 461
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(I[Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "menuList"
    }
  .end annotation
  .registers 3
  .line 449
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 450
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 451
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 452
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(I[Ljava/lang/String;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I[",
      "Ljava/lang/String;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 466
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 467
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 468
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 469
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 470
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 145
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 146
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 147
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 148
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 149
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 154
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 155
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 156
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 157
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 158
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 159
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .registers 4
  .line 219
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 220
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 221
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 222
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 223
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "[",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 228
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 229
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 230
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 231
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 232
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 233
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .registers 4
  .line 200
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 201
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 202
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 203
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 204
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "[",
      "Ljava/lang/String;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 209
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 210
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 211
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 212
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 213
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 214
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 164
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 165
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 166
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 167
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 172
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 173
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 174
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 175
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 176
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "menuList"
    }
  .end annotation
  .registers 3
  .line 407
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 408
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 409
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 410
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "[",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 423
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 424
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 425
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 426
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 427
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;[Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "menuList"
    }
  .end annotation
  .registers 3
  .line 415
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 416
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 417
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 418
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;[Ljava/lang/String;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "[",
      "Ljava/lang/String;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 432
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 433
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 434
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 435
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 436
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 238
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 239
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 240
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 241
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 242
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 247
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 248
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 249
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 250
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 251
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 252
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .registers 4
  .line 295
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 296
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 297
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 298
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 299
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "[",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 304
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 305
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 306
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 307
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 308
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 309
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .registers 4
  .line 276
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 277
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 278
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 279
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 280
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "[",
      "Ljava/lang/String;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 285
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 286
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 287
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 288
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 289
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 290
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 85
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 86
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 87
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 92
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 93
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 94
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 95
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .registers 2
  .line 130
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 131
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 132
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show([Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 137
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 138
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 139
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 140
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .registers 2
  .line 115
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 116
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 117
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show([Ljava/lang/String;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/String;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 122
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 123
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 124
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 125
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(IILjava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 331
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 332
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 333
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 334
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 335
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(IILjava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 377
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 378
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 379
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 380
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 381
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 382
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 181
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 182
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 183
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 184
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 185
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 190
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 191
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 192
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 193
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 194
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 195
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 4
  .line 257
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 258
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 259
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 260
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 261
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 5
  .line 266
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 267
    iput-object p0, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 268
    iput-object p1, v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 269
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 270
    invoke-virtual { v0, p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 271
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Ljava/lang/String;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 100
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 101
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 102
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static showStringList(Ljava/util/List;Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "menuList",
      "onMenuItemClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 107
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;-><init>()V
  .line 108
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 109
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 110
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 658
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

.method public getBackgroundColor()I
  .registers 2
  .line 918
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->backgroundColor:I
    return v0
.end method

.method public getBottomDialogMaxHeight()F
  .registers 2
  .line 852
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->bottomDialogMaxHeight:F
    return v0
.end method

.method public getCancelButton()Ljava/lang/CharSequence;
  .registers 2
  .line 790
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getCancelButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .registers 2
  .line 879
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getCancelTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 908
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 831
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 832
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  .registers 2
  .line 754
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1176
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 1073
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->enterAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 1082
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->exitAnimDuration:J
    return-wide v0
.end method

.method public getMenuItemTextInfoInterceptor()Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1121
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuItemTextInfoInterceptor:Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
    return-object v0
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
  .line 662
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
    return-object v0
.end method

.method public getMenuListAdapter()Landroid/widget/BaseAdapter;
  .registers 2
  .line 870
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
    return-object v0
.end method

.method public getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1111
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v0, :L0
    sget-object v0, Lcom/kongzue/dialogx/DialogX;->menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
  :L0
  .line 1112
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getMessage()Ljava/lang/CharSequence;
  .registers 2
  .line 774
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getMessageTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 898
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOkButton()Ljava/lang/CharSequence;
  .registers 2
  .line 1001
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getOnBackPressedListener()Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 712
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1139
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 703
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onIconChangeCallBack:Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    return-object v0
.end method

.method public getOnMenuItemClickListener()Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 861
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    return-object v0
.end method

.method public getOtherButton()Ljava/lang/CharSequence;
  .registers 2
  .line 1034
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 1154
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->backgroundRadius:F
    return v0
.end method

.method public getSelectMode()Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  .registers 2
  .line 1091
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    return-object v0
.end method

.method public getSelection()I
  .registers 2
  .line 928
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
    return v0
.end method

.method public getSelectionList()Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/ArrayList<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 932
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    return-object v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
  .registers 2
  .line 758
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTitleTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 888
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public isAllowInterceptTouch()Z
  .registers 2
  .line 842
    invoke-super { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isAllowInterceptTouch()Z
    move-result v0
    return v0
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 1130
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->bkgInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 5
  .line 738
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 739
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 741
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-eqz v0, :L5
  .line 742
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
  :L5
  .line 744
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelable:Z
    return v0
.end method

.method protected onDialogShow()V
  .registers 9
  .line 481
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L8
  .line 482
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxList:Landroid/widget/RelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  .line 484
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isAllowInterceptTouch()Z
    move-result v0
    const/4 v2, 1
    if-nez v0, :L0
  .line 485
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget v3, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->bottomDialogMaxHeight:F
    float-to-int v3, v3
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxHeight(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 486
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->bottomDialogMaxHeight:F
    const/4 v3, 0
    cmpl-float v0, v0, v3
    if-eqz v0, :L0
  .line 487
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->scrollView:Lcom/kongzue/dialogx/interfaces/ScrollController;
    invoke-interface { v0, v2 }, Lcom/kongzue/dialogx/interfaces/ScrollController;->lockScroll(Z)V
  :L0
  .line 493
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    if-eqz v0, :L1
  .line 494
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuDividerDrawableRes(Z)I
    move-result v0
  .line 495
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { v3, v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuDividerHeight(Z)I
    move-result v3
    goto :L2
  :L1
    move v0, v1
    move v3, v2
  :L2
    if-nez v0, :L4
  .line 498
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L3
    sget v0, Lcom/kongzue/dialogx/R$drawable;->rect_dialogx_material_menu_split_divider:I
    goto :L4
  :L3
    sget v0, Lcom/kongzue/dialogx/R$drawable;->rect_dialogx_material_menu_split_divider_night:I
  :L4
  .line 502
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    if-nez v4, :L5
  .line 503
    new-instance v4, Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v5
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getTopActivity()Landroid/app/Activity;
    move-result-object v6
    sget v7, Lcom/kongzue/dialogx/R$style;->DialogXCompatThemeDark:I
    invoke-direct { v4, v5, v6, v7 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;Landroid/content/Context;I)V
    iput-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    goto :L6
  :L5
  .line 505
    new-instance v4, Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v5
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getTopActivity()Landroid/app/Activity;
    move-result-object v6
    invoke-direct { v4, v5, v6 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;Landroid/content/Context;)V
    iput-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
  :L6
  .line 507
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    const/4 v5, 2
    invoke-virtual { v4, v5 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setOverScrollMode(I)V
  .line 508
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual { v5, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v4, v0 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setDivider(Landroid/graphics/drawable/Drawable;)V
  .line 509
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setDividerHeight(I)V
  .line 511
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    new-instance v3, Lcom/kongzue/dialogx/dialogs/BottomMenu$1;
    invoke-direct { v3, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$1;-><init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;)V
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setBottomMenuListViewTouchEvent(Lcom/kongzue/dialogx/interfaces/BottomMenuListViewTouchEvent;)Lcom/kongzue/dialogx/util/views/BottomDialogListView;
  .line 518
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    new-instance v3, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;
    invoke-direct { v3, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$2;-><init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;)V
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
  .line 592
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    if-eqz v0, :L7
  .line 593
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    invoke-virtual { v0, v2, v1, v1, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuItemLayout(ZIIZ)I
    move-result v0
    if-eqz v0, :L7
  .line 594
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    sget v1, Lcom/kongzue/dialogx/R$color;->empty:I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setSelector(I)V
  :L7
  .line 598
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 599
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v1
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxList:Landroid/widget/RelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 601
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->refreshUI()V
  .line 604
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomMenu$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$3;-><init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->post(Ljava/lang/Runnable;)Z
  :L8
    return-void
.end method

.method public preRefreshUI()V
  .registers 2
  .line 647
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 648
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$4;-><init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public refreshUI()V
  .registers 5
  .line 628
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 629
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    if-eqz v0, :L4
  .line 630
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
    if-nez v0, :L1
  .line 631
    new-instance v0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getTopActivity()Landroid/app/Activity;
    move-result-object v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
    invoke-direct { v0, v1, v2, v3 }, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;-><init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;Landroid/content/Context;Ljava/util/List;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  :L1
  .line 633
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v0
    if-nez v0, :L2
  .line 634
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setAdapter(Landroid/widget/ListAdapter;)V
    goto :L4
  :L2
  .line 636
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
    if-eq v0, v1, :L3
  .line 637
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->listView:Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->setAdapter(Landroid/widget/ListAdapter;)V
    goto :L4
  :L3
  .line 639
    invoke-virtual { v1 }, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
  :L4
  .line 643
    invoke-super { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-void
.end method

.method public bridge synthetic removeCustomView()Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .registers 2
  .line 47
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->removeCustomView()Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object v0
    return-object v0
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .registers 2
  .line 836
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 837
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setAllowInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "allowInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setAllowInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setAllowInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "allowInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 846
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->allowInterceptTouch:Z
  .line 847
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 922
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->backgroundColor:I
  .line 923
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "backgroundRes"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundRes"
    }
  .end annotation
  .registers 2
  .line 995
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->backgroundColor:I
  .line 996
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 1134
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public bridge synthetic setBottomDialogMaxHeight(F)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "bottomDialogMaxHeight"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setBottomDialogMaxHeight(F)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setBottomDialogMaxHeight(F)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bottomDialogMaxHeight"
    }
  .end annotation
  .registers 2
  .line 856
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->bottomDialogMaxHeight:F
    return-object p0
.end method

.method public bridge synthetic setCancelButton(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelTextResId"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelButton(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setCancelButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "cancelTextResId",
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setCancelButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelText"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setCancelButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "cancelText",
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setCancelButton(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextResId"
    }
  .end annotation
  .registers 2
  .line 800
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelText:Ljava/lang/CharSequence;
  .line 801
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setCancelButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "cancelTextResId",
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 818
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelText:Ljava/lang/CharSequence;
  .line 819
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 820
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setCancelButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 2
  .line 806
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelText"
    }
  .end annotation
  .registers 2
  .line 794
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelText:Ljava/lang/CharSequence;
  .line 795
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "cancelText",
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 811
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelText:Ljava/lang/CharSequence;
  .line 812
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 813
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCancelButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setCancelButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .registers 2
  .line 883
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public bridge synthetic setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelTextInfo"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextInfo"
    }
  .end annotation
  .registers 2
  .line 912
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 913
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCancelable(Z)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelable"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelable"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 748
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 749
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBindView"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 825
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 826
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 1106
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public bridge synthetic setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogLifecycleCallback"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 722
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 723
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->me:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public bridge synthetic setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 1180
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public bridge synthetic setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1077
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->enterAnimDuration:J
    return-object p0
.end method

.method public bridge synthetic setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1086
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->exitAnimDuration:J
    return-object p0
.end method

.method public bridge synthetic setMaskColor(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setMaskColor(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 1067
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->maskColor:I
  .line 1068
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 1100
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->maxWidth:I
  .line 1101
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->refreshUI()V
    return-object p0
.end method

.method public setMenuItemTextInfoInterceptor(Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuItemTextInfoInterceptor"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor<",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 1125
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuItemTextInfoInterceptor:Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
    return-object p0
.end method

.method public setMenuList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 666
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
    const/4 p1, 0
  .line 667
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 668
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setMenuList([Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .registers 2
  .line 696
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
    const/4 p1, 0
  .line 697
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 698
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setMenuList([Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuList"
    }
  .end annotation
  .registers 3
  .line 688
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
  .line 689
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    const/4 p1, 0
  .line 690
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 691
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setMenuListAdapter(Landroid/widget/BaseAdapter;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuListAdapter"
    }
  .end annotation
  .registers 2
  .line 874
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
    return-object p0
.end method

.method public setMenuStringList(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Ljava/lang/String;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 680
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuList:Ljava/util/List;
  .line 681
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    const/4 p1, 0
  .line 682
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 683
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setMenuTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "menuTextInfo"
    }
  .end annotation
  .registers 2
  .line 1116
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object p0
.end method

.method public bridge synthetic setMessage(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMessage(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setMessage(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 784
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 785
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 778
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->message:Ljava/lang/CharSequence;
  .line 779
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 902
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 903
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setMultiSelection()Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .registers 2
  .line 968
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->MULTIPLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const/4 v0, -1
  .line 969
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
  .line 970
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    const/4 v0, 0
  .line 971
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 972
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setNoSelect()Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .registers 2
  .line 986
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->NONE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const/4 v0, -1
  .line 987
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
    const/4 v0, 0
  .line 988
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
  .line 989
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 990
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOkButton(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "OkTextResId"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOkButton(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOkButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "OkTextResId",
      "OkButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOkButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOkButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "OkButtonClickListener"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOkButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "okText"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOkButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "OkText",
      "OkButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOkButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setOkButton(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "OkTextResId"
    }
  .end annotation
  .registers 2
  .line 1011
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okText:Ljava/lang/CharSequence;
  .line 1012
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setOkButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "OkTextResId",
      "OkButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 1028
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okText:Ljava/lang/CharSequence;
  .line 1029
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOkButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "OkButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 1017
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okText"
    }
  .end annotation
  .registers 2
  .line 1005
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okText:Ljava/lang/CharSequence;
  .line 1006
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "OkText",
      "OkButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 1022
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okText:Ljava/lang/CharSequence;
  .line 1023
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public bridge synthetic setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 716
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .line 717
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 1143
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setOnIconChangeCallBack(Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 707
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onIconChangeCallBack:Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    return-object p0
.end method

.method public setOnMenuItemClickListener(Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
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
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 865
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->onMenuItemClickListener:Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    return-object p0
.end method

.method public bridge synthetic setOtherButton(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "OtherTextResId"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOtherButton(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOtherButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "OtherTextResId",
      "OtherButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOtherButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOtherButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "OtherButtonClickListener"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOtherButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "otherText"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOtherButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "OtherText",
      "OtherButtonClickListener"
    }
  .end annotation
  .registers 3
  .line 47
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setOtherButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setOtherButton(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "OtherTextResId"
    }
  .end annotation
  .registers 2
  .line 1044
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherText:Ljava/lang/CharSequence;
  .line 1045
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setOtherButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "OtherTextResId",
      "OtherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 1061
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherText:Ljava/lang/CharSequence;
  .line 1062
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOtherButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "OtherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 2
  .line 1050
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherText"
    }
  .end annotation
  .registers 2
  .line 1038
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherText:Ljava/lang/CharSequence;
  .line 1039
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "OtherText",
      "OtherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 1055
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherText:Ljava/lang/CharSequence;
  .line 1056
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public bridge synthetic setRadius(F)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setRadius(F)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 1148
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->backgroundRadius:F
  .line 1149
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->refreshUI()V
    return-object p0
.end method

.method public setSelection(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selectionIndex"
    }
  .end annotation
  .registers 3
  .line 936
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->SINGLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  .line 937
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
    const/4 p1, 0
  .line 938
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
  .line 939
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 940
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setSelection(Ljava/util/List;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selectionItems"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;"
    }
  .end annotation
  .registers 3
  .line 977
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->MULTIPLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const/4 v0, -1
  .line 978
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
  .line 979
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, p1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    const/4 p1, 0
  .line 980
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 981
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setSelection([I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selectionItems"
    }
  .end annotation
  .registers 6
  .line 954
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->MULTIPLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const/4 v0, -1
  .line 955
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
  .line 956
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    if-eqz p1, :L1
  .line 958
    array-length v0, p1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
    aget v2, p1, v1
  .line 959
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    const/4 p1, 0
  .line 962
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 963
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setSingleSelection()Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .registers 2
  .line 945
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->SINGLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectMode:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const/4 v0, -1
  .line 946
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionIndex:I
    const/4 v0, 0
  .line 947
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->selectionItems:Ljava/util/ArrayList;
  .line 948
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->menuListAdapter:Landroid/widget/BaseAdapter;
  .line 949
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 728
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public bridge synthetic setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 733
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public bridge synthetic setTitle(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTitle(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setTitle(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 2
  .line 768
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 769
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 762
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->title:Ljava/lang/CharSequence;
  .line 763
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method public bridge synthetic setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleIconResId"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIconResId"
    }
  .end annotation
  .registers 3
  .line 1164
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1165
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 4
  .line 1158
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1159
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 1170
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1171
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleTextInfo"
    }
  .end annotation
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
    move-result-object p1
    return-object p1
.end method

.method public setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleTextInfo"
    }
  .end annotation
  .registers 2
  .line 892
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 893
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
    return-object p0
.end method

.method protected shutdown()V
  .registers 1
  .line 1096
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->dismiss()V
    return-void
.end method
