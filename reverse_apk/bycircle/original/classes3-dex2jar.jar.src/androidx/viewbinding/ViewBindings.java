package androidx.viewbinding;

import android.view.View;
import android.view.ViewGroup;

public class ViewBindings {
  public static <T extends View> T findChildViewById(View paramView, int paramInt) {
    if (!(paramView instanceof ViewGroup))
      return null; 
    ViewGroup viewGroup = (ViewGroup)paramView;
    int i = viewGroup.getChildCount();
    for (byte b = 0; b < i; b++) {
      paramView = viewGroup.getChildAt(b).findViewById(paramInt);
      if (paramView != null)
        return (T)paramView; 
    } 
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\androidx\viewbinding\ViewBindings.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */