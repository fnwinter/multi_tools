package cn.jzvd;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Color;
import android.util.AttributeSet;
import android.util.Log;
import android.view.GestureDetector;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ProgressBar;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.Date;
import java.util.Timer;
import java.util.TimerTask;

public class JzvdStd extends Jzvd {
  protected static Timer DISMISS_CONTROL_VIEW_TIMER;
  
  public static int LAST_GET_BATTERYLEVEL_PERCENT = 70;
  
  public static long LAST_GET_BATTERYLEVEL_TIME;
  
  public ImageView backButton;
  
  public BroadcastReceiver battertReceiver = new BroadcastReceiver() {
      final JzvdStd this$0;
      
      public void onReceive(Context param1Context, Intent param1Intent) {
        if ("android.intent.action.BATTERY_CHANGED".equals(param1Intent.getAction())) {
          JzvdStd.LAST_GET_BATTERYLEVEL_PERCENT = param1Intent.getIntExtra("level", 0) * 100 / param1Intent.getIntExtra("scale", 100);
          JzvdStd.this.setBatteryLevel();
          try {
            JzvdStd.this.jzvdContext.unregisterReceiver(JzvdStd.this.battertReceiver);
          } catch (Exception exception) {
            exception.printStackTrace();
          } 
        } 
      }
    };
  
  public ImageView batteryLevel;
  
  public LinearLayout batteryTimeLayout;
  
  public ProgressBar bottomProgressBar;
  
  public TextView clarity;
  
  public PopupWindow clarityPopWindow;
  
  protected ArrayDeque<Runnable> delayTask = new ArrayDeque<>();
  
  protected GestureDetector gestureDetector = new GestureDetector(getContext().getApplicationContext(), (GestureDetector.OnGestureListener)new GestureDetector.SimpleOnGestureListener() {
        final JzvdStd this$0;
        
        public boolean onDoubleTap(MotionEvent param1MotionEvent) {
          if (JzvdStd.this.state == 5 || JzvdStd.this.state == 6) {
            Log.d("JZVD", "doublClick [" + hashCode() + "] ");
            JzvdStd.this.startButton.performClick();
          } 
          return super.onDoubleTap(param1MotionEvent);
        }
        
        public void onLongPress(MotionEvent param1MotionEvent) {
          super.onLongPress(param1MotionEvent);
        }
        
        public boolean onSingleTapConfirmed(MotionEvent param1MotionEvent) {
          if (!JzvdStd.this.mChangePosition && !JzvdStd.this.mChangeVolume)
            JzvdStd.this.onClickUiToggle(); 
          return super.onSingleTapConfirmed(param1MotionEvent);
        }
      });
  
  public ProgressBar loadingProgressBar;
  
  protected Dialog mBrightnessDialog;
  
  protected ProgressBar mDialogBrightnessProgressBar;
  
  protected TextView mDialogBrightnessTextView;
  
  protected ImageView mDialogIcon;
  
  protected ProgressBar mDialogProgressBar;
  
  protected TextView mDialogSeekTime;
  
  protected TextView mDialogTotalTime;
  
  protected ImageView mDialogVolumeImageView;
  
  protected ProgressBar mDialogVolumeProgressBar;
  
  protected TextView mDialogVolumeTextView;
  
  protected DismissControlViewTimerTask mDismissControlViewTimerTask;
  
  protected boolean mIsWifi;
  
  protected Dialog mProgressDialog;
  
  public TextView mRetryBtn;
  
  public LinearLayout mRetryLayout;
  
  protected Dialog mVolumeDialog;
  
  public ImageView posterImageView;
  
  public TextView replayTextView;
  
  public ImageView tinyBackImageView;
  
  public TextView titleTextView;
  
  public TextView videoCurrentTime;
  
  public BroadcastReceiver wifiReceiver = new BroadcastReceiver() {
      final JzvdStd this$0;
      
      public void onReceive(Context param1Context, Intent param1Intent) {
        if ("android.net.conn.CONNECTIVITY_CHANGE".equals(param1Intent.getAction())) {
          boolean bool = JZUtils.isWifiConnected(param1Context);
          if (JzvdStd.this.mIsWifi == bool)
            return; 
          JzvdStd.this.mIsWifi = bool;
          if (!JzvdStd.this.mIsWifi && !Jzvd.WIFI_TIP_DIALOG_SHOWED && JzvdStd.this.state == 5) {
            JzvdStd.this.startButton.performClick();
            JzvdStd.this.showWifiDialog();
          } 
        } 
      }
    };
  
  public JzvdStd(Context paramContext) {
    super(paramContext);
  }
  
  public JzvdStd(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public void cancelDismissControlViewTimer() {
    Timer timer = DISMISS_CONTROL_VIEW_TIMER;
    if (timer != null)
      timer.cancel(); 
    DismissControlViewTimerTask dismissControlViewTimerTask = this.mDismissControlViewTimerTask;
    if (dismissControlViewTimerTask != null)
      dismissControlViewTimerTask.cancel(); 
  }
  
  public void changeStartButtonSize(int paramInt) {
    ViewGroup.LayoutParams layoutParams = this.startButton.getLayoutParams();
    layoutParams.height = paramInt;
    layoutParams.width = paramInt;
    layoutParams = this.loadingProgressBar.getLayoutParams();
    layoutParams.height = paramInt;
    layoutParams.width = paramInt;
  }
  
  public void changeUIToPreparingChangeUrl() {
    int i = this.screen;
    if (i == 0 || i == 1) {
      setAllControlsVisiblity(4, 4, 4, 0, 0, 4, 4);
      updateStartImage();
    } 
  }
  
  public void changeUIToPreparingPlaying() {
    int i = this.screen;
    if (i == 0 || i == 1) {
      setAllControlsVisiblity(0, 0, 4, 0, 4, 4, 4);
      updateStartImage();
    } 
  }
  
  public void changeUiToComplete() {
    int i = this.screen;
    if (i == 0 || i == 1) {
      setAllControlsVisiblity(0, 4, 0, 4, 0, 4, 4);
      updateStartImage();
    } 
  }
  
  public void changeUiToError() {
    int i = this.screen;
    if (i != 0) {
      if (i == 1) {
        setAllControlsVisiblity(0, 4, 0, 4, 4, 4, 0);
        updateStartImage();
      } 
    } else {
      setAllControlsVisiblity(4, 4, 0, 4, 4, 4, 0);
      updateStartImage();
    } 
  }
  
  public void changeUiToNormal() {
    int i = this.screen;
    if (i == 0 || i == 1) {
      setAllControlsVisiblity(0, 4, 0, 4, 0, 4, 4);
      updateStartImage();
    } 
  }
  
  public void changeUiToPauseClear() {
    int i = this.screen;
    if (i == 0 || i == 1)
      setAllControlsVisiblity(4, 4, 4, 4, 4, 0, 4); 
  }
  
  public void changeUiToPauseShow() {
    int i = this.screen;
    if (i == 0 || i == 1) {
      setAllControlsVisiblity(0, 0, 0, 4, 4, 4, 4);
      updateStartImage();
    } 
  }
  
  public void changeUiToPlayingClear() {
    int i = this.screen;
    if (i == 0 || i == 1)
      setAllControlsVisiblity(4, 4, 4, 4, 4, 0, 4); 
  }
  
  public void changeUiToPlayingShow() {
    int i = this.screen;
    if (i == 0 || i == 1) {
      setAllControlsVisiblity(0, 0, 0, 4, 4, 4, 4);
      updateStartImage();
    } 
  }
  
  public void changeUiToPreparing() {
    int i = this.screen;
    if (i == 0 || i == 1) {
      setAllControlsVisiblity(4, 4, 4, 0, 0, 4, 4);
      updateStartImage();
    } 
  }
  
  public void changeUrl(JZDataSource paramJZDataSource, long paramLong) {
    super.changeUrl(paramJZDataSource, paramLong);
    this.titleTextView.setText(paramJZDataSource.title);
  }
  
  protected void clickBack() {
    backPress();
  }
  
  protected void clickBackTiny() {
    clearFloatScreen();
  }
  
  protected void clickClarity() {
    onCLickUiToggleToClear();
    LinearLayout linearLayout = (LinearLayout)((LayoutInflater)this.jzvdContext.getSystemService("layout_inflater")).inflate(R.layout.jz_layout_clarity, null);
    JzvdStd$$ExternalSyntheticLambda1 jzvdStd$$ExternalSyntheticLambda1 = new JzvdStd$$ExternalSyntheticLambda1(this, linearLayout);
    for (byte b = 0; b < this.jzDataSource.urlsMap.size(); b++) {
      String str = this.jzDataSource.getKeyFromDataSource(b);
      TextView textView = (TextView)View.inflate(this.jzvdContext, R.layout.jz_layout_clarity_item, null);
      textView.setText(str);
      textView.setTag(Integer.valueOf(b));
      linearLayout.addView((View)textView, b);
      textView.setOnClickListener(jzvdStd$$ExternalSyntheticLambda1);
      if (b == this.jzDataSource.currentUrlIndex)
        textView.setTextColor(Color.parseColor("#fff85959")); 
    } 
    PopupWindow popupWindow = new PopupWindow((View)linearLayout, JZUtils.dip2px(this.jzvdContext, 240.0F), -1, true);
    this.clarityPopWindow = popupWindow;
    popupWindow.setContentView((View)linearLayout);
    this.clarityPopWindow.setAnimationStyle(R.style.pop_animation);
    this.clarityPopWindow.showAtLocation((View)this.textureViewContainer, 8388613, 0, 0);
  }
  
  protected void clickPoster() {
    if (this.jzDataSource == null || this.jzDataSource.urlsMap.isEmpty() || this.jzDataSource.getCurrentUrl() == null) {
      Toast.makeText(this.jzvdContext, getResources().getString(R.string.no_url), 0).show();
      return;
    } 
    if (this.state == 0) {
      if (!this.jzDataSource.getCurrentUrl().toString().startsWith("file") && !this.jzDataSource.getCurrentUrl().toString().startsWith("/") && !JZUtils.isWifiConnected(this.jzvdContext) && !WIFI_TIP_DIALOG_SHOWED) {
        showWifiDialog();
        return;
      } 
      startVideo();
    } else if (this.state == 7) {
      onClickUiToggle();
    } 
  }
  
  protected void clickRetryBtn() {
    if (this.jzDataSource.urlsMap.isEmpty() || this.jzDataSource.getCurrentUrl() == null) {
      Toast.makeText(this.jzvdContext, getResources().getString(R.string.no_url), 0).show();
      return;
    } 
    if (!this.jzDataSource.getCurrentUrl().toString().startsWith("file") && !this.jzDataSource.getCurrentUrl().toString().startsWith("/") && !JZUtils.isWifiConnected(this.jzvdContext) && !WIFI_TIP_DIALOG_SHOWED) {
      showWifiDialog();
      return;
    } 
    this.seekToInAdvance = this.mCurrentPosition;
    startVideo();
  }
  
  protected void clickSurfaceContainer() {
    startDismissControlViewTimer();
  }
  
  public Dialog createDialogWithView(View paramView) {
    Dialog dialog = new Dialog(this.jzvdContext, R.style.jz_style_dialog_progress);
    dialog.setContentView(paramView);
    Window window = dialog.getWindow();
    window.addFlags(8);
    window.addFlags(32);
    window.addFlags(16);
    window.setLayout(-2, -2);
    WindowManager.LayoutParams layoutParams = window.getAttributes();
    layoutParams.gravity = 17;
    window.setAttributes(layoutParams);
    return dialog;
  }
  
  public void dismissBrightnessDialog() {
    super.dismissBrightnessDialog();
    Dialog dialog = this.mBrightnessDialog;
    if (dialog != null)
      dialog.dismiss(); 
  }
  
  public void dismissProgressDialog() {
    super.dismissProgressDialog();
    Dialog dialog = this.mProgressDialog;
    if (dialog != null)
      dialog.dismiss(); 
  }
  
  public void dismissVolumeDialog() {
    super.dismissVolumeDialog();
    Dialog dialog = this.mVolumeDialog;
    if (dialog != null)
      dialog.dismiss(); 
  }
  
  public void dissmissControlView() {
    if (this.state != 0 && this.state != 8 && this.state != 7)
      post(new JzvdStd$$ExternalSyntheticLambda0(this)); 
  }
  
  public int getLayoutId() {
    return R.layout.jz_layout_std;
  }
  
  public void init(Context paramContext) {
    super.init(paramContext);
    this.batteryTimeLayout = (LinearLayout)findViewById(R.id.battery_time_layout);
    this.bottomProgressBar = (ProgressBar)findViewById(R.id.bottom_progress);
    this.titleTextView = (TextView)findViewById(R.id.title);
    this.backButton = (ImageView)findViewById(R.id.back);
    this.posterImageView = (ImageView)findViewById(R.id.poster);
    this.loadingProgressBar = (ProgressBar)findViewById(R.id.loading);
    this.tinyBackImageView = (ImageView)findViewById(R.id.back_tiny);
    this.batteryLevel = (ImageView)findViewById(R.id.battery_level);
    this.videoCurrentTime = (TextView)findViewById(R.id.video_current_time);
    this.replayTextView = (TextView)findViewById(R.id.replay_text);
    this.clarity = (TextView)findViewById(R.id.clarity);
    this.mRetryBtn = (TextView)findViewById(R.id.retry_btn);
    this.mRetryLayout = (LinearLayout)findViewById(R.id.retry_layout);
    if (this.batteryTimeLayout == null)
      this.batteryTimeLayout = new LinearLayout(paramContext); 
    if (this.bottomProgressBar == null)
      this.bottomProgressBar = new ProgressBar(paramContext); 
    if (this.titleTextView == null)
      this.titleTextView = new TextView(paramContext); 
    if (this.backButton == null)
      this.backButton = new ImageView(paramContext); 
    if (this.posterImageView == null)
      this.posterImageView = new ImageView(paramContext); 
    if (this.loadingProgressBar == null)
      this.loadingProgressBar = new ProgressBar(paramContext); 
    if (this.tinyBackImageView == null)
      this.tinyBackImageView = new ImageView(paramContext); 
    if (this.batteryLevel == null)
      this.batteryLevel = new ImageView(paramContext); 
    if (this.videoCurrentTime == null)
      this.videoCurrentTime = new TextView(paramContext); 
    if (this.replayTextView == null)
      this.replayTextView = new TextView(paramContext); 
    if (this.clarity == null)
      this.clarity = new TextView(paramContext); 
    if (this.mRetryBtn == null)
      this.mRetryBtn = new TextView(paramContext); 
    if (this.mRetryLayout == null)
      this.mRetryLayout = new LinearLayout(paramContext); 
    this.posterImageView.setOnClickListener(this);
    this.backButton.setOnClickListener(this);
    this.tinyBackImageView.setOnClickListener(this);
    this.clarity.setOnClickListener(this);
    this.mRetryBtn.setOnClickListener(this);
  }
  
  public void onCLickUiToggleToClear() {
    if (this.state == 1) {
      if (this.bottomContainer.getVisibility() == 0)
        changeUiToPreparing(); 
    } else if (this.state == 5) {
      if (this.bottomContainer.getVisibility() == 0)
        changeUiToPlayingClear(); 
    } else if (this.state == 6) {
      if (this.bottomContainer.getVisibility() == 0)
        changeUiToPauseClear(); 
    } else if (this.state == 7 && this.bottomContainer.getVisibility() == 0) {
      changeUiToComplete();
    } 
  }
  
  public void onClick(View paramView) {
    super.onClick(paramView);
    int i = paramView.getId();
    if (i == R.id.poster) {
      clickPoster();
    } else if (i == R.id.surface_container) {
      clickSurfaceContainer();
      PopupWindow popupWindow = this.clarityPopWindow;
      if (popupWindow != null)
        popupWindow.dismiss(); 
    } else if (i == R.id.back) {
      clickBack();
    } else if (i == R.id.back_tiny) {
      clickBackTiny();
    } else if (i == R.id.clarity) {
      clickClarity();
    } else if (i == R.id.retry_btn) {
      clickRetryBtn();
    } 
  }
  
  public void onClickUiToggle() {
    if (this.bottomContainer.getVisibility() != 0) {
      setSystemTimeAndBattery();
      this.clarity.setText(this.jzDataSource.getCurrentKey().toString());
    } 
    if (this.state == 1) {
      changeUiToPreparing();
      if (this.bottomContainer.getVisibility() != 0)
        setSystemTimeAndBattery(); 
    } else if (this.state == 5) {
      if (this.bottomContainer.getVisibility() == 0) {
        changeUiToPlayingClear();
      } else {
        changeUiToPlayingShow();
      } 
    } else if (this.state == 6) {
      if (this.bottomContainer.getVisibility() == 0) {
        changeUiToPauseClear();
      } else {
        changeUiToPauseShow();
      } 
    } 
  }
  
  public void onCompletion() {
    super.onCompletion();
    cancelDismissControlViewTimer();
  }
  
  public void onProgress(int paramInt, long paramLong1, long paramLong2) {
    super.onProgress(paramInt, paramLong1, paramLong2);
    this.bottomProgressBar.setProgress(paramInt);
  }
  
  public void onStartTrackingTouch(SeekBar paramSeekBar) {
    super.onStartTrackingTouch(paramSeekBar);
    cancelDismissControlViewTimer();
  }
  
  public void onStateAutoComplete() {
    super.onStateAutoComplete();
    changeUiToComplete();
    cancelDismissControlViewTimer();
    this.bottomProgressBar.setProgress(100);
  }
  
  public void onStateError() {
    super.onStateError();
    changeUiToError();
  }
  
  public void onStateNormal() {
    super.onStateNormal();
    changeUiToNormal();
  }
  
  public void onStatePause() {
    super.onStatePause();
    changeUiToPauseShow();
    cancelDismissControlViewTimer();
  }
  
  public void onStatePlaying() {
    super.onStatePlaying();
    changeUiToPlayingClear();
  }
  
  public void onStatePreparing() {
    super.onStatePreparing();
    changeUiToPreparing();
  }
  
  public void onStatePreparingChangeUrl() {
    super.onStatePreparingChangeUrl();
    changeUIToPreparingChangeUrl();
  }
  
  public void onStatePreparingPlaying() {
    super.onStatePreparingPlaying();
    changeUIToPreparingPlaying();
  }
  
  public void onStopTrackingTouch(SeekBar paramSeekBar) {
    super.onStopTrackingTouch(paramSeekBar);
    startDismissControlViewTimer();
  }
  
  public boolean onTouch(View paramView, MotionEvent paramMotionEvent) {
    int i = paramView.getId();
    if (i == R.id.surface_container) {
      if (paramMotionEvent.getAction() == 1) {
        startDismissControlViewTimer();
        if (this.mChangePosition) {
          long l2 = getDuration();
          long l3 = this.mSeekTimePosition;
          long l1 = l2;
          if (l2 == 0L)
            l1 = 1L; 
          i = (int)(l3 * 100L / l1);
          this.bottomProgressBar.setProgress(i);
        } 
      } 
      this.gestureDetector.onTouchEvent(paramMotionEvent);
    } else if (i == R.id.bottom_seek_progress) {
      i = paramMotionEvent.getAction();
      if (i != 0) {
        if (i == 1)
          startDismissControlViewTimer(); 
      } else {
        cancelDismissControlViewTimer();
      } 
    } 
    return super.onTouch(paramView, paramMotionEvent);
  }
  
  public void registerWifiListener(Context paramContext) {
    if (paramContext == null)
      return; 
    this.mIsWifi = JZUtils.isWifiConnected(paramContext);
    IntentFilter intentFilter = new IntentFilter("android.net.conn.CONNECTIVITY_CHANGE");
    paramContext.registerReceiver(this.wifiReceiver, intentFilter);
  }
  
  public void reset() {
    super.reset();
    cancelDismissControlViewTimer();
    unregisterWifiListener(getApplicationContext());
  }
  
  public void resetProgressAndTime() {
    super.resetProgressAndTime();
    this.bottomProgressBar.setProgress(0);
    this.bottomProgressBar.setSecondaryProgress(0);
  }
  
  public void setAllControlsVisiblity(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6, int paramInt7) {
    this.topContainer.setVisibility(paramInt1);
    this.bottomContainer.setVisibility(paramInt2);
    this.startButton.setVisibility(paramInt3);
    this.loadingProgressBar.setVisibility(paramInt4);
    this.posterImageView.setVisibility(paramInt5);
    this.bottomProgressBar.setVisibility(paramInt6);
    this.mRetryLayout.setVisibility(paramInt7);
  }
  
  public void setBatteryLevel() {
    int i = LAST_GET_BATTERYLEVEL_PERCENT;
    if (i < 15) {
      this.batteryLevel.setBackgroundResource(R.drawable.jz_battery_level_10);
    } else if (i >= 15 && i < 40) {
      this.batteryLevel.setBackgroundResource(R.drawable.jz_battery_level_30);
    } else if (i >= 40 && i < 60) {
      this.batteryLevel.setBackgroundResource(R.drawable.jz_battery_level_50);
    } else if (i >= 60 && i < 80) {
      this.batteryLevel.setBackgroundResource(R.drawable.jz_battery_level_70);
    } else if (i >= 80 && i < 95) {
      this.batteryLevel.setBackgroundResource(R.drawable.jz_battery_level_90);
    } else if (i >= 95 && i <= 100) {
      this.batteryLevel.setBackgroundResource(R.drawable.jz_battery_level_100);
    } 
  }
  
  public void setBufferProgress(int paramInt) {
    super.setBufferProgress(paramInt);
    this.bottomProgressBar.setSecondaryProgress(paramInt);
  }
  
  public void setScreenFullscreen() {
    super.setScreenFullscreen();
    this.fullscreenButton.setImageResource(R.drawable.jz_shrink);
    this.backButton.setVisibility(0);
    this.tinyBackImageView.setVisibility(4);
    this.batteryTimeLayout.setVisibility(0);
    if (this.jzDataSource.urlsMap.size() == 1) {
      this.clarity.setVisibility(8);
    } else {
      this.clarity.setText(this.jzDataSource.getCurrentKey().toString());
      this.clarity.setVisibility(0);
    } 
    changeStartButtonSize((int)getResources().getDimension(R.dimen.jz_start_button_w_h_fullscreen));
    setSystemTimeAndBattery();
  }
  
  public void setScreenNormal() {
    super.setScreenNormal();
    this.fullscreenButton.setImageResource(R.drawable.jz_enlarge);
    this.backButton.setVisibility(8);
    this.tinyBackImageView.setVisibility(4);
    changeStartButtonSize((int)getResources().getDimension(R.dimen.jz_start_button_w_h_normal));
    this.batteryTimeLayout.setVisibility(8);
    this.clarity.setVisibility(8);
  }
  
  public void setScreenTiny() {
    super.setScreenTiny();
    this.tinyBackImageView.setVisibility(0);
    setAllControlsVisiblity(4, 4, 4, 4, 4, 4, 4);
    this.batteryTimeLayout.setVisibility(8);
    this.clarity.setVisibility(8);
  }
  
  public void setSystemTimeAndBattery() {
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("HH:mm");
    Date date = new Date();
    this.videoCurrentTime.setText(simpleDateFormat.format(date));
    if (System.currentTimeMillis() - LAST_GET_BATTERYLEVEL_TIME > 30000L) {
      LAST_GET_BATTERYLEVEL_TIME = System.currentTimeMillis();
      this.jzvdContext.registerReceiver(this.battertReceiver, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
    } else {
      setBatteryLevel();
    } 
  }
  
  public void setUp(JZDataSource paramJZDataSource, int paramInt, Class paramClass) {
    if (System.currentTimeMillis() - this.gobakFullscreenTime < 200L)
      return; 
    if (System.currentTimeMillis() - this.gotoFullscreenTime < 200L)
      return; 
    super.setUp(paramJZDataSource, paramInt, paramClass);
    this.titleTextView.setText(paramJZDataSource.title);
    setScreen(paramInt);
  }
  
  public void showBrightnessDialog(int paramInt) {
    int i;
    super.showBrightnessDialog(paramInt);
    if (this.mBrightnessDialog == null) {
      View view = LayoutInflater.from(this.jzvdContext).inflate(R.layout.jz_dialog_brightness, null);
      this.mDialogBrightnessTextView = (TextView)view.findViewById(R.id.tv_brightness);
      this.mDialogBrightnessProgressBar = (ProgressBar)view.findViewById(R.id.brightness_progressbar);
      this.mBrightnessDialog = createDialogWithView(view);
    } 
    if (!this.mBrightnessDialog.isShowing())
      this.mBrightnessDialog.show(); 
    if (paramInt > 100) {
      i = 100;
    } else {
      i = paramInt;
      if (paramInt < 0)
        i = 0; 
    } 
    this.mDialogBrightnessTextView.setText(i + "%");
    this.mDialogBrightnessProgressBar.setProgress(i);
    onCLickUiToggleToClear();
  }
  
  public void showProgressDialog(float paramFloat, String paramString1, long paramLong1, String paramString2, long paramLong2) {
    int i;
    super.showProgressDialog(paramFloat, paramString1, paramLong1, paramString2, paramLong2);
    if (this.mProgressDialog == null) {
      View view = LayoutInflater.from(this.jzvdContext).inflate(R.layout.jz_dialog_progress, null);
      this.mDialogProgressBar = (ProgressBar)view.findViewById(R.id.duration_progressbar);
      this.mDialogSeekTime = (TextView)view.findViewById(R.id.tv_current);
      this.mDialogTotalTime = (TextView)view.findViewById(R.id.tv_duration);
      this.mDialogIcon = (ImageView)view.findViewById(R.id.duration_image_tip);
      this.mProgressDialog = createDialogWithView(view);
    } 
    if (!this.mProgressDialog.isShowing())
      this.mProgressDialog.show(); 
    this.mDialogSeekTime.setText(paramString1);
    this.mDialogTotalTime.setText(" / " + paramString2);
    ProgressBar progressBar = this.mDialogProgressBar;
    if (paramLong2 <= 0L) {
      i = 0;
    } else {
      i = (int)(paramLong1 * 100L / paramLong2);
    } 
    progressBar.setProgress(i);
    if (paramFloat > 0.0F) {
      this.mDialogIcon.setBackgroundResource(R.drawable.jz_forward_icon);
    } else {
      this.mDialogIcon.setBackgroundResource(R.drawable.jz_backward_icon);
    } 
    onCLickUiToggleToClear();
  }
  
  public void showVolumeDialog(float paramFloat, int paramInt) {
    int i;
    super.showVolumeDialog(paramFloat, paramInt);
    if (this.mVolumeDialog == null) {
      View view = LayoutInflater.from(this.jzvdContext).inflate(R.layout.jz_dialog_volume, null);
      this.mDialogVolumeImageView = (ImageView)view.findViewById(R.id.volume_image_tip);
      this.mDialogVolumeTextView = (TextView)view.findViewById(R.id.tv_volume);
      this.mDialogVolumeProgressBar = (ProgressBar)view.findViewById(R.id.volume_progressbar);
      this.mVolumeDialog = createDialogWithView(view);
    } 
    if (!this.mVolumeDialog.isShowing())
      this.mVolumeDialog.show(); 
    if (paramInt <= 0) {
      this.mDialogVolumeImageView.setBackgroundResource(R.drawable.jz_close_volume);
    } else {
      this.mDialogVolumeImageView.setBackgroundResource(R.drawable.jz_add_volume);
    } 
    if (paramInt > 100) {
      i = 100;
    } else {
      i = paramInt;
      if (paramInt < 0)
        i = 0; 
    } 
    this.mDialogVolumeTextView.setText(i + "%");
    this.mDialogVolumeProgressBar.setProgress(i);
    onCLickUiToggleToClear();
  }
  
  public void showWifiDialog() {
    super.showWifiDialog();
    AlertDialog.Builder builder = new AlertDialog.Builder(this.jzvdContext);
    builder.setMessage(getResources().getString(R.string.tips_not_wifi));
    builder.setPositiveButton(getResources().getString(R.string.tips_not_wifi_confirm), new JzvdStd$$ExternalSyntheticLambda2(this));
    builder.setNegativeButton(getResources().getString(R.string.tips_not_wifi_cancel), new JzvdStd$$ExternalSyntheticLambda3(this));
    builder.setOnCancelListener(new DialogInterface.OnCancelListener() {
          final JzvdStd this$0;
          
          public void onCancel(DialogInterface param1DialogInterface) {
            param1DialogInterface.dismiss();
            Jzvd.releaseAllVideos();
            JzvdStd.this.clearFloatScreen();
          }
        });
    builder.create().show();
  }
  
  public void startDismissControlViewTimer() {
    cancelDismissControlViewTimer();
    DISMISS_CONTROL_VIEW_TIMER = new Timer();
    DismissControlViewTimerTask dismissControlViewTimerTask = new DismissControlViewTimerTask();
    this.mDismissControlViewTimerTask = dismissControlViewTimerTask;
    DISMISS_CONTROL_VIEW_TIMER.schedule(dismissControlViewTimerTask, 2500L);
  }
  
  public void startVideo() {
    super.startVideo();
    registerWifiListener(getApplicationContext());
  }
  
  public void unregisterWifiListener(Context paramContext) {
    if (paramContext == null)
      return; 
    try {
      paramContext.unregisterReceiver(this.wifiReceiver);
    } catch (IllegalArgumentException illegalArgumentException) {
      illegalArgumentException.printStackTrace();
    } 
  }
  
  public void updateStartImage() {
    if (this.state == 5) {
      this.startButton.setVisibility(0);
      this.startButton.setImageResource(R.drawable.jz_click_pause_selector);
      this.replayTextView.setVisibility(8);
    } else if (this.state == 8) {
      this.startButton.setVisibility(4);
      this.replayTextView.setVisibility(8);
    } else if (this.state == 7) {
      this.startButton.setVisibility(0);
      this.startButton.setImageResource(R.drawable.jz_click_replay_selector);
      this.replayTextView.setVisibility(0);
    } else {
      this.startButton.setImageResource(R.drawable.jz_click_play_selector);
      this.replayTextView.setVisibility(8);
    } 
  }
  
  public class DismissControlViewTimerTask extends TimerTask {
    final JzvdStd this$0;
    
    public void run() {
      JzvdStd.this.dissmissControlView();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\cn\jzvd\JzvdStd.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */