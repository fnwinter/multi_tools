package com.yalantis.ucrop;

import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.os.Parcelable;
import android.text.TextUtils;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.Window;
import android.view.animation.AnimationUtils;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.BlendModeColorFilterCompat;
import androidx.core.graphics.BlendModeCompat;
import androidx.fragment.app.FragmentTransaction;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.yalantis.ucrop.decoration.GridSpacingItemDecoration;
import com.yalantis.ucrop.model.AspectRatio;
import com.yalantis.ucrop.statusbar.ImmersiveManager;
import com.yalantis.ucrop.util.DensityUtil;
import com.yalantis.ucrop.util.FileUtils;
import java.io.File;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

public class UCropMultipleActivity extends AppCompatActivity implements UCropFragmentCallback {
  private ArrayList<AspectRatio> aspectRatioList;
  
  private int currentFragmentPosition;
  
  private final HashSet<String> filterSet = new HashSet<>();
  
  private final List<UCropFragment> fragments = new ArrayList<>();
  
  private UCropGalleryAdapter galleryAdapter;
  
  private boolean isForbidCropGifWebp;
  
  private boolean isSkipCropForbid;
  
  private boolean mShowLoader;
  
  private int mStatusBarColor;
  
  private int mToolbarCancelDrawable;
  
  private int mToolbarColor;
  
  private int mToolbarCropDrawable;
  
  private String mToolbarTitle;
  
  private int mToolbarTitleSize;
  
  private int mToolbarWidgetColor;
  
  private String outputCropFileName;
  
  private UCropFragment uCropCurrentFragment;
  
  private ArrayList<String> uCropNotSupportList;
  
  private ArrayList<String> uCropSupportList;
  
  private final LinkedHashMap<String, JSONObject> uCropTotalQueue = new LinkedHashMap<>();
  
  static {
    AppCompatDelegate.setCompatVectorFromResourcesEnabled(true);
  }
  
  private int getCropSupportPosition() {
    Bundle bundle = getIntent().getExtras();
    byte b = 0;
    if (bundle == null)
      return 0; 
    ArrayList<? extends String> arrayList = bundle.getStringArrayList("com.yalantis.ucrop.SkipCropMimeType");
    int i = b;
    if (arrayList != null) {
      i = b;
      if (arrayList.size() > 0) {
        int j;
        this.filterSet.addAll(arrayList);
        i = -1;
        byte b1 = 0;
        while (true) {
          j = i;
          if (b1 < this.uCropSupportList.size()) {
            String str = getPathToMimeType(this.uCropSupportList.get(b1));
            j = i + 1;
            if (!this.filterSet.contains(str))
              break; 
            b1++;
            i = j;
            continue;
          } 
          break;
        } 
        i = b;
        if (j != -1)
          if (j > this.fragments.size()) {
            i = b;
          } else {
            i = j;
          }  
      } 
    } 
    return i;
  }
  
  private String getPathToMimeType(String paramString) {
    if (FileUtils.isContent(paramString)) {
      paramString = FileUtils.getMimeTypeFromMediaContentUri((Context)this, Uri.parse(paramString));
    } else {
      paramString = FileUtils.getMimeTypeFromMediaContentUri((Context)this, Uri.fromFile(new File(paramString)));
    } 
    return paramString;
  }
  
  private String getSandboxPathDir() {
    File file;
    String str = getIntent().getStringExtra("com.yalantis.ucrop.CropOutputDir");
    if (str == null || "".equals(str)) {
      file = new File(getExternalFilesDir(Environment.DIRECTORY_PICTURES).getAbsolutePath(), "Sandbox");
    } else {
      file = new File((String)file);
    } 
    if (!file.exists())
      file.mkdirs(); 
    return file.getAbsolutePath() + File.separator;
  }
  
  private void handleCropError(Intent paramIntent) {
    Throwable throwable = UCrop.getError(paramIntent);
    if (throwable != null) {
      Toast.makeText((Context)this, throwable.getMessage(), 1).show();
    } else {
      Toast.makeText((Context)this, "Unexpected error", 0).show();
    } 
  }
  
  private void immersive() {
    Intent intent = getIntent();
    boolean bool = intent.getBooleanExtra("com.yalantis.ucrop.isDarkStatusBarBlack", false);
    int i = intent.getIntExtra("com.yalantis.ucrop.StatusBarColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_statusbar));
    this.mStatusBarColor = i;
    ImmersiveManager.immersiveAboveAPI23(this, i, i, bool);
  }
  
  private void initCropFragments(Intent paramIntent) {
    byte b = 0;
    this.isSkipCropForbid = paramIntent.getBooleanExtra("com.yalantis.ucrop.ForbidSkipCrop", false);
    ArrayList<String> arrayList = paramIntent.getStringArrayListExtra("com.yalantis.ucrop.CropTotalDataSource");
    if (arrayList != null && arrayList.size() != 0) {
      this.uCropSupportList = new ArrayList<>();
      this.uCropNotSupportList = new ArrayList<>();
      while (b < arrayList.size()) {
        String str1;
        String str2 = arrayList.get(b);
        this.uCropTotalQueue.put(str2, new JSONObject());
        if (FileUtils.isContent(str2)) {
          str1 = FileUtils.getPath((Context)this, Uri.parse(str2));
        } else {
          str1 = str2;
        } 
        String str3 = getPathToMimeType(str2);
        if (FileUtils.isUrlHasVideo(str1) || FileUtils.isHasVideo(str3) || FileUtils.isHasAudio(str3)) {
          this.uCropNotSupportList.add(str2);
        } else {
          this.uCropSupportList.add(str2);
          Bundle bundle = paramIntent.getExtras();
          if (bundle != null) {
            Uri uri1;
            if (FileUtils.isContent(str2) || FileUtils.isHasHttp(str2)) {
              uri1 = Uri.parse(str2);
            } else {
              uri1 = Uri.fromFile(new File(str2));
            } 
            str2 = FileUtils.getPostfixDefaultJPEG((Context)this, this.isForbidCropGifWebp, uri1);
            if (TextUtils.isEmpty(this.outputCropFileName)) {
              str2 = FileUtils.getCreateFileName("CROP_" + (b + 1)) + str2;
            } else {
              str2 = (b + 1) + FileUtils.getCreateFileName() + "_" + this.outputCropFileName;
            } 
            Uri uri2 = Uri.fromFile(new File(getSandboxPathDir(), str2));
            bundle.putParcelable("com.yalantis.ucrop.InputUri", (Parcelable)uri1);
            bundle.putParcelable("com.yalantis.ucrop.OutputUri", (Parcelable)uri2);
            ArrayList<AspectRatio> arrayList1 = this.aspectRatioList;
            if (arrayList1 != null && arrayList1.size() > b) {
              AspectRatio aspectRatio = this.aspectRatioList.get(b);
            } else {
              arrayList1 = null;
            } 
            if (arrayList1 != null) {
              bundle.putFloat("com.yalantis.ucrop.AspectRatioX", arrayList1.getAspectRatioX());
              bundle.putFloat("com.yalantis.ucrop.AspectRatioY", arrayList1.getAspectRatioY());
            } 
            UCropFragment uCropFragment = UCropFragment.newInstance(bundle);
            this.fragments.add(uCropFragment);
          } 
        } 
        b++;
      } 
      if (this.uCropSupportList.size() != 0) {
        setGalleryAdapter();
        switchCropFragment(this.fragments.get(getCropSupportPosition()), getCropSupportPosition());
        this.galleryAdapter.setCurrentSelectPosition(getCropSupportPosition());
        return;
      } 
      throw new IllegalArgumentException("No clipping data sources are available");
    } 
    throw new IllegalArgumentException("Missing required parameters, count cannot be less than 1");
  }
  
  private void mergeCropResult(Intent paramIntent) {
    try {
      String str1;
      String str2 = paramIntent.getStringExtra("com.yalantis.ucrop.CropInputOriginal");
      JSONObject jSONObject = this.uCropTotalQueue.get(str2);
      Uri uri = UCrop.getOutput(paramIntent);
      if (uri != null) {
        str1 = uri.getPath();
      } else {
        str1 = "";
      } 
      jSONObject.put("outPutPath", str1);
      jSONObject.put("imageWidth", UCrop.getOutputImageWidth(paramIntent));
      jSONObject.put("imageHeight", UCrop.getOutputImageHeight(paramIntent));
      jSONObject.put("offsetX", UCrop.getOutputImageOffsetX(paramIntent));
      jSONObject.put("offsetY", UCrop.getOutputImageOffsetY(paramIntent));
      jSONObject.put("aspectRatio", UCrop.getOutputCropAspectRatio(paramIntent));
      this.uCropTotalQueue.put(str2, jSONObject);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  private void onCropCompleteFinish() {
    JSONArray jSONArray = new JSONArray();
    Iterator<Map.Entry> iterator = this.uCropTotalQueue.entrySet().iterator();
    while (iterator.hasNext())
      jSONArray.put(((Map.Entry)iterator.next()).getValue()); 
    Intent intent = new Intent();
    intent.putExtra("output", jSONArray.toString());
    setResult(-1, intent);
    finish();
  }
  
  private void setGalleryAdapter() {
    RecyclerView recyclerView = (RecyclerView)findViewById(R.id.recycler_gallery);
    LinearLayoutManager linearLayoutManager = new LinearLayoutManager((Context)this);
    linearLayoutManager.setOrientation(0);
    recyclerView.setLayoutManager((RecyclerView.LayoutManager)linearLayoutManager);
    if (recyclerView.getItemDecorationCount() == 0)
      recyclerView.addItemDecoration((RecyclerView.ItemDecoration)new GridSpacingItemDecoration(2147483647, DensityUtil.dip2px((Context)this, 6.0F), true)); 
    recyclerView.setLayoutAnimation(AnimationUtils.loadLayoutAnimation((Context)this, R.anim.ucrop_layout_animation_fall_down));
    recyclerView.setBackgroundResource(getIntent().getIntExtra("com.yalantis.ucrop.GalleryBarBackground", R.drawable.ucrop_gallery_bg));
    UCropGalleryAdapter uCropGalleryAdapter = new UCropGalleryAdapter(this.uCropSupportList);
    this.galleryAdapter = uCropGalleryAdapter;
    uCropGalleryAdapter.setOnItemClickListener(new UCropGalleryAdapter.OnItemClickListener() {
          final UCropMultipleActivity this$0;
          
          public void onItemClick(int param1Int, View param1View) {
            if (UCropMultipleActivity.this.isSkipCropForbid)
              return; 
            String str = UCropMultipleActivity.this.uCropSupportList.get(param1Int);
            str = UCropMultipleActivity.this.getPathToMimeType(str);
            if (UCropMultipleActivity.this.filterSet.contains(str)) {
              Toast.makeText(UCropMultipleActivity.this.getApplicationContext(), UCropMultipleActivity.this.getString(R.string.ucrop_not_crop), 0).show();
              return;
            } 
            if (UCropMultipleActivity.this.galleryAdapter.getCurrentSelectPosition() == param1Int)
              return; 
            UCropMultipleActivity.this.galleryAdapter.notifyItemChanged(UCropMultipleActivity.this.galleryAdapter.getCurrentSelectPosition());
            UCropMultipleActivity.this.galleryAdapter.setCurrentSelectPosition(param1Int);
            UCropMultipleActivity.this.galleryAdapter.notifyItemChanged(param1Int);
            UCropFragment uCropFragment = UCropMultipleActivity.this.fragments.get(param1Int);
            UCropMultipleActivity.this.switchCropFragment(uCropFragment, param1Int);
          }
        });
    recyclerView.setAdapter(this.galleryAdapter);
  }
  
  private void setStatusBarColor(int paramInt) {
    Window window = getWindow();
    if (window != null) {
      window.addFlags(-2147483648);
      window.setStatusBarColor(paramInt);
    } 
  }
  
  private void setupAppBar() {
    setStatusBarColor(this.mStatusBarColor);
    Toolbar toolbar = (Toolbar)findViewById(R.id.toolbar);
    toolbar.setBackgroundColor(this.mToolbarColor);
    toolbar.setTitleTextColor(this.mToolbarWidgetColor);
    TextView textView = (TextView)toolbar.findViewById(R.id.toolbar_title);
    textView.setTextColor(this.mToolbarWidgetColor);
    textView.setText(this.mToolbarTitle);
    textView.setTextSize(this.mToolbarTitleSize);
    Drawable drawable = AppCompatResources.getDrawable((Context)this, this.mToolbarCancelDrawable).mutate();
    drawable.setColorFilter(BlendModeColorFilterCompat.createBlendModeColorFilterCompat(this.mToolbarWidgetColor, BlendModeCompat.SRC_ATOP));
    toolbar.setNavigationIcon(drawable);
    setSupportActionBar(toolbar);
    ActionBar actionBar = getSupportActionBar();
    if (actionBar != null)
      actionBar.setDisplayShowTitleEnabled(false); 
  }
  
  private void setupViews(Intent paramIntent) {
    this.aspectRatioList = getIntent().getParcelableArrayListExtra("com.yalantis.ucrop.MultipleAspectRatio");
    this.isForbidCropGifWebp = paramIntent.getBooleanExtra("com.yalantis.ucrop.ForbidCropGifWebp", false);
    this.outputCropFileName = paramIntent.getStringExtra("com.yalantis.ucrop.CropOutputFileName");
    this.mStatusBarColor = paramIntent.getIntExtra("com.yalantis.ucrop.StatusBarColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_statusbar));
    this.mToolbarColor = paramIntent.getIntExtra("com.yalantis.ucrop.ToolbarColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_toolbar));
    this.mToolbarWidgetColor = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarWidgetColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_toolbar_widget));
    this.mToolbarCancelDrawable = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarCancelDrawable", R.drawable.ucrop_ic_cross);
    this.mToolbarCropDrawable = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarCropDrawable", R.drawable.ucrop_ic_done);
    this.mToolbarTitle = paramIntent.getStringExtra("com.yalantis.ucrop.UcropToolbarTitleText");
    this.mToolbarTitleSize = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarTitleTextSize", 18);
    String str = this.mToolbarTitle;
    if (str == null)
      str = getResources().getString(R.string.ucrop_label_edit_photo); 
    this.mToolbarTitle = str;
    setupAppBar();
  }
  
  private void switchCropFragment(UCropFragment paramUCropFragment, int paramInt) {
    FragmentTransaction fragmentTransaction = getSupportFragmentManager().beginTransaction();
    if (!paramUCropFragment.isAdded()) {
      UCropFragment uCropFragment = this.uCropCurrentFragment;
      if (uCropFragment != null)
        fragmentTransaction.hide(uCropFragment); 
      fragmentTransaction.add(R.id.fragment_container, paramUCropFragment, UCropFragment.TAG + "-" + paramInt);
    } else {
      fragmentTransaction.hide(this.uCropCurrentFragment).show(paramUCropFragment);
      paramUCropFragment.fragmentReVisible();
    } 
    this.currentFragmentPosition = paramInt;
    this.uCropCurrentFragment = paramUCropFragment;
    fragmentTransaction.commitAllowingStateLoss();
  }
  
  public void loadingProgress(boolean paramBoolean) {
    this.mShowLoader = paramBoolean;
    supportInvalidateOptionsMenu();
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    immersive();
    setContentView(R.layout.ucrop_activity_multiple);
    setupViews(getIntent());
    initCropFragments(getIntent());
  }
  
  public boolean onCreateOptionsMenu(Menu paramMenu) {
    getMenuInflater().inflate(R.menu.ucrop_menu_activity, paramMenu);
    MenuItem menuItem2 = paramMenu.findItem(R.id.menu_loader);
    Drawable drawable2 = menuItem2.getIcon();
    if (drawable2 != null) {
      try {
        drawable2.mutate();
        drawable2.setColorFilter(BlendModeColorFilterCompat.createBlendModeColorFilterCompat(this.mToolbarWidgetColor, BlendModeCompat.SRC_ATOP));
        menuItem2.setIcon(drawable2);
      } catch (IllegalStateException illegalStateException) {
        illegalStateException.printStackTrace();
      } 
      ((Animatable)menuItem2.getIcon()).start();
    } 
    MenuItem menuItem1 = paramMenu.findItem(R.id.menu_crop);
    Drawable drawable1 = ContextCompat.getDrawable((Context)this, this.mToolbarCropDrawable);
    if (drawable1 != null) {
      drawable1.mutate();
      drawable1.setColorFilter(BlendModeColorFilterCompat.createBlendModeColorFilterCompat(this.mToolbarWidgetColor, BlendModeCompat.SRC_ATOP));
      menuItem1.setIcon(drawable1);
    } 
    return true;
  }
  
  public void onCropFinish(UCropFragment.UCropResult paramUCropResult) {
    int i = paramUCropResult.mResultCode;
    if (i != -1) {
      if (i == 96)
        handleCropError(paramUCropResult.mResultData); 
    } else {
      int k = this.currentFragmentPosition;
      i = this.uCropNotSupportList.size();
      int j = this.uCropNotSupportList.size() + this.uCropSupportList.size() - 1;
      mergeCropResult(paramUCropResult.mResultData);
      if (k + i == j) {
        onCropCompleteFinish();
      } else {
        i = this.currentFragmentPosition + 1;
        String str = getPathToMimeType(this.uCropSupportList.get(i));
        while (true) {
          if (this.filterSet.contains(str)) {
            if (i == j) {
              onCropCompleteFinish();
              break;
            } 
            str = getPathToMimeType(this.uCropSupportList.get(++i));
            continue;
          } 
          switchCropFragment(this.fragments.get(i), i);
          UCropGalleryAdapter uCropGalleryAdapter = this.galleryAdapter;
          uCropGalleryAdapter.notifyItemChanged(uCropGalleryAdapter.getCurrentSelectPosition());
          this.galleryAdapter.setCurrentSelectPosition(i);
          uCropGalleryAdapter = this.galleryAdapter;
          uCropGalleryAdapter.notifyItemChanged(uCropGalleryAdapter.getCurrentSelectPosition());
          break;
        } 
      } 
    } 
  }
  
  protected void onDestroy() {
    UCropDevelopConfig.destroy();
    super.onDestroy();
  }
  
  public boolean onOptionsItemSelected(MenuItem paramMenuItem) {
    if (paramMenuItem.getItemId() == R.id.menu_crop) {
      UCropFragment uCropFragment = this.uCropCurrentFragment;
      if (uCropFragment != null && uCropFragment.isAdded())
        this.uCropCurrentFragment.cropAndSaveImage(); 
    } else if (paramMenuItem.getItemId() == 16908332) {
      onBackPressed();
      return true;
    } 
    return super.onOptionsItemSelected(paramMenuItem);
  }
  
  public boolean onPrepareOptionsMenu(Menu paramMenu) {
    paramMenu.findItem(R.id.menu_crop).setVisible(this.mShowLoader ^ true);
    paramMenu.findItem(R.id.menu_loader).setVisible(this.mShowLoader);
    return super.onPrepareOptionsMenu(paramMenu);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\UCropMultipleActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */