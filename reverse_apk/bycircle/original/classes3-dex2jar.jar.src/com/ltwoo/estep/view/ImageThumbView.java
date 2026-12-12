package com.ltwoo.estep.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.blankj.utilcode.util.AdaptScreenUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.ltwoo.estep.R;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000*\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\n\002\020\002\n\000\n\002\020!\n\002\020\016\n\000\030\0002\0020\001B\021\b\026\022\006\020\002\032\0020\003¢\006\004\b\004\020\005B\033\b\026\022\006\020\002\032\0020\003\022\b\020\006\032\004\030\0010\007¢\006\004\b\004\020\bJ\024\020\t\032\0020\n2\f\020\013\032\b\022\004\022\0020\r0\f¨\006\016"}, d2 = {"Lcom/ltwoo/estep/view/ImageThumbView;", "Landroid/widget/LinearLayout;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "setList", "", "list", "", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ImageThumbView extends LinearLayout {
  public ImageThumbView(Context paramContext) {
    super(paramContext);
  }
  
  public ImageThumbView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public final void setList(List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "list");
    removeAllViews();
    int i = paramList.size();
    byte b = 1;
    if (i != 1) {
      if (i != 2) {
        if (i == 3) {
          setOrientation(0);
          ImageView imageView = new ImageView(getContext());
          imageView.setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(0, -1, 1.0F));
          imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
          imageView.setPadding(0, 0, 0, 0);
          ((RequestBuilder)Glide.with(getContext()).load(paramList.get(0)).error(R.drawable.ic_logo)).into(imageView);
          addView((View)imageView);
          LinearLayout linearLayout = new LinearLayout(getContext());
          LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0F);
          layoutParams.setMarginStart(AdaptScreenUtils.pt2Px(1.0F));
          linearLayout.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
          linearLayout.setOrientation(1);
          addView((View)linearLayout);
          while (b < 3) {
            ImageView imageView1 = new ImageView(getContext());
            imageView1.setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-1, 0, 1.0F));
            imageView1.setScaleType(ImageView.ScaleType.CENTER_CROP);
            if (b == 2) {
              i = AdaptScreenUtils.pt2Px(1.0F);
            } else {
              i = 0;
            } 
            imageView1.setPadding(0, i, 0, 0);
            ((RequestBuilder)Glide.with(getContext()).load(paramList.get(b)).error(R.drawable.ic_logo)).into(imageView1);
            linearLayout.addView((View)imageView1);
            b++;
          } 
        } 
      } else {
        setOrientation(0);
        for (b = 0; b < 2; b++) {
          ImageView imageView = new ImageView(getContext());
          LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0F);
          if (b == 1) {
            i = AdaptScreenUtils.pt2Px(1.0F);
          } else {
            i = 0;
          } 
          layoutParams.setMarginStart(i);
          imageView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
          imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
          ((RequestBuilder)Glide.with(getContext()).load(paramList.get(b)).error(R.drawable.ic_logo)).into(imageView);
          addView((View)imageView);
        } 
      } 
    } else {
      setOrientation(0);
      ImageView imageView = new ImageView(getContext());
      imageView.setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-1, -1));
      imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
      ((RequestBuilder)Glide.with(getContext()).load(paramList.get(0)).error(R.drawable.ic_logo)).into(imageView);
      addView((View)imageView);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\ImageThumbView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */