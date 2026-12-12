package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.ImageThumbView;

public final class ItemUserPostsBinding implements ViewBinding {
  public final ImageView imageView8;
  
  public final TextView itemPostContent;
  
  public final ImageThumbView itemPostImage;
  
  public final TextView itemPostLocation;
  
  public final TextView itemPostStatus;
  
  public final TextView itemPostTime;
  
  public final TextView itemPostType;
  
  private final LinearLayout rootView;
  
  private ItemUserPostsBinding(LinearLayout paramLinearLayout, ImageView paramImageView, TextView paramTextView1, ImageThumbView paramImageThumbView, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5) {
    this.rootView = paramLinearLayout;
    this.imageView8 = paramImageView;
    this.itemPostContent = paramTextView1;
    this.itemPostImage = paramImageThumbView;
    this.itemPostLocation = paramTextView2;
    this.itemPostStatus = paramTextView3;
    this.itemPostTime = paramTextView4;
    this.itemPostType = paramTextView5;
  }
  
  public static ItemUserPostsBinding bind(View paramView) {
    int i = R.id.imageView8;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.item_post_content;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null) {
        i = R.id.item_post_image;
        ImageThumbView imageThumbView = (ImageThumbView)ViewBindings.findChildViewById(paramView, i);
        if (imageThumbView != null) {
          i = R.id.item_post_location;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.item_post_status;
            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView2 != null) {
              i = R.id.item_post_time;
              TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView3 != null) {
                i = R.id.item_post_type;
                TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView4 != null)
                  return new ItemUserPostsBinding((LinearLayout)paramView, imageView, textView, imageThumbView, textView1, textView2, textView3, textView4); 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemUserPostsBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemUserPostsBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_user_posts, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemUserPostsBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */