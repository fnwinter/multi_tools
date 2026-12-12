package com.luck.picture.lib.animators;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

public class AlphaInAnimationAdapter extends BaseAnimationAdapter {
  private static final float DEFAULT_ALPHA_FROM = 0.0F;
  
  private final float mFrom;
  
  public AlphaInAnimationAdapter(RecyclerView.Adapter paramAdapter) {
    this(paramAdapter, 0.0F);
  }
  
  public AlphaInAnimationAdapter(RecyclerView.Adapter<RecyclerView.ViewHolder> paramAdapter, float paramFloat) {
    super(paramAdapter);
    this.mFrom = paramFloat;
  }
  
  protected Animator[] getAnimators(View paramView) {
    return new Animator[] { (Animator)ObjectAnimator.ofFloat(paramView, "alpha", new float[] { this.mFrom, 1.0F }) };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\animators\AlphaInAnimationAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */