package com.luck.picture.lib.adapter.holder;

import android.content.Context;
import android.graphics.ColorFilter;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.adapter.PictureImageGridAdapter;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.utils.AnimUtils;
import com.luck.picture.lib.utils.ValueOf;

public class BaseRecyclerMediaHolder extends RecyclerView.ViewHolder {
  public View btnCheck;
  
  private ColorFilter defaultColorFilter;
  
  public boolean isHandleMask;
  
  public boolean isSelectNumberStyle;
  
  public ImageView ivPicture;
  
  private PictureImageGridAdapter.OnItemClickListener listener;
  
  public Context mContext;
  
  private ColorFilter maskWhiteColorFilter;
  
  private ColorFilter selectColorFilter;
  
  public SelectorConfig selectorConfig;
  
  public TextView tvCheck;
  
  public BaseRecyclerMediaHolder(View paramView) {
    super(paramView);
  }
  
  public BaseRecyclerMediaHolder(View paramView, SelectorConfig paramSelectorConfig) {
    // Byte code:
    //   0: aload_0
    //   1: aload_1
    //   2: invokespecial <init> : (Landroid/view/View;)V
    //   5: aload_0
    //   6: aload_2
    //   7: putfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   10: aload_1
    //   11: invokevirtual getContext : ()Landroid/content/Context;
    //   14: astore #9
    //   16: aload_0
    //   17: aload #9
    //   19: putfield mContext : Landroid/content/Context;
    //   22: aload_0
    //   23: aload #9
    //   25: getstatic com/luck/picture/lib/R$color.ps_color_20 : I
    //   28: invokestatic getColorFilter : (Landroid/content/Context;I)Landroid/graphics/ColorFilter;
    //   31: putfield defaultColorFilter : Landroid/graphics/ColorFilter;
    //   34: aload_0
    //   35: aload_0
    //   36: getfield mContext : Landroid/content/Context;
    //   39: getstatic com/luck/picture/lib/R$color.ps_color_80 : I
    //   42: invokestatic getColorFilter : (Landroid/content/Context;I)Landroid/graphics/ColorFilter;
    //   45: putfield selectColorFilter : Landroid/graphics/ColorFilter;
    //   48: aload_0
    //   49: aload_0
    //   50: getfield mContext : Landroid/content/Context;
    //   53: getstatic com/luck/picture/lib/R$color.ps_color_half_white : I
    //   56: invokestatic getColorFilter : (Landroid/content/Context;I)Landroid/graphics/ColorFilter;
    //   59: putfield maskWhiteColorFilter : Landroid/graphics/ColorFilter;
    //   62: aload_0
    //   63: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   66: getfield selectorStyle : Lcom/luck/picture/lib/style/PictureSelectorStyle;
    //   69: invokevirtual getSelectMainStyle : ()Lcom/luck/picture/lib/style/SelectMainStyle;
    //   72: astore #9
    //   74: aload_0
    //   75: aload #9
    //   77: invokevirtual isSelectNumberStyle : ()Z
    //   80: putfield isSelectNumberStyle : Z
    //   83: aload_0
    //   84: aload_1
    //   85: getstatic com/luck/picture/lib/R$id.ivPicture : I
    //   88: invokevirtual findViewById : (I)Landroid/view/View;
    //   91: checkcast android/widget/ImageView
    //   94: putfield ivPicture : Landroid/widget/ImageView;
    //   97: aload_0
    //   98: aload_1
    //   99: getstatic com/luck/picture/lib/R$id.tvCheck : I
    //   102: invokevirtual findViewById : (I)Landroid/view/View;
    //   105: checkcast android/widget/TextView
    //   108: putfield tvCheck : Landroid/widget/TextView;
    //   111: aload_0
    //   112: aload_1
    //   113: getstatic com/luck/picture/lib/R$id.btnCheck : I
    //   116: invokevirtual findViewById : (I)Landroid/view/View;
    //   119: putfield btnCheck : Landroid/view/View;
    //   122: aload_2
    //   123: getfield selectionMode : I
    //   126: istore_3
    //   127: iconst_0
    //   128: istore #4
    //   130: iconst_1
    //   131: istore #8
    //   133: iload_3
    //   134: iconst_1
    //   135: if_icmpne -> 166
    //   138: aload_2
    //   139: getfield isDirectReturnSingle : Z
    //   142: ifeq -> 166
    //   145: aload_0
    //   146: getfield tvCheck : Landroid/widget/TextView;
    //   149: bipush #8
    //   151: invokevirtual setVisibility : (I)V
    //   154: aload_0
    //   155: getfield btnCheck : Landroid/view/View;
    //   158: bipush #8
    //   160: invokevirtual setVisibility : (I)V
    //   163: goto -> 182
    //   166: aload_0
    //   167: getfield tvCheck : Landroid/widget/TextView;
    //   170: iconst_0
    //   171: invokevirtual setVisibility : (I)V
    //   174: aload_0
    //   175: getfield btnCheck : Landroid/view/View;
    //   178: iconst_0
    //   179: invokevirtual setVisibility : (I)V
    //   182: aload_2
    //   183: getfield isDirectReturnSingle : Z
    //   186: ifne -> 216
    //   189: iload #8
    //   191: istore #7
    //   193: aload_2
    //   194: getfield selectionMode : I
    //   197: iconst_1
    //   198: if_icmpeq -> 219
    //   201: aload_2
    //   202: getfield selectionMode : I
    //   205: iconst_2
    //   206: if_icmpne -> 216
    //   209: iload #8
    //   211: istore #7
    //   213: goto -> 219
    //   216: iconst_0
    //   217: istore #7
    //   219: aload_0
    //   220: iload #7
    //   222: putfield isHandleMask : Z
    //   225: aload #9
    //   227: invokevirtual getAdapterSelectTextSize : ()I
    //   230: istore_3
    //   231: iload_3
    //   232: invokestatic checkSizeValidity : (I)Z
    //   235: ifeq -> 247
    //   238: aload_0
    //   239: getfield tvCheck : Landroid/widget/TextView;
    //   242: iload_3
    //   243: i2f
    //   244: invokevirtual setTextSize : (F)V
    //   247: aload #9
    //   249: invokevirtual getAdapterSelectTextColor : ()I
    //   252: istore_3
    //   253: iload_3
    //   254: invokestatic checkStyleValidity : (I)Z
    //   257: ifeq -> 268
    //   260: aload_0
    //   261: getfield tvCheck : Landroid/widget/TextView;
    //   264: iload_3
    //   265: invokevirtual setTextColor : (I)V
    //   268: aload #9
    //   270: invokevirtual getSelectBackground : ()I
    //   273: istore_3
    //   274: iload_3
    //   275: invokestatic checkStyleValidity : (I)Z
    //   278: ifeq -> 289
    //   281: aload_0
    //   282: getfield tvCheck : Landroid/widget/TextView;
    //   285: iload_3
    //   286: invokevirtual setBackgroundResource : (I)V
    //   289: aload #9
    //   291: invokevirtual getAdapterSelectStyleGravity : ()[I
    //   294: astore_1
    //   295: aload_1
    //   296: invokestatic checkArrayValidity : ([I)Z
    //   299: ifeq -> 466
    //   302: aload_0
    //   303: getfield tvCheck : Landroid/widget/TextView;
    //   306: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   309: instanceof android/widget/RelativeLayout$LayoutParams
    //   312: ifeq -> 368
    //   315: aload_0
    //   316: getfield tvCheck : Landroid/widget/TextView;
    //   319: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   322: checkcast android/widget/RelativeLayout$LayoutParams
    //   325: bipush #21
    //   327: invokevirtual removeRule : (I)V
    //   330: aload_1
    //   331: arraylength
    //   332: istore #5
    //   334: iconst_0
    //   335: istore_3
    //   336: iload_3
    //   337: iload #5
    //   339: if_icmpge -> 368
    //   342: aload_1
    //   343: iload_3
    //   344: iaload
    //   345: istore #6
    //   347: aload_0
    //   348: getfield tvCheck : Landroid/widget/TextView;
    //   351: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   354: checkcast android/widget/RelativeLayout$LayoutParams
    //   357: iload #6
    //   359: invokevirtual addRule : (I)V
    //   362: iinc #3, 1
    //   365: goto -> 336
    //   368: aload_0
    //   369: getfield btnCheck : Landroid/view/View;
    //   372: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   375: instanceof android/widget/RelativeLayout$LayoutParams
    //   378: ifeq -> 435
    //   381: aload_0
    //   382: getfield btnCheck : Landroid/view/View;
    //   385: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   388: checkcast android/widget/RelativeLayout$LayoutParams
    //   391: bipush #21
    //   393: invokevirtual removeRule : (I)V
    //   396: aload_1
    //   397: arraylength
    //   398: istore #5
    //   400: iload #4
    //   402: istore_3
    //   403: iload_3
    //   404: iload #5
    //   406: if_icmpge -> 435
    //   409: aload_1
    //   410: iload_3
    //   411: iaload
    //   412: istore #4
    //   414: aload_0
    //   415: getfield btnCheck : Landroid/view/View;
    //   418: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   421: checkcast android/widget/RelativeLayout$LayoutParams
    //   424: iload #4
    //   426: invokevirtual addRule : (I)V
    //   429: iinc #3, 1
    //   432: goto -> 403
    //   435: aload #9
    //   437: invokevirtual getAdapterSelectClickArea : ()I
    //   440: istore_3
    //   441: iload_3
    //   442: invokestatic checkSizeValidity : (I)Z
    //   445: ifeq -> 466
    //   448: aload_0
    //   449: getfield btnCheck : Landroid/view/View;
    //   452: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   455: astore_1
    //   456: aload_1
    //   457: iload_3
    //   458: putfield width : I
    //   461: aload_1
    //   462: iload_3
    //   463: putfield height : I
    //   466: return
  }
  
  private void dispatchHandleMask(LocalMedia paramLocalMedia) {
    if (this.selectorConfig.getSelectCount() > 0 && !this.selectorConfig.getSelectedResult().contains(paramLocalMedia)) {
      boolean bool = this.selectorConfig.isWithVideoImage;
      int i = Integer.MAX_VALUE;
      if (bool) {
        if ((this.selectorConfig.selectionMode == 1) ? (this.selectorConfig.getSelectCount() == Integer.MAX_VALUE) : (this.selectorConfig.getSelectCount() == this.selectorConfig.maxSelectNum)) {
          this.ivPicture.setColorFilter(this.maskWhiteColorFilter);
          paramLocalMedia.setMaxSelectEnabledMask(true);
          return;
        } 
      } else if (PictureMimeType.isHasVideo(this.selectorConfig.getResultFirstMimeType())) {
        if (this.selectorConfig.selectionMode != 1)
          if (this.selectorConfig.maxVideoSelectNum > 0) {
            i = this.selectorConfig.maxVideoSelectNum;
          } else {
            i = this.selectorConfig.maxSelectNum;
          }  
        if (this.selectorConfig.getSelectCount() == i || PictureMimeType.isHasImage(paramLocalMedia.getMimeType())) {
          this.ivPicture.setColorFilter(this.maskWhiteColorFilter);
          paramLocalMedia.setMaxSelectEnabledMask(true);
          return;
        } 
      } else {
        if (this.selectorConfig.selectionMode != 1)
          i = this.selectorConfig.maxSelectNum; 
        if (this.selectorConfig.getSelectCount() == i || PictureMimeType.isHasVideo(paramLocalMedia.getMimeType())) {
          this.ivPicture.setColorFilter(this.maskWhiteColorFilter);
          paramLocalMedia.setMaxSelectEnabledMask(true);
          return;
        } 
      } 
    } 
    paramLocalMedia.setMaxSelectEnabledMask(false);
  }
  
  public static BaseRecyclerMediaHolder generate(ViewGroup paramViewGroup, int paramInt1, int paramInt2, SelectorConfig paramSelectorConfig) {
    View view = LayoutInflater.from(paramViewGroup.getContext()).inflate(paramInt2, paramViewGroup, false);
    return (BaseRecyclerMediaHolder)((paramInt1 != 1) ? ((paramInt1 != 3) ? ((paramInt1 != 4) ? new ImageViewHolder(view, paramSelectorConfig) : new AudioViewHolder(view, paramSelectorConfig)) : new VideoViewHolder(view, paramSelectorConfig)) : new CameraViewHolder(view));
  }
  
  private boolean isSelected(LocalMedia paramLocalMedia) {
    boolean bool = this.selectorConfig.getSelectedResult().contains(paramLocalMedia);
    if (bool) {
      LocalMedia localMedia = paramLocalMedia.getCompareLocalMedia();
      if (localMedia != null && localMedia.isEditorImage()) {
        paramLocalMedia.setCutPath(localMedia.getCutPath());
        paramLocalMedia.setCut(TextUtils.isEmpty(localMedia.getCutPath()) ^ true);
        paramLocalMedia.setEditorImage(localMedia.isEditorImage());
      } 
    } 
    return bool;
  }
  
  private void notifySelectNumberStyle(LocalMedia paramLocalMedia) {
    this.tvCheck.setText("");
    for (byte b = 0; b < this.selectorConfig.getSelectCount(); b++) {
      LocalMedia localMedia = this.selectorConfig.getSelectedResult().get(b);
      if (TextUtils.equals(localMedia.getPath(), paramLocalMedia.getPath()) || localMedia.getId() == paramLocalMedia.getId()) {
        paramLocalMedia.setNum(localMedia.getNum());
        localMedia.setPosition(paramLocalMedia.getPosition());
        this.tvCheck.setText(ValueOf.toString(Integer.valueOf(paramLocalMedia.getNum())));
      } 
    } 
  }
  
  private void selectedMedia(boolean paramBoolean) {
    if (this.tvCheck.isSelected() != paramBoolean)
      this.tvCheck.setSelected(paramBoolean); 
    if (this.selectorConfig.isDirectReturnSingle) {
      this.ivPicture.setColorFilter(this.defaultColorFilter);
    } else {
      ColorFilter colorFilter;
      ImageView imageView = this.ivPicture;
      if (paramBoolean) {
        colorFilter = this.selectColorFilter;
      } else {
        colorFilter = this.defaultColorFilter;
      } 
      imageView.setColorFilter(colorFilter);
    } 
  }
  
  public void bindData(final LocalMedia media, final int position) {
    media.position = getAbsoluteAdapterPosition();
    selectedMedia(isSelected(media));
    if (this.isSelectNumberStyle)
      notifySelectNumberStyle(media); 
    if (this.isHandleMask && this.selectorConfig.isMaxSelectEnabledMask)
      dispatchHandleMask(media); 
    String str = media.getPath();
    if (media.isEditorImage())
      str = media.getCutPath(); 
    loadCover(str);
    this.tvCheck.setOnClickListener(new View.OnClickListener() {
          final BaseRecyclerMediaHolder this$0;
          
          public void onClick(View param1View) {
            BaseRecyclerMediaHolder.this.btnCheck.performClick();
          }
        });
    this.btnCheck.setOnClickListener(new View.OnClickListener() {
          final BaseRecyclerMediaHolder this$0;
          
          final LocalMedia val$media;
          
          final int val$position;
          
          public void onClick(View param1View) {
            if (BaseRecyclerMediaHolder.this.listener == null)
              return; 
            int i = BaseRecyclerMediaHolder.this.listener.onSelected((View)BaseRecyclerMediaHolder.this.tvCheck, position, media);
            if (i == -1)
              return; 
            if (i == 0) {
              if (BaseRecyclerMediaHolder.this.selectorConfig.isSelectZoomAnim)
                if (BaseRecyclerMediaHolder.this.selectorConfig.onItemSelectAnimListener != null) {
                  BaseRecyclerMediaHolder.this.selectorConfig.onItemSelectAnimListener.onSelectItemAnim((View)BaseRecyclerMediaHolder.this.ivPicture, true);
                } else {
                  AnimUtils.selectZoom((View)BaseRecyclerMediaHolder.this.ivPicture);
                }  
            } else if (i == 1 && BaseRecyclerMediaHolder.this.selectorConfig.isSelectZoomAnim && BaseRecyclerMediaHolder.this.selectorConfig.onItemSelectAnimListener != null) {
              BaseRecyclerMediaHolder.this.selectorConfig.onItemSelectAnimListener.onSelectItemAnim((View)BaseRecyclerMediaHolder.this.ivPicture, false);
            } 
            BaseRecyclerMediaHolder baseRecyclerMediaHolder = BaseRecyclerMediaHolder.this;
            baseRecyclerMediaHolder.selectedMedia(baseRecyclerMediaHolder.isSelected(media));
          }
        });
    this.itemView.setOnLongClickListener(new View.OnLongClickListener() {
          final BaseRecyclerMediaHolder this$0;
          
          final int val$position;
          
          public boolean onLongClick(View param1View) {
            if (BaseRecyclerMediaHolder.this.listener != null)
              BaseRecyclerMediaHolder.this.listener.onItemLongClick(param1View, position); 
            return false;
          }
        });
    this.itemView.setOnClickListener(new View.OnClickListener() {
          final BaseRecyclerMediaHolder this$0;
          
          final LocalMedia val$media;
          
          final int val$position;
          
          public void onClick(View param1View) {
            if (BaseRecyclerMediaHolder.this.listener == null)
              return; 
            if ((PictureMimeType.isHasImage(media.getMimeType()) && BaseRecyclerMediaHolder.this.selectorConfig.isEnablePreviewImage) || BaseRecyclerMediaHolder.this.selectorConfig.isDirectReturnSingle || (PictureMimeType.isHasVideo(media.getMimeType()) && (BaseRecyclerMediaHolder.this.selectorConfig.isEnablePreviewVideo || BaseRecyclerMediaHolder.this.selectorConfig.selectionMode == 1)) || (PictureMimeType.isHasAudio(media.getMimeType()) && (BaseRecyclerMediaHolder.this.selectorConfig.isEnablePreviewAudio || BaseRecyclerMediaHolder.this.selectorConfig.selectionMode == 1))) {
              if (media.isMaxSelectEnabledMask())
                return; 
              BaseRecyclerMediaHolder.this.listener.onItemClick((View)BaseRecyclerMediaHolder.this.tvCheck, position, media);
              return;
            } 
            BaseRecyclerMediaHolder.this.btnCheck.performClick();
          }
        });
  }
  
  protected void loadCover(String paramString) {
    if (this.selectorConfig.imageEngine != null)
      this.selectorConfig.imageEngine.loadGridImage(this.ivPicture.getContext(), paramString, this.ivPicture); 
  }
  
  public void setOnItemClickListener(PictureImageGridAdapter.OnItemClickListener paramOnItemClickListener) {
    this.listener = paramOnItemClickListener;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\adapter\holder\BaseRecyclerMediaHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */