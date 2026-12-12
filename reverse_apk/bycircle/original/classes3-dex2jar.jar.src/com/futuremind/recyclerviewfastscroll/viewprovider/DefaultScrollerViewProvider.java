package com.futuremind.recyclerviewfastscroll.viewprovider;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.futuremind.recyclerviewfastscroll.Utils;
import com.hbb20.R;

public class DefaultScrollerViewProvider extends ScrollerViewProvider {
  protected View bubble;
  
  protected View handle;
  
  public int getBubbleOffset() {
    float f;
    int i;
    if (getScroller().isVertical()) {
      f = this.handle.getHeight() / 2.0F;
      i = this.bubble.getHeight();
    } else {
      f = this.handle.getWidth() / 2.0F;
      i = this.bubble.getWidth();
    } 
    return (int)(f - i);
  }
  
  protected ViewBehavior provideBubbleBehavior() {
    return new DefaultBubbleBehavior((new VisibilityAnimationManager.Builder(this.bubble)).withPivotX(1.0F).withPivotY(1.0F).build());
  }
  
  public TextView provideBubbleTextView() {
    return (TextView)this.bubble;
  }
  
  public View provideBubbleView(ViewGroup paramViewGroup) {
    View view = LayoutInflater.from(getContext()).inflate(R.layout.fastscroll__default_bubble, paramViewGroup, false);
    this.bubble = view;
    return view;
  }
  
  protected ViewBehavior provideHandleBehavior() {
    return null;
  }
  
  public View provideHandleView(ViewGroup paramViewGroup) {
    int i;
    this.handle = new View(getContext());
    boolean bool = getScroller().isVertical();
    int j = 0;
    if (bool) {
      i = 0;
    } else {
      i = getContext().getResources().getDimensionPixelSize(R.dimen.fastscroll__handle_inset);
    } 
    if (getScroller().isVertical())
      j = getContext().getResources().getDimensionPixelSize(R.dimen.fastscroll__handle_inset); 
    InsetDrawable insetDrawable = new InsetDrawable(ContextCompat.getDrawable(getContext(), R.drawable.fastscroll__default_handle), j, i, j, i);
    Utils.setBackground(this.handle, (Drawable)insetDrawable);
    Resources resources = getContext().getResources();
    if (getScroller().isVertical()) {
      i = R.dimen.fastscroll__handle_clickable_width;
    } else {
      i = R.dimen.fastscroll__handle_height;
    } 
    j = resources.getDimensionPixelSize(i);
    resources = getContext().getResources();
    if (getScroller().isVertical()) {
      i = R.dimen.fastscroll__handle_height;
    } else {
      i = R.dimen.fastscroll__handle_clickable_width;
    } 
    ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(j, resources.getDimensionPixelSize(i));
    this.handle.setLayoutParams(layoutParams);
    return this.handle;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\futuremind\recyclerviewfastscroll\viewprovider\DefaultScrollerViewProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */