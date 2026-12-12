package com.chad.library.adapter4.viewholder;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import androidx.recyclerview.widget.RecyclerView;
import kotlin.Metadata;

@Metadata(d1 = {"\000H\n\002\030\002\n\002\030\002\n\000\n\002\020\b\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\006\n\002\020\013\n\002\b\n\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\005\n\002\020\r\n\002\b\b\b\026\030\0002\0020\001B\031\b\026\022\b\b\001\020\002\032\0020\003\022\006\020\004\032\0020\005¢\006\002\020\006B\r\022\006\020\007\032\0020\b¢\006\002\020\tJ\037\020\f\032\002H\r\"\b\b\000\020\r*\0020\b2\b\b\001\020\016\032\0020\003¢\006\002\020\017J!\020\020\032\004\030\001H\r\"\b\b\000\020\r*\0020\b2\b\b\001\020\016\032\0020\003¢\006\002\020\017J\020\020\021\032\0020\0222\b\b\001\020\016\032\0020\003J\020\020\023\032\0020\0222\b\b\001\020\016\032\0020\003J\032\020\024\032\0020\0002\b\b\001\020\016\032\0020\0032\b\b\001\020\025\032\0020\003J\032\020\026\032\0020\0002\b\b\001\020\016\032\0020\0032\b\b\001\020\027\032\0020\003J\030\020\030\032\0020\0002\b\b\001\020\016\032\0020\0032\006\020\021\032\0020\022J\030\020\031\032\0020\0002\b\b\001\020\016\032\0020\0032\006\020\032\032\0020\022J\032\020\033\032\0020\0002\b\b\001\020\016\032\0020\0032\b\020\034\032\004\030\0010\035J\032\020\036\032\0020\0002\b\b\001\020\016\032\0020\0032\b\020\037\032\004\030\0010 J\032\020!\032\0020\0002\b\b\001\020\016\032\0020\0032\b\b\001\020\"\032\0020\003J\030\020#\032\0020\0002\b\b\001\020\016\032\0020\0032\006\020\023\032\0020\022J\032\020$\032\0020\0002\b\b\001\020\016\032\0020\0032\b\020%\032\004\030\0010&J\032\020$\032\0020\0002\b\b\001\020\016\032\0020\0032\b\b\001\020'\032\0020\003J\032\020(\032\0020\0002\b\b\001\020\016\032\0020\0032\b\b\001\020\025\032\0020\003J\032\020)\032\0020\0002\b\b\001\020\016\032\0020\0032\b\b\001\020*\032\0020\003J\030\020+\032\0020\0002\b\b\001\020\016\032\0020\0032\006\020,\032\0020\022J\033\020-\032\004\030\001H\r\"\b\b\000\020\r*\0020\b*\0020\003¢\006\002\020\017R\024\020\n\032\b\022\004\022\0020\b0\013X\004¢\006\002\n\000¨\006."}, d2 = {"Lcom/chad/library/adapter4/viewholder/QuickViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "resId", "", "parent", "Landroid/view/ViewGroup;", "(ILandroid/view/ViewGroup;)V", "view", "Landroid/view/View;", "(Landroid/view/View;)V", "views", "Landroid/util/SparseArray;", "getView", "T", "viewId", "(I)Landroid/view/View;", "getViewOrNull", "isEnabled", "", "isSelected", "setBackgroundColor", "color", "setBackgroundResource", "backgroundRes", "setEnabled", "setGone", "isGone", "setImageBitmap", "bitmap", "Landroid/graphics/Bitmap;", "setImageDrawable", "drawable", "Landroid/graphics/drawable/Drawable;", "setImageResource", "imageResId", "setSelected", "setText", "value", "", "strId", "setTextColor", "setTextColorRes", "colorRes", "setVisible", "isVisible", "findView", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class QuickViewHolder extends RecyclerView.ViewHolder {
  private final SparseArray<View> views = new SparseArray();
  
  public QuickViewHolder(int paramInt, ViewGroup paramViewGroup) {
    this(view);
  }
  
  public QuickViewHolder(View paramView) {
    super(paramView);
  }
  
  public final <T extends View> T findView(int paramInt) {
    return (T)this.itemView.findViewById(paramInt);
  }
  
  public final <T extends View> T getView(int paramInt) {
    T t = (T)getViewOrNull(paramInt);
    if (t != null)
      return t; 
    throw new IllegalStateException(("No view found with id " + paramInt).toString());
  }
  
  public final <T extends View> T getViewOrNull(int paramInt) {
    View view2 = (View)this.views.get(paramInt);
    View view1 = null;
    if (view2 == null) {
      view2 = this.itemView.findViewById(paramInt);
      if (view2 != null) {
        this.views.put(paramInt, view2);
        view1 = view2;
      } 
      return (T)view1;
    } 
    if (view2 instanceof View) {
      view1 = view2;
    } else {
      view1 = null;
    } 
    return (T)view1;
  }
  
  public final boolean isEnabled(int paramInt) {
    return getView(paramInt).isEnabled();
  }
  
  public final boolean isSelected(int paramInt) {
    return getView(paramInt).isSelected();
  }
  
  public final QuickViewHolder setBackgroundColor(int paramInt1, int paramInt2) {
    QuickViewHolder quickViewHolder = this;
    getView(paramInt1).setBackgroundColor(paramInt2);
    return this;
  }
  
  public final QuickViewHolder setBackgroundResource(int paramInt1, int paramInt2) {
    QuickViewHolder quickViewHolder = this;
    getView(paramInt1).setBackgroundResource(paramInt2);
    return this;
  }
  
  public final QuickViewHolder setEnabled(int paramInt, boolean paramBoolean) {
    QuickViewHolder quickViewHolder = this;
    getView(paramInt).isSelected();
    getView(paramInt).setEnabled(paramBoolean);
    return this;
  }
  
  public final QuickViewHolder setGone(int paramInt, boolean paramBoolean) {
    QuickViewHolder quickViewHolder = this;
    quickViewHolder = getView(paramInt);
    if (paramBoolean) {
      paramInt = 8;
    } else {
      paramInt = 0;
    } 
    quickViewHolder.setVisibility(paramInt);
    return this;
  }
  
  public final QuickViewHolder setImageBitmap(int paramInt, Bitmap paramBitmap) {
    QuickViewHolder quickViewHolder = this;
    ((ImageView)getView(paramInt)).setImageBitmap(paramBitmap);
    return this;
  }
  
  public final QuickViewHolder setImageDrawable(int paramInt, Drawable paramDrawable) {
    QuickViewHolder quickViewHolder = this;
    ((ImageView)getView(paramInt)).setImageDrawable(paramDrawable);
    return this;
  }
  
  public final QuickViewHolder setImageResource(int paramInt1, int paramInt2) {
    QuickViewHolder quickViewHolder = this;
    ((ImageView)getView(paramInt1)).setImageResource(paramInt2);
    return this;
  }
  
  public final QuickViewHolder setSelected(int paramInt, boolean paramBoolean) {
    QuickViewHolder quickViewHolder = this;
    getView(paramInt).setSelected(paramBoolean);
    return this;
  }
  
  public final QuickViewHolder setText(int paramInt1, int paramInt2) {
    QuickViewHolder quickViewHolder = this;
    ((TextView)getView(paramInt1)).setText(paramInt2);
    return this;
  }
  
  public final QuickViewHolder setText(int paramInt, CharSequence paramCharSequence) {
    QuickViewHolder quickViewHolder = this;
    ((TextView)getView(paramInt)).setText(paramCharSequence);
    return this;
  }
  
  public final QuickViewHolder setTextColor(int paramInt1, int paramInt2) {
    QuickViewHolder quickViewHolder = this;
    ((TextView)getView(paramInt1)).setTextColor(paramInt2);
    return this;
  }
  
  public final QuickViewHolder setTextColorRes(int paramInt1, int paramInt2) {
    QuickViewHolder quickViewHolder = this;
    ((TextView)getView(paramInt1)).setTextColor(ContextCompat.getColor(this.itemView.getContext(), paramInt2));
    return this;
  }
  
  public final QuickViewHolder setVisible(int paramInt, boolean paramBoolean) {
    QuickViewHolder quickViewHolder = this;
    quickViewHolder = getView(paramInt);
    if (paramBoolean) {
      paramInt = 0;
    } else {
      paramInt = 4;
    } 
    quickViewHolder.setVisibility(paramInt);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\viewholder\QuickViewHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */