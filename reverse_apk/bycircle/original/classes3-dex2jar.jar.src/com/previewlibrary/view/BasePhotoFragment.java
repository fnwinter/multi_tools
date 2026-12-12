package com.previewlibrary.view;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.core.view.ViewCompat;
import androidx.fragment.app.Fragment;
import com.previewlibrary.GPVideoPlayerActivity;
import com.previewlibrary.GPreviewActivity;
import com.previewlibrary.R;
import com.previewlibrary.ZoomMediaLoader;
import com.previewlibrary.enitity.IThumbViewInfo;
import com.previewlibrary.loader.MySimpleTarget;
import com.previewlibrary.loader.VideoClickListener;
import com.previewlibrary.wight.SmoothImageView;
import uk.co.senab2.photoview2.PhotoViewAttacher;

public class BasePhotoFragment extends Fragment {
  static final boolean $assertionsDisabled = false;
  
  private static final String KEY_DRAG = "isDrag";
  
  private static final String KEY_PATH = "key_item";
  
  private static final String KEY_SEN = "sensitivity";
  
  private static final String KEY_SING_FILING = "isSingleFling";
  
  private static final String KEY_TRANS_PHOTO = "is_trans_photo";
  
  public static VideoClickListener listener;
  
  private IThumbViewInfo beanViewInfo;
  
  protected View btnVideo;
  
  protected SmoothImageView imageView;
  
  private boolean isTransPhoto = false;
  
  protected View loading;
  
  protected MySimpleTarget mySimpleTarget;
  
  protected View rootView;
  
  public static int getColorWithAlpha(float paramFloat, int paramInt) {
    return (Math.min(255, Math.max(0, (int)(paramFloat * 255.0F))) << 24) + (paramInt & 0xFFFFFF);
  }
  
  public static BasePhotoFragment getInstance(Class<? extends BasePhotoFragment> paramClass, IThumbViewInfo paramIThumbViewInfo, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, float paramFloat) {
    BasePhotoFragment basePhotoFragment;
    try {
      basePhotoFragment = paramClass.newInstance();
    } catch (Exception exception) {
      basePhotoFragment = new BasePhotoFragment();
    } 
    Bundle bundle = new Bundle();
    bundle.putParcelable("key_item", (Parcelable)paramIThumbViewInfo);
    bundle.putBoolean("is_trans_photo", paramBoolean1);
    bundle.putBoolean("isSingleFling", paramBoolean2);
    bundle.putBoolean("isDrag", paramBoolean3);
    bundle.putFloat("sensitivity", paramFloat);
    basePhotoFragment.setArguments(bundle);
    return basePhotoFragment;
  }
  
  private void initData() {
    boolean bool;
    Bundle bundle = getArguments();
    if (bundle != null) {
      bool = bundle.getBoolean("isSingleFling");
      this.beanViewInfo = (IThumbViewInfo)bundle.getParcelable("key_item");
      this.imageView.setDrag(bundle.getBoolean("isDrag"), bundle.getFloat("sensitivity"));
      this.imageView.setThumbRect(this.beanViewInfo.getBounds());
      this.rootView.setTag(this.beanViewInfo.getUrl());
      this.isTransPhoto = bundle.getBoolean("is_trans_photo", false);
      if (this.beanViewInfo.getUrl().toLowerCase().contains(".gif")) {
        this.imageView.setZoomable(false);
        ZoomMediaLoader.getInstance().getLoader().displayGifImage(this, this.beanViewInfo.getUrl(), (ImageView)this.imageView, this.mySimpleTarget);
      } else {
        ZoomMediaLoader.getInstance().getLoader().displayImage(this, this.beanViewInfo.getUrl(), (ImageView)this.imageView, this.mySimpleTarget);
      } 
    } else {
      bool = true;
    } 
    if (!this.isTransPhoto) {
      this.rootView.setBackgroundColor(-16777216);
    } else {
      this.imageView.setMinimumScale(0.7F);
    } 
    if (bool) {
      this.imageView.setOnViewTapListener(new PhotoViewAttacher.OnViewTapListener() {
            final BasePhotoFragment this$0;
            
            public void onViewTap(View param1View, float param1Float1, float param1Float2) {}
          });
      this.imageView.setOnViewTapListener(new PhotoViewAttacher.OnViewTapListener() {
            final BasePhotoFragment this$0;
            
            public void onViewTap(View param1View, float param1Float1, float param1Float2) {
              if (BasePhotoFragment.this.imageView.checkMinScale())
                ((GPreviewActivity)BasePhotoFragment.this.getActivity()).transformOut(); 
            }
          });
    } else {
      this.imageView.setOnPhotoTapListener(new PhotoViewAttacher.OnPhotoTapListener() {
            final BasePhotoFragment this$0;
            
            public void onOutsidePhotoTap() {}
            
            public void onPhotoTap(View param1View, float param1Float1, float param1Float2) {
              if (BasePhotoFragment.this.imageView.checkMinScale())
                ((GPreviewActivity)BasePhotoFragment.this.getActivity()).transformOut(); 
            }
          });
    } 
    this.imageView.setAlphaChangeListener(new SmoothImageView.OnAlphaChangeListener() {
          final BasePhotoFragment this$0;
          
          public void onAlphaChange(int param1Int) {
            if (param1Int == 255) {
              String str = BasePhotoFragment.this.beanViewInfo.getVideoUrl();
              if (str != null && !str.isEmpty()) {
                BasePhotoFragment.this.btnVideo.setVisibility(0);
              } else {
                BasePhotoFragment.this.btnVideo.setVisibility(8);
              } 
            } else {
              BasePhotoFragment.this.btnVideo.setVisibility(8);
            } 
            BasePhotoFragment.this.rootView.setBackgroundColor(BasePhotoFragment.getColorWithAlpha(param1Int / 255.0F, -16777216));
          }
        });
    this.imageView.setTransformOutListener(new SmoothImageView.OnTransformOutListener() {
          final BasePhotoFragment this$0;
          
          public void onTransformOut() {
            ((GPreviewActivity)BasePhotoFragment.this.getActivity()).transformOut();
          }
        });
  }
  
  private void initView(View paramView) {
    this.loading = paramView.findViewById(R.id.loading);
    this.imageView = (SmoothImageView)paramView.findViewById(R.id.photoView);
    this.btnVideo = paramView.findViewById(R.id.btnVideo);
    paramView = paramView.findViewById(R.id.rootView);
    this.rootView = paramView;
    paramView.setDrawingCacheEnabled(false);
    this.imageView.setDrawingCacheEnabled(false);
    this.btnVideo.setOnClickListener(new View.OnClickListener() {
          final BasePhotoFragment this$0;
          
          public void onClick(View param1View) {
            String str = BasePhotoFragment.this.beanViewInfo.getVideoUrl();
            if (str != null && !str.isEmpty())
              if (BasePhotoFragment.listener != null) {
                BasePhotoFragment.listener.onPlayerVideo(str);
              } else {
                GPVideoPlayerActivity.startActivity(BasePhotoFragment.this.getContext(), str);
              }  
          }
        });
    this.mySimpleTarget = new MySimpleTarget() {
        final BasePhotoFragment this$0;
        
        public void onLoadFailed(Drawable param1Drawable) {
          BasePhotoFragment.this.loading.setVisibility(8);
          BasePhotoFragment.this.btnVideo.setVisibility(8);
          if (param1Drawable != null)
            BasePhotoFragment.this.imageView.setImageDrawable(param1Drawable); 
        }
        
        public void onResourceReady() {
          BasePhotoFragment.this.loading.setVisibility(8);
          String str = BasePhotoFragment.this.beanViewInfo.getVideoUrl();
          if (str != null && !str.isEmpty()) {
            BasePhotoFragment.this.btnVideo.setVisibility(0);
            ViewCompat.animate(BasePhotoFragment.this.btnVideo).alpha(1.0F).setDuration(1000L).start();
          } else {
            BasePhotoFragment.this.btnVideo.setVisibility(8);
          } 
        }
      };
  }
  
  public void changeBg(int paramInt) {
    ViewCompat.animate(this.btnVideo).alpha(0.0F).setDuration(SmoothImageView.getDuration()).start();
    this.rootView.setBackgroundColor(paramInt);
  }
  
  public IThumbViewInfo getBeanViewInfo() {
    return this.beanViewInfo;
  }
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    return paramLayoutInflater.inflate(R.layout.fragment_image_photo_layout, paramViewGroup, false);
  }
  
  public void onDestroy() {
    super.onDestroy();
    ZoomMediaLoader.getInstance().getLoader().clearMemory((Context)getActivity());
    if (getActivity() != null && getActivity().isFinishing())
      listener = null; 
  }
  
  public void onDestroyView() {
    super.onDestroyView();
    release();
  }
  
  public void onStop() {
    ZoomMediaLoader.getInstance().getLoader().onStop(this);
    super.onStop();
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    super.onViewCreated(paramView, paramBundle);
    initView(paramView);
    initData();
  }
  
  public void release() {
    this.isTransPhoto = false;
  }
  
  public void setUserVisibleHint(boolean paramBoolean) {
    super.setUserVisibleHint(paramBoolean);
  }
  
  public void transformIn() {
    this.imageView.transformIn(new SmoothImageView.onTransformListener() {
          final BasePhotoFragment this$0;
          
          public void onTransformCompleted(SmoothImageView.Status param1Status) {
            BasePhotoFragment.this.rootView.setBackgroundColor(-16777216);
          }
        });
  }
  
  public void transformOut(SmoothImageView.onTransformListener paramonTransformListener) {
    this.imageView.transformOut(paramonTransformListener);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\view\BasePhotoFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */