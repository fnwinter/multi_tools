.class public final Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "ResetPasswordActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->showImgDialog(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/OnBindView<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1",
    "Lcom/kongzue/dialogx/interfaces/OnBindView;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onBind",
    "",
    "dialog",
    "v",
    "Landroid/view/View;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic $base64Img:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;

.method public static synthetic $r8$lambda$Fhz1zo9jaKSakoysbkF_h2C8Oik(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;->onBind$lambda$2$lambda$1(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$n\u002dym64rD0hbqzwpSG0b5JLfvGDQ(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;I)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;->$base64Img:Ljava/lang/String;
    iput-object p2, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
  .line 129
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 145
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 4
  .line 149
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p3
    check-cast p3, Ljava/lang/CharSequence;
    invoke-interface { p3 }, Ljava/lang/CharSequence;->length()I
    move-result p3
    if-nez p3, :L0
  .line 150
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget p2, Lcom/ltwoo/estep/R$string;->please_enter_the_verification_code:I
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p2, "getString(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 153
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$sendSMS(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Ljava/lang/String;)V
  .line 154
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 131
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;->$base64Img:Ljava/lang/String;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
  .line 132
    sget v2, Lcom/ltwoo/estep/R$id;->iv_code:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
    const/4 v3, 0
  .line 135
    invoke-static { v0, v3 }, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v0
    const-string v4, "decode(...)"
    invoke-static { v0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 137
    array-length v4, v0
    invoke-static { v0, v3, v4 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 139
    move-object v3, v1
    check-cast v3, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v3 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v3
  .line 140
    invoke-virtual { v3, v0 }, Lcom/bumptech/glide/RequestManager;->load(Landroid/graphics/Bitmap;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 141
    invoke-virtual { v0, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->et_content:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
  .line 143
    sget v2, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
  .line 144
    new-instance v3, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1$$ExternalSyntheticLambda0;
    invoke-direct { v3, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 147
    sget v2, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 148
    new-instance v2, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1$$ExternalSyntheticLambda1;
    invoke-direct { v2, v0, v1, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1$$ExternalSyntheticLambda1;-><init>(Landroid/widget/EditText;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 129
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$showImgDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
