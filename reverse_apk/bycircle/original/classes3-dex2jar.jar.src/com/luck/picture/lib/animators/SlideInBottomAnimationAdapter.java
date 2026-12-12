package com.luck.picture.lib.animators;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

public class SlideInBottomAnimationAdapter extends BaseAnimationAdapter {
  public SlideInBottomAnimationAdapter(RecyclerView.Adapter<RecyclerView.ViewHolder> paramAdapter) {
    super(paramAdapter);
  }
  
  protected Animator[] getAnimators(View paramView) {
    return new Animator[] { (Animator)ObjectAnimator.ofFloat(paramView, "translationY", new float[] { paramView.getMeasuredHeight(), 0.0F }) };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\animators\SlideInBottomAnimationAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */