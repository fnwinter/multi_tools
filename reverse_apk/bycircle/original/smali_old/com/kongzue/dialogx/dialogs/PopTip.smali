.class public Lcom/kongzue/dialogx/dialogs/PopTip;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.implements Lcom/kongzue/dialogx/interfaces/NoTouchInterface;
.source "PopTip.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
  }
.end annotation

.field public final static TIME_NO_AUTO_DISMISS_DELAY:I = -1

.field public static overrideEnterAnimRes:I = 0

.field public static overrideEnterDuration:J = -1L

.field public static overrideExitAnimRes:I = 0

.field public static overrideExitDuration:J = -1L

.field protected static popTipList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
.end field

.field protected align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;

.field protected autoDismissDelay:J

.field protected autoDismissTimer:Ljava/util/Timer;

.field protected backgroundRadius:F

.field protected bodyMargin:[I

.field protected buttonText:Ljava/lang/CharSequence;

.field protected buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected dialogImpl:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
.end field

.field private dialogView:Landroid/view/View;

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
.end field

.field protected enterAnimResId:I

.field protected exitAnimResId:I

.field protected iconResId:I

.field private isHide:Z

.field protected me:Lcom/kongzue/dialogx/dialogs/PopTip;

.field protected message:Ljava/lang/CharSequence;

.field protected messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
.end field

.field protected onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
.end field

.field protected onPopTipClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
.end field

.field protected preRecycle:Z

.field protected tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected constructor <init>()V
  .registers 4
  .line 88
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
    return-void
.end method

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 5
  .line 116
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 117
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "buttonTextResId"
    }
  .end annotation
  .registers 6
  .line 142
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 143
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 144
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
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
      "iconResId",
      "messageResId",
      "buttonTextResId"
    }
  .end annotation
  .registers 7
  .line 131
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 132
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
  .line 133
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 134
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IIILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "messageResId",
      "buttonTextResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(III",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 170
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 171
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
  .line 172
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 173
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 174
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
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
      "messageResId",
      "buttonTextResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 183
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 184
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 185
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 186
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 152
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 153
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 154
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "iconResId",
      "message"
    }
  .end annotation
  .registers 6
  .line 120
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 121
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
  .line 122
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 157
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 158
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
  .line 159
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 160
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "message",
      "buttonText"
    }
  .end annotation
  .registers 7
  .line 125
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 126
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
  .line 127
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 128
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "message",
      "buttonText",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 163
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 164
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
  .line 165
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 166
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 167
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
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
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 108
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 109
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 5
  .line 112
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 113
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 147
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 148
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 149
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "buttonText"
    }
  .end annotation
  .registers 6
  .line 137
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 138
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 139
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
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
      "message",
      "buttonText",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 177
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 67
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v0, 0
  .line 69
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 70
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    const/high16 v1, -16512
  .line 76
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 84
    new-instance v1, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v1 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 85
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
  .line 697
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 178
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 179
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 180
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/PopTip;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1000(Lcom/kongzue/dialogx/dialogs/PopTip;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundColor:I
    return p0
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/dialogs/PopTip;I)I
  .registers 2
  .line 55
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundColor:I
    return p1
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/PopTip;)I
  .registers 1
  .line 55
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1200(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 55
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 55
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  .registers 1
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$1500(Lcom/kongzue/dialogx/dialogs/PopTip;)Z
  .registers 1
  .line 55
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dismissAnimFlag:Z
    return p0
.end method

.method static synthetic access$1602(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$1700(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$1800(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$1900(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2000(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isShow:Z
    return p1
.end method

.method static synthetic access$2100(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2200(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2300(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2400(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2500(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  .registers 1
  .line 55
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->waitForDismiss()V
    return-void
.end method

.method static synthetic access$2600(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2700(Lcom/kongzue/dialogx/dialogs/PopTip;)J
  .registers 3
  .line 55
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2800(Lcom/kongzue/dialogx/dialogs/PopTip;)Z
  .registers 1
  .line 55
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isShow:Z
    return p0
.end method

.method static synthetic access$302(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preShow:Z
    return p1
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/dialogs/PopTip;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  .registers 1
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->onDialogShow()V
    return-void
.end method

.method static synthetic access$602(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isShow:Z
    return p1
.end method

.method static synthetic access$700(Lcom/kongzue/dialogx/dialogs/PopTip;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/PopTip;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 55
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$900(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  .registers 1
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->onDialogInit()V
    return-void
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 1
  .line 97
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 101
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopTip;
    move-result-object p0
    return-object p0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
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
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 2
  .line 105
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
    move-result-object p0
    return-object p0
.end method

.method private moveUp()V
  .registers 7
  .line 719
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    if-eqz v0, :L10
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    if-eqz v0, :L10
  .line 720
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
  .line 721
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v1
    if-eqz v1, :L10
    if-nez v0, :L0
    goto/16 :L10
  :L0
  .line 722
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    if-eqz v1, :L1
  .line 723
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  :L1
  .line 724
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    if-nez v1, :L2
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  :L2
  .line 726
    sget-object v1, Lcom/kongzue/dialogx/dialogs/PopTip$6;->$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopTipSettings$ALIGN:[I
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->ordinal()I
    move-result v2
    aget v1, v1, v2
    const v2, 1067869798
    const/4 v3, 2
    const/4 v4, 1
    if-eq v1, v4, :L5
    if-eq v1, v3, :L4
    const/4 v5, 3
    if-eq v1, v5, :L4
    const/4 v5, 4
    if-eq v1, v5, :L3
    const/4 v5, 5
    if-eq v1, v5, :L4
    const/4 v1, 0
    goto :L6
  :L3
  .line 731
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v1
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingTop()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    goto :L6
  :L4
  .line 736
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v1
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v2
    sub-float/2addr v1, v5
    goto :L6
  :L5
  .line 728
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v1
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v2
    add-float/2addr v1, v5
  :L6
  .line 739
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v2
    instance-of v2, v2, Landroid/animation/ValueAnimator;
    if-eqz v2, :L7
  .line 740
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/animation/ValueAnimator;
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->end()V
  :L7
  .line 742
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v2
    new-array v3, v3, [F
    const/4 v5, 0
    aput v2, v3, v5
    aput v1, v3, v4
    invoke-static { v3 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 743
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 744
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$2;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;)V
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 757
    iget-wide v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    const-wide/16 v4, -1
    cmp-long v0, v2, v4
    if-nez v0, :L8
    const-wide/16 v2, 300
    goto :L9
  :L8
    iget-wide v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  :L9
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object v0
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v3, 16384
    invoke-direct { v2, v3 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 758
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
    nop
  :L10
    return-void
.end method

.method public static show(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 202
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(I)V
  .line 203
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(II)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "buttonTextResId"
    }
  .end annotation
  .registers 3
  .line 226
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(II)V
  .line 227
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(IIILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "messageResId",
      "buttonTextResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(III",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 5
  .line 256
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(IIILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 257
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(IILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "messageResId",
      "buttonTextResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 4
  .line 268
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(IILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 269
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(ILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 3
  .line 214
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(ILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 215
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "iconResId",
      "message"
    }
  .end annotation
  .registers 3
  .line 238
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(ILjava/lang/CharSequence;)V
  .line 239
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 4
  .line 232
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(ILjava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 233
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "message",
      "buttonText"
    }
  .end annotation
  .registers 4
  .line 244
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 245
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "message",
      "buttonText",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 5
  .line 250
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 251
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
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
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 2
  .line 190
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 191
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 196
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(Ljava/lang/CharSequence;)V
  .line 197
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 3
  .line 208
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 209
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "buttonText"
    }
  .end annotation
  .registers 3
  .line 220
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 221
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "message",
      "buttonText",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 4
  .line 262
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 263
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object v0
.end method

.method private waitForDismiss()V
  .registers 3
    const/4 v0, 1
  .line 705
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
  .line 706
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L3
  .line 707
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 708
    iget-boolean v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->preRecycle:Z
    if-nez v1, :L0
    return-void
  :L1
  .line 712
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 713
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->dismiss(Landroid/view/View;)V
    goto :L2
  :L3
    return-void
.end method

.method public autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "delay"
    }
  .end annotation
  .registers 5
  .line 399
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismissDelay:J
  .line 400
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismissTimer:Ljava/util/Timer;
    if-eqz v0, :L0
  .line 401
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
  :L0
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-gez v0, :L1
    return-object p0
  :L1
  .line 404
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismissTimer:Ljava/util/Timer;
  .line 405
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopTip$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;)V
    invoke-virtual { v0, v1, p1, p2 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    return-object p0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 392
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
  .line 773
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$4;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getAlign()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .registers 2
  .line 825
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    return-object v0
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 946
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundColor:I
    return v0
.end method

.method public getButtonText()Ljava/lang/CharSequence;
  .registers 2
  .line 861
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getButtonTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 906
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 814
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 815
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
  .registers 2
  .line 804
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 783
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$5;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$5;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  :L0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1180
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 962
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 971
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-wide v0
.end method

.method public getIconResId()I
  .registers 2
  .line 835
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
    return v0
.end method

.method public getMarginBottom()I
  .registers 3
  .line 1123
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 3
    aget v0, v0, v1
    return v0
.end method

.method public getMarginLeft()I
  .registers 3
  .line 1111
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 0
    aget v0, v0, v1
    return v0
.end method

.method public getMarginRight()I
  .registers 3
  .line 1119
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 2
    aget v0, v0, v1
    return v0
.end method

.method public getMarginTop()I
  .registers 3
  .line 1115
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 1
    aget v0, v0, v1
    return v0
.end method

.method public getMessage()Ljava/lang/CharSequence;
  .registers 2
  .line 845
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getMessageTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 896
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOnButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 916
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getOnPopTipClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 936
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onPopTipClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 1176
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
    return v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
  .line 1045
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isHide:Z
  .line 1046
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 1047
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method

.method public iconError()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 3
    const/4 v0, 0
  .line 1147
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 1148
    sget v0, Lcom/kongzue/dialogx/R$mipmap;->ico_dialogx_error:I
  .line 1149
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->defaultIconError()I
    move-result v1
    if-eqz v1, :L0
  .line 1150
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->defaultIconError()I
    move-result v0
  :L0
  .line 1152
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object p0
.end method

.method public iconSuccess()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 3
    const/4 v0, 0
  .line 1127
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 1128
    sget v0, Lcom/kongzue/dialogx/R$mipmap;->ico_dialogx_success:I
  .line 1129
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->defaultIconSuccess()I
    move-result v1
    if-eqz v1, :L0
  .line 1130
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->defaultIconSuccess()I
    move-result v0
  :L0
  .line 1132
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object p0
.end method

.method public iconWarning()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 3
    const/4 v0, 0
  .line 1137
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 1138
    sget v0, Lcom/kongzue/dialogx/R$mipmap;->ico_dialogx_warning:I
  .line 1139
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->defaultIconWarning()I
    move-result v1
    if-eqz v1, :L0
  .line 1140
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->defaultIconWarning()I
    move-result v0
  :L0
  .line 1142
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object p0
.end method

.method public isAutoTintIconInLightOrDarkMode()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 926
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isTintIcon()Z
    move-result v0
    return v0
.end method

.method public isCancelable()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public isTintIcon()Z
  .registers 3
  .line 1157
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    if-eqz v0, :L0
  .line 1158
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->tintIcon()Z
    move-result v0
    return v0
  :L0
  .line 1160
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v1, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method public noAutoDismiss()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 3
    const-wide/16 v0, -1
  .line 439
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object p0
.end method

.method public refreshUI()V
  .registers 2
  .line 763
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 764
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$3;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 2
  .line 819
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 820
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public resetAutoDismissTimer()V
  .registers 3
  .line 415
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismissDelay:J
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopTip;
    return-void
.end method

.method public restartDialog()V
  .registers 6
  .line 981
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 982
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->dismiss(Landroid/view/View;)V
  .line 983
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isShow:Z
  :L0
  .line 985
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    if-eqz v0, :L1
  .line 986
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L1
  .line 989
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopTip:Z
    if-eqz v0, :L4
  .line 991
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L2
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
  .line 992
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    if-eqz v0, :L6
  .line 995
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->dismiss()V
    goto :L6
  :L4
  .line 998
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L6
  :L5
  .line 999
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v1, v0, :L6
  .line 1000
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 1001
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->moveUp()V
    add-int/lit8 v1, v1, 1
    goto :L5
  :L6
  .line 1005
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-nez v0, :L7
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
  :L7
  .line 1006
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1008
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L8
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material:I
    goto :L9
  :L8
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material_dark:I
  :L9
  .line 1009
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    if-eqz v1, :L23
  .line 1010
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->layout(Z)I
    move-result v1
    if-eqz v1, :L10
  .line 1011
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->layout(Z)I
    move-result v0
  :L10
  .line 1013
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    if-nez v1, :L12
  .line 1014
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v1
    if-nez v1, :L11
  .line 1015
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->BOTTOM:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    goto :L12
  :L11
  .line 1017
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  :L12
  .line 1020
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->enterAnimResId(Z)I
    move-result v1
  .line 1021
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->exitAnimResId(Z)I
    move-result v2
  .line 1022
    iget v3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
    if-nez v3, :L14
    sget v3, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideEnterAnimRes:I
    if-nez v3, :L14
    if-eqz v1, :L13
    goto :L15
  :L13
    sget v1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    goto :L15
  :L14
    move v1, v3
  :L15
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 1025
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    if-nez v1, :L17
    sget v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideExitAnimRes:I
    if-nez v1, :L17
    if-eqz v2, :L16
    goto :L18
  :L16
    sget v2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    goto :L18
  :L17
    move v2, v1
  :L18
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
  .line 1028
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    const-wide/16 v3, -1
    cmp-long v1, v1, v3
    if-nez v1, :L19
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideEnterDuration:J
    goto :L20
  :L19
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  :L20
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  .line 1031
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    cmp-long v1, v1, v3
    if-nez v1, :L21
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideExitDuration:J
    goto :L22
  :L21
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
  :L22
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
  :L23
    const-wide/16 v1, 0
  .line 1035
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  .line 1036
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
  .line 1037
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
  .line 1038
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    if-eqz v0, :L24
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L24
  .line 1039
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show(Landroid/view/View;)V
    return-void
.end method

.method public setAlign(Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "align"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 830
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    return-object p0
.end method

.method public setAnimResId(II)Lcom/kongzue/dialogx/dialogs/PopTip;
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
  .line 1052
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 1053
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    return-object p0
.end method

.method public setAutoTintIconInLightOrDarkMode(Z)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoTintIconInLightOrDarkMode"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 931
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopTip;
    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 950
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundColor:I
  .line 951
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColorResId"
    }
  .end annotation
  .registers 2
  .line 956
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundColor:I
  .line 957
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setButton(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonTextResId"
    }
  .end annotation
  .registers 2
  .line 871
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 872
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "buttonTextResId",
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 3
  .line 884
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 885
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 886
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 2
  .line 891
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonText"
    }
  .end annotation
  .registers 2
  .line 865
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 866
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "buttonText",
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 3
  .line 877
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonText:Ljava/lang/CharSequence;
  .line 878
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 879
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setButtonTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonTextInfo"
    }
  .end annotation
  .registers 2
  .line 910
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 911
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopTip;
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
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 2
  .line 808
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 809
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 1073
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/PopTip;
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
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 3
  .line 788
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 789
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/PopTip;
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
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 2
  .line 1184
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 966
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    return-object p0
.end method

.method public setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterResId"
    }
  .end annotation
  .registers 2
  .line 1058
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
    return-object p0
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 975
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    return-object p0
.end method

.method public setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitResId"
    }
  .end annotation
  .registers 2
  .line 1063
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    return-object p0
.end method

.method public setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "iconResId"
    }
  .end annotation
  .registers 2
  .line 839
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->iconResId:I
  .line 840
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMargin(IIII)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "left",
      "top",
      "right",
      "bottom"
    }
  .end annotation
  .registers 7
  .line 1078
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 0
    aput p1, v0, v1
    const/4 p1, 1
  .line 1079
    aput p2, v0, p1
    const/4 p1, 2
  .line 1080
    aput p3, v0, p1
    const/4 p1, 3
  .line 1081
    aput p4, v0, p1
  .line 1082
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMarginBottom(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bottom"
    }
  .end annotation
  .registers 4
  .line 1105
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 3
    aput p1, v0, v1
  .line 1106
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMarginLeft(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "left"
    }
  .end annotation
  .registers 4
  .line 1087
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 0
    aput p1, v0, v1
  .line 1088
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMarginRight(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "right"
    }
  .end annotation
  .registers 4
  .line 1099
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 2
    aput p1, v0, v1
  .line 1100
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMarginTop(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "top"
    }
  .end annotation
  .registers 4
  .line 1093
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->bodyMargin:[I
    const/4 v1, 1
    aput p1, v0, v1
  .line 1094
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMessage(I)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 855
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 856
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 849
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->message:Ljava/lang/CharSequence;
  .line 850
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 900
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 901
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setOnButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 2
  .line 920
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOnPopTipClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onPopTipClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopTip;"
    }
  .end annotation
  .registers 2
  .line 940
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->onPopTipClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 941
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 1170
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->backgroundRadius:F
  .line 1171
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 794
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 799
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tintIcon"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 1164
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 1165
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->refreshUI()V
    return-object p0
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 6
  .line 274
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isHide:Z
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 275
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    return-object p0
  :L0
  .line 278
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 279
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L23
  .line 280
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopTip:Z
    if-eqz v0, :L3
  .line 282
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 283
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    if-eqz v0, :L5
  .line 286
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->dismiss()V
    goto :L5
  :L3
  .line 289
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L5
  :L4
  .line 290
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v1, v0, :L5
  .line 291
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 292
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->moveUp()V
    add-int/lit8 v1, v1, 1
    goto :L4
  :L5
  .line 296
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-nez v0, :L6
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
  :L6
  .line 297
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 298
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L7
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material:I
    goto :L8
  :L7
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material_dark:I
  :L8
  .line 299
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    if-eqz v1, :L22
  .line 300
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->layout(Z)I
    move-result v1
    if-eqz v1, :L9
  .line 301
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->layout(Z)I
    move-result v0
  :L9
  .line 303
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    if-nez v1, :L11
  .line 304
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v1
    if-nez v1, :L10
  .line 305
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->BOTTOM:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    goto :L11
  :L10
  .line 307
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  :L11
  .line 310
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->enterAnimResId(Z)I
    move-result v1
  .line 311
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->exitAnimResId(Z)I
    move-result v2
  .line 312
    iget v3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
    if-nez v3, :L13
    sget v3, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideEnterAnimRes:I
    if-nez v3, :L13
    if-eqz v1, :L12
    goto :L14
  :L12
    sget v1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    goto :L14
  :L13
    move v1, v3
  :L14
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 315
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    if-nez v1, :L16
    sget v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideExitAnimRes:I
    if-nez v1, :L16
    if-eqz v2, :L15
    goto :L17
  :L15
    sget v2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    goto :L17
  :L16
    move v2, v1
  :L17
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
  .line 318
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    const-wide/16 v3, -1
    cmp-long v1, v1, v3
    if-nez v1, :L18
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideEnterDuration:J
    goto :L19
  :L18
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  :L19
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  .line 321
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    cmp-long v1, v1, v3
    if-nez v1, :L20
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideExitDuration:J
    goto :L21
  :L20
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
  :L21
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
  :L22
  .line 325
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
  .line 326
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
  .line 327
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    if-eqz v0, :L23
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L23
  .line 329
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show(Landroid/view/View;)V
    return-object p0
.end method

.method public show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/PopTip;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 7
  .line 334
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 335
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    if-eqz v0, :L22
  .line 336
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopTip:Z
    if-eqz v0, :L2
  .line 338
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
  .line 339
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopTip;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L4
  .line 342
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->dismiss()V
    goto :L4
  :L2
  .line 345
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L4
    const/4 v0, 0
  :L3
  .line 346
    sget-object v1, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L4
  .line 347
    sget-object v1, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 348
    invoke-direct { v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->moveUp()V
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
  .line 352
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-nez v0, :L5
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
  :L5
  .line 353
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 354
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L6
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material:I
    goto :L7
  :L6
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material_dark:I
  :L7
  .line 355
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    if-eqz v1, :L21
  .line 356
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->layout(Z)I
    move-result v1
    if-eqz v1, :L8
  .line 357
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->layout(Z)I
    move-result v0
  :L8
  .line 360
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    if-nez v1, :L10
  .line 361
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v1
    if-nez v1, :L9
  .line 362
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->BOTTOM:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    goto :L10
  :L9
  .line 364
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  :L10
  .line 367
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->enterAnimResId(Z)I
    move-result v1
  .line 368
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->isLightTheme()Z
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;->exitAnimResId(Z)I
    move-result v2
  .line 369
    iget v3, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
    if-nez v3, :L12
    sget v3, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideEnterAnimRes:I
    if-nez v3, :L12
    if-eqz v1, :L11
    goto :L13
  :L11
    sget v1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    goto :L13
  :L12
    move v1, v3
  :L13
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  .line 372
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    if-nez v1, :L15
    sget v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideExitAnimRes:I
    if-nez v1, :L15
    if-eqz v2, :L14
    goto :L16
  :L14
    sget v2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    goto :L16
  :L15
    move v2, v1
  :L16
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
  .line 375
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
    const-wide/16 v3, -1
    cmp-long v1, v1, v3
    if-nez v1, :L17
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideEnterDuration:J
    goto :L18
  :L17
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  :L18
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimDuration:J
  .line 378
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
    cmp-long v1, v1, v3
    if-nez v1, :L19
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopTip;->overrideExitDuration:J
    goto :L20
  :L19
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
  :L20
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimDuration:J
  :L21
  .line 382
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
  .line 383
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
  .line 384
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    if-eqz v0, :L22
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L22
  .line 386
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogView:Landroid/view/View;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show(Landroid/app/Activity;Landroid/view/View;)V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 55
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
    move-result-object v0
    return-object v0
.end method

.method public showAlways()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 2
  .line 435
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->noAutoDismiss()Lcom/kongzue/dialogx/dialogs/PopTip;
    move-result-object v0
    return-object v0
.end method

.method public showLong()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 3
    const-wide/16 v0, 3500
  .line 427
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 428
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preShow:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isShow:Z
    if-nez v0, :L0
  .line 429
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
  :L0
    return-object p0
.end method

.method public showShort()Lcom/kongzue/dialogx/dialogs/PopTip;
  .registers 3
    const-wide/16 v0, 2000
  .line 419
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 420
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->preShow:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip;->isShow:Z
    if-nez v0, :L0
  .line 421
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->show()Lcom/kongzue/dialogx/dialogs/PopTip;
  :L0
    return-object p0
.end method

.method protected shutdown()V
  .registers 1
  .line 1069
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->dismiss()V
    return-void
.end method
