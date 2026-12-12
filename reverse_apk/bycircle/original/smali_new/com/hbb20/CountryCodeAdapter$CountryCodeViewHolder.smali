.class Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "CountryCodeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodeAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "CountryCodeViewHolder"
.end annotation

.field divider:Landroid/view/View;

.field imageViewFlag:Landroid/widget/ImageView;

.field linearFlagHolder:Landroid/widget/LinearLayout;

.field relativeLayout_main:Landroid/widget/RelativeLayout;

.field textView_code:Landroid/widget/TextView;

.field textView_name:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/hbb20/CountryCodeAdapter;

.method public constructor <init>(Lcom/hbb20/CountryCodeAdapter;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      "this$0",
      "itemView"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 5
  .line 219
    iput-object p1, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->this$0:Lcom/hbb20/CountryCodeAdapter;
  .line 220
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 221
    check-cast p2, Landroid/widget/RelativeLayout;
    iput-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->relativeLayout_main:Landroid/widget/RelativeLayout;
  .line 222
    sget v0, Lcom/hbb20/R$id;->textView_countryName:I
    invoke-virtual { p2, v0 }, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_name:Landroid/widget/TextView;
  .line 223
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->relativeLayout_main:Landroid/widget/RelativeLayout;
    sget v0, Lcom/hbb20/R$id;->textView_code:I
    invoke-virtual { p2, v0 }, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
  .line 224
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->relativeLayout_main:Landroid/widget/RelativeLayout;
    sget v0, Lcom/hbb20/R$id;->image_flag:I
    invoke-virtual { p2, v0 }, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
    iput-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->imageViewFlag:Landroid/widget/ImageView;
  .line 225
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->relativeLayout_main:Landroid/widget/RelativeLayout;
    sget v0, Lcom/hbb20/R$id;->linear_flag_holder:I
    invoke-virtual { p2, v0 }, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/LinearLayout;
    iput-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->linearFlagHolder:Landroid/widget/LinearLayout;
  .line 226
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->relativeLayout_main:Landroid/widget/RelativeLayout;
    sget v0, Lcom/hbb20/R$id;->preferenceDivider:I
    invoke-virtual { p2, v0 }, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;
    move-result-object p2
    iput-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->divider:Landroid/view/View;
  .line 228
    iget-object p2, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p2 }, Lcom/hbb20/CountryCodePicker;->getDialogTextColor()I
    move-result p2
    if-eqz p2, :L0
  .line 229
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_name:Landroid/widget/TextView;
    iget-object v0, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogTextColor()I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 230
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    iget-object v0, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogTextColor()I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 231
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->divider:Landroid/view/View;
    iget-object v0, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogTextColor()I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/view/View;->setBackgroundColor(I)V
  :L0
  .line 235
    iget-object p2, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p2 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object p2
    if-eqz p2, :L4
  .line 236
    iget-object p2, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p2 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFaceStyle()I
    move-result p2
    const/16 v0, -99
    if-eq p2, v0, :L1
  .line 237
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    iget-object v0, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    iget-object v1, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFaceStyle()I
    move-result v1
    invoke-virtual { p2, v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 238
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_name:Landroid/widget/TextView;
    iget-object v0, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    iget-object p1, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFaceStyle()I
    move-result p1
    invoke-virtual { p2, v0, p1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    return-void
  :L1
  .line 240
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    iget-object v0, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v0 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 241
    iget-object p2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_name:Landroid/widget/TextView;
    iget-object p1, p1, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->getDialogTypeFace()Landroid/graphics/Typeface;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L2
    return-void
  :L3
    move-exception p1
  .line 245
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L4
    return-void
.end method

.method public getMainView()Landroid/widget/RelativeLayout;
  .registers 2
  .line 291
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->relativeLayout_main:Landroid/widget/RelativeLayout;
    return-object v0
.end method

.method public setCountry(Lcom/hbb20/CCPCountry;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ccpCountry"
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    const/16 v1, 8
    if-eqz p1, :L6
  .line 251
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->divider:Landroid/view/View;
    invoke-virtual { v2, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 252
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_name:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 253
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 254
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v2, v2, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v2 }, Lcom/hbb20/CountryCodePicker;->isCcpDialogShowPhoneCode()Z
    move-result v2
    if-eqz v2, :L0
  .line 255
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L1
  :L0
  .line 257
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 262
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v2, v2, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v2 }, Lcom/hbb20/CountryCodePicker;->getCcpDialogShowFlag()Z
    move-result v2
    const-string v3, ""
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v2, v2, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    iget-boolean v2, v2, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
    if-eqz v2, :L2
  .line 264
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { p1 }, Lcom/hbb20/CCPCountry;->getFlagEmoji(Lcom/hbb20/CCPCountry;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "   "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  :L2
  .line 267
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 269
    iget-object v3, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v3, v3, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v3 }, Lcom/hbb20/CountryCodePicker;->getCcpDialogShowNameCode()Z
    move-result v3
    if-eqz v3, :L3
  .line 270
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " ("
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ")"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  :L3
  .line 273
    iget-object v3, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_name:Landroid/widget/TextView;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 274
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "+"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 276
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v2, v2, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-virtual { v2 }, Lcom/hbb20/CountryCodePicker;->getCcpDialogShowFlag()Z
    move-result v2
    if-eqz v2, :L5
    iget-object v2, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->this$0:Lcom/hbb20/CountryCodeAdapter;
    iget-object v2, v2, Lcom/hbb20/CountryCodeAdapter;->codePicker:Lcom/hbb20/CountryCodePicker;
    iget-boolean v2, v2, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
    if-eqz v2, :L4
    goto :L5
  :L4
  .line 279
    iget-object v1, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->linearFlagHolder:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 280
    iget-object v0, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->imageViewFlag:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getFlagID()I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    return-void
  :L5
  .line 277
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->linearFlagHolder:Landroid/widget/LinearLayout;
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
  :L6
  .line 283
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->divider:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 284
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_name:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 285
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->textView_code:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 286
    iget-object p1, p0, Lcom/hbb20/CountryCodeAdapter$CountryCodeViewHolder;->linearFlagHolder:Landroid/widget/LinearLayout;
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
.end method
