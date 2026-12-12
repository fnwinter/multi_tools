.class public Lcom/kongzue/dialogx/dialogs/BottomDialog;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  }
.end annotation

.field public static overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field public static overrideEnterDuration:I = -1

.field public static overrideExitDuration:I = -1

.field protected allowInterceptTouch:Z

.field protected backgroundRadius:F

.field protected bkgInterceptTouch:Z

.field protected bottomDialogMaxHeight:F

.field protected cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected cancelText:Ljava/lang/CharSequence;

.field protected cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field private dialogView:Landroid/view/View;

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected hideWithExitAnim:Z

.field protected isHide:Z

.field protected maskColor:I

.field protected me:Lcom/kongzue/dialogx/dialogs/BottomDialog;

.field protected menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected message:Ljava/lang/CharSequence;

.field protected messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected okButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected okText:Ljava/lang/CharSequence;

.field protected okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected otherText:Ljava/lang/CharSequence;

.field protected otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field protected title:Ljava/lang/CharSequence;

.field protected titleIcon:Landroid/graphics/drawable/Drawable;

.field protected titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected constructor <init>()V
  .registers 3
  .line 97
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-void
.end method

.method public constructor <init>(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId"
    }
  .end annotation
  .registers 5
  .line 124
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .line 125
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 126
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 147
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .line 148
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 149
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
  .line 150
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 170
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .line 171
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 172
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 187
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .line 188
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 165
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .line 166
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 167
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "message"
    }
  .end annotation
  .registers 5
  .line 119
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .line 120
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 121
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 141
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 66
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    const/4 v1, -1
  .line 67
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 74
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    const/high16 v1, -16512
  .line 75
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 82
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 83
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  .line 94
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .line 142
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 143
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
  .line 144
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/dialogs/BottomDialog;I)I
  .registers 2
  .line 55
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p1
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1200(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$1602(Lcom/kongzue/dialogx/dialogs/BottomDialog;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$1800(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$1900(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$2000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/dialogs/BottomDialog;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$2100(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
  .registers 1
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onDialogInit()V
    return-void
.end method

.method static synthetic access$2200(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2300(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2600(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2700(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2800(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2900(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 55
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3000(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 55
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$302(Lcom/kongzue/dialogx/dialogs/BottomDialog;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->preShow:Z
    return p1
.end method

.method static synthetic access$3100(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 55
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3200(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 55
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3300(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 55
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
  .registers 1
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$3500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Z
  .registers 1
  .line 55
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dismissAnimFlag:Z
    return p0
.end method

.method static synthetic access$3602(Lcom/kongzue/dialogx/dialogs/BottomDialog;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$3700(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Landroid/view/View;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    return-object p0
.end method

.method static synthetic access$3800(Landroid/view/View;)V
  .registers 1
  .line 55
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dismiss(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$3900(Ljava/lang/Runnable;J)V
  .registers 3
  .line 55
    invoke-static { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->runOnMainDelay(Ljava/lang/Runnable;J)V
    return-void
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$4000(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4100(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4200(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4300(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$4500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
  .registers 1
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onDialogShow()V
    return-void
.end method

.method static synthetic access$600(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$700(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/BottomDialog;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return p0
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .registers 1
  .line 108
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 112
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
    move-result-object p0
    return-object p0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 116
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(II)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId"
    }
  .end annotation
  .registers 3
  .line 136
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>(II)V
  .line 137
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(IILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 4
  .line 160
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>(IILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 161
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(ILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 182
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>(ILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 183
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 192
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 193
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 176
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 177
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "message"
    }
  .end annotation
  .registers 3
  .line 130
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 131
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 4
  .line 154
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 155
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    return-object v0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 102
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
  .line 734
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$3;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 932
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
    return v0
.end method

.method public getBottomDialogMaxHeight()F
  .registers 2
  .line 1101
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    return v0
.end method

.method public getCancelButton()Ljava/lang/CharSequence;
  .registers 2
  .line 827
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getCancelButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 893
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getCancelTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 922
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 868
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 869
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  .registers 2
  .line 791
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 744
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$4;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
  :L0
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
  .line 1171
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 1024
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 1033
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method public getMessage()Ljava/lang/CharSequence;
  .registers 2
  .line 811
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getMessageTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 912
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOkButton()Ljava/lang/CharSequence;
  .registers 2
  .line 948
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okText:Ljava/lang/CharSequence;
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
  .line 755
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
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
  .line 1130
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getOtherButton()Ljava/lang/CharSequence;
  .registers 2
  .line 983
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 1145
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
    return v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
  .registers 2
  .line 795
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTitleIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1149
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTitleTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 902
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
  .line 1068
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isHide:Z
    const/4 v0, 0
  .line 1069
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->hideWithExitAnim:Z
  .line 1070
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 1071
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method

.method public hideWithExitAnim()V
  .registers 4
    const/4 v0, 1
  .line 1078
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->hideWithExitAnim:Z
  .line 1079
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isHide:Z
  .line 1080
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 1081
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$5;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$5;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  :L0
    return-void
.end method

.method public isAllowInterceptTouch()Z
  .registers 3
  .line 879
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 882
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->touchSlide()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v1, 1
  :L1
    return v1
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 1121
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 5
  .line 775
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 776
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 778
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-eqz v0, :L5
  .line 779
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
  :L5
  .line 781
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelable:Z
    return v0
.end method

.method public refreshUI()V
  .registers 2
  .line 724
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 725
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$2;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .registers 2
  .line 873
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 874
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public restartDialog()V
  .registers 4
  .line 1043
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
  .line 1044
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dismiss(Landroid/view/View;)V
    const/4 v0, 0
  .line 1045
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isShow:Z
  :L0
  .line 1047
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    if-eqz v0, :L1
  .line 1048
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L1
  .line 1050
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxList:Landroid/widget/RelativeLayout;
    if-eqz v0, :L2
  .line 1051
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxList:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L2
  .line 1053
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material:I
    goto :L4
  :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material_dark:I
  :L4
  .line 1054
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v1
    if-eqz v1, :L5
  .line 1055
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideDialogLayout(Z)I
    move-result v0
  :L5
    const-wide/16 v1, 0
  .line 1058
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->enterAnimDuration:J
  .line 1059
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
  .line 1060
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  .line 1061
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L6
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L6
  .line 1062
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show(Landroid/view/View;)V
    return-void
.end method

.method public setAllowInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "allowInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 887
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->allowInterceptTouch:Z
  .line 888
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 936
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
  .line 937
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundRes"
    }
  .end annotation
  .registers 2
  .line 942
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundColor:I
  .line 943
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 1125
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public setBottomDialogMaxHeight(F)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bottomDialogMaxHeight"
    }
  .end annotation
  .registers 2
  .line 1105
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    return-object p0
.end method

.method public setCancelButton(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextResId"
    }
  .end annotation
  .registers 2
  .line 837
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
  .line 838
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 855
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
  .line 856
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 857
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 843
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelText"
    }
  .end annotation
  .registers 2
  .line 831
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
  .line 832
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 848
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelText:Ljava/lang/CharSequence;
  .line 849
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 850
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 897
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextInfo"
    }
  .end annotation
  .registers 2
  .line 926
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 927
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
  .line 785
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 786
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 862
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 863
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 1116
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 749
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 750
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 1175
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1028
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->enterAnimDuration:J
    return-object p0
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1037
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->exitAnimDuration:J
    return-object p0
.end method

.method public setMaskColor(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 1018
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maskColor:I
  .line 1019
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 1110
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->maxWidth:I
  .line 1111
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessage(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 821
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
  .line 822
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 815
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->message:Ljava/lang/CharSequence;
  .line 816
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 916
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 917
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "OkTextResId"
    }
  .end annotation
  .registers 2
  .line 958
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okText:Ljava/lang/CharSequence;
  .line 959
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 976
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okText:Ljava/lang/CharSequence;
  .line 977
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 978
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 964
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okText"
    }
  .end annotation
  .registers 2
  .line 952
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okText:Ljava/lang/CharSequence;
  .line 953
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 969
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okText:Ljava/lang/CharSequence;
  .line 970
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 971
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 759
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .line 760
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 1134
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setOtherButton(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "OtherTextResId"
    }
  .end annotation
  .registers 2
  .line 993
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherText:Ljava/lang/CharSequence;
  .line 994
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 1011
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherText:Ljava/lang/CharSequence;
  .line 1012
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 1013
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 2
  .line 999
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherText"
    }
  .end annotation
  .registers 2
  .line 987
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherText:Ljava/lang/CharSequence;
  .line 988
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;"
    }
  .end annotation
  .registers 3
  .line 1004
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherText:Ljava/lang/CharSequence;
  .line 1005
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 1006
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 1139
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->backgroundRadius:F
  .line 1140
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 765
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 770
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public setTitle(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 2
  .line 805
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 806
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 799
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->title:Ljava/lang/CharSequence;
  .line 800
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIconResId"
    }
  .end annotation
  .registers 3
  .line 1159
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1160
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 4
  .line 1153
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1154
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 1165
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1166
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleTextInfo"
    }
  .end annotation
  .registers 2
  .line 906
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 907
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
    return-object p0
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
  .registers 4
  .line 198
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isHide:Z
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isShow:Z
    if-eqz v0, :L2
  .line 199
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->hideWithExitAnim:Z
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 200
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 201
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$1;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    goto :L1
  :L0
  .line 208
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-object p0
  :L2
  .line 212
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 213
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L6
  .line 214
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material:I
    goto :L4
  :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material_dark:I
  :L4
  .line 215
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v1
    if-eqz v1, :L5
  .line 216
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideDialogLayout(Z)I
    move-result v0
  :L5
  .line 219
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
  .line 220
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  .line 221
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L6
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L6
  .line 223
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show(Landroid/view/View;)V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show()Lcom/kongzue/dialogx/dialogs/BottomDialog;
    move-result-object v0
    return-object v0
.end method

.method public show(Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 4
  .line 228
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 229
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L3
  .line 230
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L0
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material:I
    goto :L1
  :L0
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material_dark:I
  :L1
  .line 231
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v1
    if-eqz v1, :L2
  .line 232
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideDialogLayout(Z)I
    move-result v0
  :L2
  .line 235
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
  .line 236
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
  .line 237
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L3
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L3
  .line 239
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogView:Landroid/view/View;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->show(Landroid/app/Activity;Landroid/view/View;)V
    return-void
.end method

.method protected shutdown()V
  .registers 1
  .line 1097
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dismiss()V
    return-void
.end method
