package com.lxj.xpopup.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.lxj.xpopup.R;
import com.lxj.xpopup.util.XPopupUtils;

public class VerticalRecyclerView extends RecyclerView {
  public VerticalRecyclerView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public VerticalRecyclerView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public VerticalRecyclerView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(getContext()));
  }
  
  public void setupDivider(Boolean paramBoolean) {
    int i;
    SmartDivider smartDivider = new SmartDivider(getContext(), 1);
    GradientDrawable gradientDrawable = new GradientDrawable();
    gradientDrawable.setShape(0);
    Resources resources = getResources();
    if (paramBoolean.booleanValue()) {
      i = R.color._xpopup_list_dark_divider;
    } else {
      i = R.color._xpopup_list_divider;
    } 
    gradientDrawable.setColor(resources.getColor(i));
    gradientDrawable.setSize(10, XPopupUtils.dp2px(getContext(), 0.5F));
    smartDivider.setDrawable((Drawable)gradientDrawable);
    addItemDecoration(smartDivider);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\VerticalRecyclerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */