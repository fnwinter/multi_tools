package com.previewlibrary;

import android.content.Context;
import android.os.Bundle;
import android.view.ViewTreeObserver;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentStatePagerAdapter;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.previewlibrary.enitity.IThumbViewInfo;
import com.previewlibrary.view.BasePhotoFragment;
import com.previewlibrary.wight.BezierBannerView;
import com.previewlibrary.wight.PhotoViewPager;
import com.previewlibrary.wight.SmoothImageView;
import java.util.ArrayList;
import java.util.List;

public class GPreviewActivity extends FragmentActivity {
  private static final String TAG = "com.previewlibrary.GPreviewActivity";
  
  private BezierBannerView bezierBannerView;
  
  protected int currentIndex;
  
  private List<BasePhotoFragment> fragments = new ArrayList<>();
  
  private List<IThumbViewInfo> imgUrls;
  
  private boolean isShow = true;
  
  protected boolean isTransformOut = false;
  
  private TextView ltAddDot;
  
  private GPreviewBuilder.IndicatorType type;
  
  private PhotoViewPager viewPager;
  
  private void exit() {
    finish();
    overridePendingTransition(0, 0);
  }
  
  private void initData() {
    this.imgUrls = getIntent().getParcelableArrayListExtra("imagePaths");
    this.currentIndex = getIntent().getIntExtra("position", -1);
    this.type = (GPreviewBuilder.IndicatorType)getIntent().getSerializableExtra("type");
    this.isShow = getIntent().getBooleanExtra("isShow", true);
    int i = getIntent().getIntExtra("duration", 300);
    boolean bool2 = getIntent().getBooleanExtra("isFullscreen", false);
    boolean bool1 = getIntent().getBooleanExtra("isScale", false);
    SmoothImageView.setFullscreen(bool2);
    SmoothImageView.setIsScale(bool1);
    if (bool2)
      setTheme(16973841); 
    try {
      SmoothImageView.setDuration(i);
      Class<? extends BasePhotoFragment> clazz = (Class)getIntent().getSerializableExtra("className");
      iniFragment(this.imgUrls, this.currentIndex, clazz);
    } catch (Exception exception) {
      iniFragment(this.imgUrls, this.currentIndex, BasePhotoFragment.class);
    } 
  }
  
  private void initView() {
    this.viewPager = (PhotoViewPager)findViewById(R.id.viewPager);
    PhotoPagerAdapter photoPagerAdapter = new PhotoPagerAdapter(getSupportFragmentManager());
    this.viewPager.setAdapter((PagerAdapter)photoPagerAdapter);
    this.viewPager.setCurrentItem(this.currentIndex);
    this.viewPager.setOffscreenPageLimit(3);
    this.bezierBannerView = (BezierBannerView)findViewById(R.id.bezierBannerView);
    this.ltAddDot = (TextView)findViewById(R.id.ltAddDot);
    if (this.type == GPreviewBuilder.IndicatorType.Dot) {
      this.bezierBannerView.setVisibility(0);
      this.bezierBannerView.attachToViewpager((ViewPager)this.viewPager);
    } else {
      this.ltAddDot.setVisibility(0);
      this.ltAddDot.setText(getString(R.string.string_count, new Object[] { Integer.valueOf(this.currentIndex + 1), Integer.valueOf(this.imgUrls.size()) }));
      this.viewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            final GPreviewActivity this$0;
            
            public void onPageScrollStateChanged(int param1Int) {}
            
            public void onPageScrolled(int param1Int1, float param1Float, int param1Int2) {}
            
            public void onPageSelected(int param1Int) {
              if (GPreviewActivity.this.ltAddDot != null)
                GPreviewActivity.this.ltAddDot.setText(GPreviewActivity.this.getString(R.string.string_count, new Object[] { Integer.valueOf(param1Int + 1), Integer.valueOf(GPreviewActivity.access$100(this.this$0).size()) })); 
              GPreviewActivity.this.currentIndex = param1Int;
              GPreviewActivity.this.viewPager.setCurrentItem(GPreviewActivity.this.currentIndex, true);
            }
          });
    } 
    if (this.fragments.size() == 1 && !this.isShow) {
      this.bezierBannerView.setVisibility(8);
      this.ltAddDot.setVisibility(8);
    } 
    this.viewPager.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() {
          final GPreviewActivity this$0;
          
          public void onGlobalLayout() {
            GPreviewActivity.this.viewPager.getViewTreeObserver().removeGlobalOnLayoutListener(this);
            ((BasePhotoFragment)GPreviewActivity.this.fragments.get(GPreviewActivity.this.currentIndex)).transformIn();
          }
        });
  }
  
  public void finish() {
    BasePhotoFragment.listener = null;
    super.finish();
  }
  
  public List<BasePhotoFragment> getFragments() {
    return this.fragments;
  }
  
  public PhotoViewPager getViewPager() {
    return this.viewPager;
  }
  
  protected void iniFragment(List<IThumbViewInfo> paramList, int paramInt, Class<? extends BasePhotoFragment> paramClass) {
    if (paramList != null) {
      int i = paramList.size();
      for (byte b = 0; b < i; b++) {
        boolean bool;
        List<BasePhotoFragment> list = this.fragments;
        IThumbViewInfo iThumbViewInfo = paramList.get(b);
        if (paramInt == b) {
          bool = true;
        } else {
          bool = false;
        } 
        list.add(BasePhotoFragment.getInstance(paramClass, iThumbViewInfo, bool, getIntent().getBooleanExtra("isSingleFling", false), getIntent().getBooleanExtra("isDrag", false), getIntent().getFloatExtra("sensitivity", 0.5F)));
      } 
    } else {
      finish();
    } 
  }
  
  public void onBackPressed() {
    this.isTransformOut = false;
    transformOut();
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    initData();
    if (setContentLayout() == 0) {
      setContentView(R.layout.activity_image_preview_photo);
    } else {
      setContentView(setContentLayout());
    } 
    initView();
  }
  
  protected void onDestroy() {
    ZoomMediaLoader.getInstance().getLoader().clearMemory((Context)this);
    PhotoViewPager photoViewPager = this.viewPager;
    if (photoViewPager != null) {
      photoViewPager.setAdapter(null);
      this.viewPager.clearOnPageChangeListeners();
      this.viewPager.removeAllViews();
      this.viewPager = null;
    } 
    List<BasePhotoFragment> list1 = this.fragments;
    if (list1 != null) {
      list1.clear();
      this.fragments = null;
    } 
    List<IThumbViewInfo> list = this.imgUrls;
    if (list != null) {
      list.clear();
      this.imgUrls = null;
    } 
    super.onDestroy();
  }
  
  public int setContentLayout() {
    return 0;
  }
  
  public void transformOut() {
    if (this.isTransformOut)
      return; 
    getViewPager().setEnabled(false);
    this.isTransformOut = true;
    int i = this.viewPager.getCurrentItem();
    if (i < this.imgUrls.size()) {
      BasePhotoFragment basePhotoFragment = this.fragments.get(i);
      TextView textView = this.ltAddDot;
      if (textView != null) {
        textView.setVisibility(8);
      } else {
        this.bezierBannerView.setVisibility(8);
      } 
      basePhotoFragment.changeBg(0);
      basePhotoFragment.transformOut(new SmoothImageView.onTransformListener() {
            final GPreviewActivity this$0;
            
            public void onTransformCompleted(SmoothImageView.Status param1Status) {
              GPreviewActivity.this.getViewPager().setEnabled(true);
              GPreviewActivity.this.exit();
            }
          });
    } else {
      exit();
    } 
  }
  
  private class PhotoPagerAdapter extends FragmentStatePagerAdapter {
    final GPreviewActivity this$0;
    
    PhotoPagerAdapter(FragmentManager param1FragmentManager) {
      super(param1FragmentManager);
    }
    
    public int getCount() {
      int i;
      if (GPreviewActivity.this.fragments == null) {
        i = 0;
      } else {
        i = GPreviewActivity.this.fragments.size();
      } 
      return i;
    }
    
    public Fragment getItem(int param1Int) {
      return GPreviewActivity.this.fragments.get(param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\GPreviewActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */