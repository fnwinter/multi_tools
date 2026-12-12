package com.ltwoo.estep.view;

import android.content.Context;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatImageView;
import kotlin.Metadata;

@Metadata(d1 = {"\000*\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\002\n\002\020\002\n\002\b\003\030\0002\0020\001B\023\b\026\022\b\020\002\032\004\030\0010\003¢\006\004\b\004\020\005B\035\b\026\022\b\020\002\032\004\030\0010\003\022\b\020\006\032\004\030\0010\007¢\006\004\b\004\020\bB%\b\026\022\b\020\002\032\004\030\0010\003\022\b\020\006\032\004\030\0010\007\022\006\020\t\032\0020\n¢\006\004\b\004\020\013J\030\020\f\032\0020\r2\006\020\016\032\0020\n2\006\020\017\032\0020\nH\024¨\006\020"}, d2 = {"Lcom/ltwoo/estep/view/SquareImageView;", "Landroidx/appcompat/widget/AppCompatImageView;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "defStyleAttr", "", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "onMeasure", "", "widthMeasureSpec", "heightMeasureSpec", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class SquareImageView extends AppCompatImageView {
  public SquareImageView(Context paramContext) {
    super(paramContext);
  }
  
  public SquareImageView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public SquareImageView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\SquareImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */