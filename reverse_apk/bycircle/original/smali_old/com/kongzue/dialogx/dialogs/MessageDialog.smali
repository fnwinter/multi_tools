.class public Lcom/kongzue/dialogx/dialogs/MessageDialog;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
  }
.end annotation

.field public static overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field public static overrideEnterAnimRes:I = 0

.field public static overrideEnterDuration:I = -1

.field public static overrideExitAnimRes:I = 0

.field public static overrideExitDuration:I = -1

.field protected backgroundRadius:F

.field protected bkgInterceptTouch:Z

.field protected buttonOrientation:I

.field protected cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;

.field protected cancelText:Ljava/lang/CharSequence;

.field protected cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected customEnterAnimResId:I

.field protected customExitAnimResId:I

.field protected dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected dialogView:Landroid/view/View;

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected hideWithExitAnim:Z

.field protected inputHintText:Ljava/lang/String;

.field protected inputInfo:Lcom/kongzue/dialogx/util/InputInfo;

.field protected inputText:Ljava/lang/String;

.field private isHide:Z

.field protected maskColor:I

.field protected me:Lcom/kongzue/dialogx/dialogs/MessageDialog;

.field protected message:Ljava/lang/CharSequence;

.field protected messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;

.field protected okText:Ljava/lang/CharSequence;

.field protected okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
.end field

.field protected otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;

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
  .registers 2
  .line 80
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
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
  .registers 4
  .line 138
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 139
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 140
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId"
    }
  .end annotation
  .registers 5
  .line 132
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 133
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 134
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 135
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IIII)V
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
      "okTextResId",
      "cancelTextResId"
    }
  .end annotation
  .registers 6
  .line 174
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 175
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 176
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 177
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 178
    invoke-virtual { p0, p4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IIIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId",
      "otherTextResId"
    }
  .end annotation
  .registers 7
  .line 201
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 202
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 203
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 204
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 205
    invoke-virtual { p0, p4 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
  .line 206
    invoke-virtual { p0, p5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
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
  .registers 4
  .line 121
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 122
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 123
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText"
    }
  .end annotation
  .registers 5
  .line 126
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 127
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 128
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 129
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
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
      "okText",
      "cancelText"
    }
  .end annotation
  .registers 6
  .line 167
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 168
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 169
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 170
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 171
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "otherText"
    }
  .end annotation
  .registers 7
  .line 193
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
    const/4 v0, 1
  .line 67
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
  .line 69
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    const/4 v0, -1
  .line 92
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
    const/high16 v0, -16512
  .line 93
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 194
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 195
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 196
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 197
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
  .line 198
    iput-object p5, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/dialogs/MessageDialog;I)I
  .registers 2
  .line 60
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p1
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$1200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Z
  .registers 1
  .line 60
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->autoShowInputKeyboard:Z
    return p0
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/EditText;Z)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->imeShow(Landroid/widget/EditText;Z)V
    return-void
.end method

.method static synthetic access$1502(Lcom/kongzue/dialogx/dialogs/MessageDialog;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$1600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$1700(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/EditText;Z)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->imeShow(Landroid/widget/EditText;Z)V
    return-void
.end method

.method static synthetic access$1800(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/EditText;Z)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->imeShow(Landroid/widget/EditText;Z)V
    return-void
.end method

.method static synthetic access$1900(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/EditText;Z)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->imeShow(Landroid/widget/EditText;Z)V
    return-void
.end method

.method static synthetic access$2000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  .registers 1
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onDialogInit()V
    return-void
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/dialogs/MessageDialog;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isShow:Z
    return p1
.end method

.method static synthetic access$2100(Ljava/lang/Object;)V
  .registers 1
  .line 60
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->log(Ljava/lang/Object;)V
    return-void
.end method

.method static synthetic access$2200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$2500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method static synthetic access$2800(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$2900(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3000(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$302(Lcom/kongzue/dialogx/dialogs/MessageDialog;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->preShow:Z
    return p1
.end method

.method static synthetic access$3100(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3200(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$3300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$3400(Lcom/kongzue/dialogx/dialogs/MessageDialog;I)I
  .registers 2
  .line 60
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getColor(I)I
    move-result p0
    return p0
.end method

.method static synthetic access$3500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$3600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$3700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$3800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$3900(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$4000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$4900(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  .registers 1
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onDialogShow()V
    return-void
.end method

.method static synthetic access$5000(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$5100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$5200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$5300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$5400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$5500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$5600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$5700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  .registers 1
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$5800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Z
  .registers 1
  .line 60
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dismissAnimFlag:Z
    return p0
.end method

.method static synthetic access$5902(Lcom/kongzue/dialogx/dialogs/MessageDialog;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$6000(Landroid/view/View;)V
  .registers 1
  .line 60
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dismiss(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$6100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$6200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$6300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$6400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$6500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$6600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$6700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$6800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/MessageDialog;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return p0
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .registers 1
  .line 110
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 114
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
    move-result-object p0
    return-object p0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 118
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(II)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
  .line 162
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(II)V
  .line 163
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(III)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId"
    }
  .end annotation
  .registers 4
  .line 150
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(III)V
  .line 151
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(IIII)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "okTextResId",
      "cancelTextResId"
    }
  .end annotation
  .registers 5
  .line 188
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(IIII)V
  .line 189
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(IIIII)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId",
      "otherTextResId"
    }
  .end annotation
  .registers 12
  .line 216
    new-instance v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    move-object v0, v6
    move v1, p0
    move v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(IIIII)V
  .line 217
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v6
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
  .line 156
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 157
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText"
    }
  .end annotation
  .registers 4
  .line 144
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 145
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "okText",
      "cancelText"
    }
  .end annotation
  .registers 5
  .line 182
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 183
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "otherText"
    }
  .end annotation
  .registers 12
  .line 210
    new-instance v6, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    move-object v0, v6
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 211
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v6
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 820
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
  .line 824
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$3;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 1125
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
    return v0
.end method

.method public getButtonOrientation()I
  .registers 2
  .line 1069
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->buttonOrientation:I
    return v0
.end method

.method public getCancelButton()Ljava/lang/CharSequence;
  .registers 2
  .line 890
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getCancelButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 969
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getCancelTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1049
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 1114
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 1115
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
  .registers 2
  .line 1104
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 834
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$4;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  :L0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1302
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 1155
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 1164
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method public getInputText()Ljava/lang/String;
  .registers 2
  .line 1135
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 1136
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 1138
    const-string v0, ""
    return-object v0
.end method

.method public getMessage()Ljava/lang/CharSequence;
  .registers 2
  .line 1003
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getMessageTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1029
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOkButton()Ljava/lang/CharSequence;
  .registers 2
  .line 855
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getOkButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 960
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getOkTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1039
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOnBackPressedListener()Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1095
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1261
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getOtherButton()Ljava/lang/CharSequence;
  .registers 2
  .line 925
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getOtherButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 978
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getOtherTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1059
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 1276
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
    return v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
  .registers 2
  .line 987
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTitleIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1280
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTitleTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1019
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
  .line 1194
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isHide:Z
    const/4 v0, 0
  .line 1195
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->hideWithExitAnim:Z
  .line 1196
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 1197
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method

.method public hideWithExitAnim()V
  .registers 4
    const/4 v0, 1
  .line 1204
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->hideWithExitAnim:Z
  .line 1205
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isHide:Z
  .line 1206
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 1207
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$5;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$5;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  :L0
    return-void
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 1252
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 5
  .line 1079
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 1080
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 1082
    sget-object v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-eqz v0, :L5
  .line 1083
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
  :L5
  .line 1085
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelable:Z
    return v0
.end method

.method public refreshUI()V
  .registers 2
  .line 265
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 266
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$2;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .registers 2
  .line 1119
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 1120
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public restartDialog()V
  .registers 4
  .line 1174
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
  .line 1175
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dismiss(Landroid/view/View;)V
    const/4 v0, 0
  .line 1176
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isShow:Z
  :L0
  .line 1178
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    if-eqz v0, :L1
  .line 1179
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L1
  .line 1181
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->layout(Z)I
    move-result v0
    if-nez v0, :L3
  .line 1182
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L2
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material:I
    goto :L3
  :L2
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material_dark:I
  :L3
    const-wide/16 v1, 0
  .line 1184
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->enterAnimDuration:J
  .line 1185
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
  .line 1186
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
  .line 1187
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L4
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L4
  .line 1188
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show(Landroid/view/View;)V
    return-void
.end method

.method public setAnimResId(II)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "enterResId",
      "exitResId"
    }
  .end annotation
  .registers 3
  .line 1220
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customEnterAnimResId:I
  .line 1221
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customExitAnimResId:I
    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 1129
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
  .line 1130
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColorResId"
    }
  .end annotation
  .registers 2
  .line 1143
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundColor:I
  .line 1144
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 1256
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public setButtonOrientation(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonOrientation"
    }
  .end annotation
  .registers 2
  .line 1073
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->buttonOrientation:I
  .line 1074
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextResId"
    }
  .end annotation
  .registers 2
  .line 900
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
  .line 901
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 3
  .line 918
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
  .line 919
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 920
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 906
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelText"
    }
  .end annotation
  .registers 2
  .line 894
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
  .line 895
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 3
  .line 911
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelText:Ljava/lang/CharSequence;
  .line 912
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 913
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 973
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextInfo"
    }
  .end annotation
  .registers 2
  .line 1053
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1054
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
  .line 1089
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 1090
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 1108
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 1109
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 1247
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 3
  .line 839
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 840
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 1306
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1159
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->enterAnimDuration:J
    return-object p0
.end method

.method public setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterResId"
    }
  .end annotation
  .registers 2
  .line 1226
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customEnterAnimResId:I
    return-object p0
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1168
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->exitAnimDuration:J
    return-object p0
.end method

.method public setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitResId"
    }
  .end annotation
  .registers 2
  .line 1231
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customExitAnimResId:I
    return-object p0
.end method

.method public setMaskColor(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 1149
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maskColor:I
  .line 1150
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 1241
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->maxWidth:I
  .line 1242
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessage(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 1013
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 1014
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 1007
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->message:Ljava/lang/CharSequence;
  .line 1008
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 1033
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1034
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okTextRedId"
    }
  .end annotation
  .registers 2
  .line 865
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 866
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "okTextRedId",
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 3
  .line 883
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 884
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 885
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 871
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okText"
    }
  .end annotation
  .registers 2
  .line 859
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 860
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "okText",
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 3
  .line 876
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okText:Ljava/lang/CharSequence;
  .line 877
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 878
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 964
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOkTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okTextInfo"
    }
  .end annotation
  .registers 2
  .line 1043
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1044
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 1099
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object p0
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 1265
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public setOtherButton(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherTextResId"
    }
  .end annotation
  .registers 2
  .line 935
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
  .line 936
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "otherTextResId",
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 3
  .line 953
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
  .line 954
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 955
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 941
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherText"
    }
  .end annotation
  .registers 2
  .line 929
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
  .line 930
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "otherText",
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 3
  .line 946
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherText:Ljava/lang/CharSequence;
  .line 947
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 948
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;"
    }
  .end annotation
  .registers 2
  .line 982
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOtherTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherTextInfo"
    }
  .end annotation
  .registers 2
  .line 1063
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1064
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 1270
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->backgroundRadius:F
  .line 1271
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 845
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 850
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public setTitle(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 2
  .line 997
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 998
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 991
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->title:Ljava/lang/CharSequence;
  .line 992
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIconResId"
    }
  .end annotation
  .registers 3
  .line 1290
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1291
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 4
  .line 1284
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1285
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 1296
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 1297
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleTextInfo"
    }
  .end annotation
  .registers 2
  .line 1023
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1024
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->refreshUI()V
    return-object p0
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .registers 4
  .line 224
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isHide:Z
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isShow:Z
    if-eqz v0, :L2
  .line 225
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->hideWithExitAnim:Z
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 226
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 227
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$1;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    goto :L1
  :L0
  .line 234
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-object p0
  :L2
  .line 238
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 239
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L5
  .line 240
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->layout(Z)I
    move-result v0
    if-nez v0, :L4
  .line 241
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material:I
    goto :L4
  :L3
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material_dark:I
  :L4
  .line 243
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
  .line 244
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
  .line 245
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L5
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L5
  .line 247
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show(Landroid/view/View;)V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
  .line 252
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 253
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L2
  .line 254
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->layout(Z)I
    move-result v0
    if-nez v0, :L1
  .line 255
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L0
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material:I
    goto :L1
  :L0
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material_dark:I
  :L1
  .line 257
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
  .line 258
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
  .line 259
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L2
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L2
  .line 261
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->show(Landroid/app/Activity;Landroid/view/View;)V
    return-void
.end method

.method protected shutdown()V
  .registers 1
  .line 1237
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dismiss()V
    return-void
.end method
