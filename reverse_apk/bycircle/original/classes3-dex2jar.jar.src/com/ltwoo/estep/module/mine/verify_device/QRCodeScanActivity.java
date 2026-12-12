package com.ltwoo.estep.module.mine.verify_device;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import com.google.zxing.Result;
import com.king.camera.scan.AnalyzeResult;
import com.king.camera.scan.CameraScan;
import com.king.camera.scan.analyze.Analyzer;
import com.king.zxing.BarcodeCameraScanActivity;
import com.king.zxing.DecodeConfig;
import com.king.zxing.DecodeFormatManager;
import com.king.zxing.analyze.MultiFormatAnalyzer;
import com.ltwoo.estep.R;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000:\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\b\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\030\0002\0020\001B\007¢\006\004\b\002\020\003J\030\020\004\032\0020\0052\016\020\006\032\n\022\006\022\004\030\0010\b0\007H\026J\b\020\t\032\0020\nH\026J\030\020\013\032\0020\0052\016\020\f\032\n\022\006\022\004\030\0010\b0\rH\026J\022\020\016\032\f\022\006\022\004\030\0010\b\030\0010\017H\026J\022\020\020\032\0020\0052\b\020\021\032\004\030\0010\022H\024J\b\020\023\032\0020\005H\002¨\006\024"}, d2 = {"Lcom/ltwoo/estep/module/mine/verify_device/QRCodeScanActivity;", "Lcom/king/zxing/BarcodeCameraScanActivity;", "<init>", "()V", "initCameraScan", "", "cameraScan", "Lcom/king/camera/scan/CameraScan;", "Lcom/google/zxing/Result;", "getLayoutId", "", "onScanResultCallback", "result", "Lcom/king/camera/scan/AnalyzeResult;", "createAnalyzer", "Lcom/king/camera/scan/analyze/Analyzer;", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "initView", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class QRCodeScanActivity extends BarcodeCameraScanActivity {
  private final void initView() {
    TextView textView2 = (TextView)findViewById(R.id.tv_ok);
    EditText editText = (EditText)findViewById(R.id.et_input_num);
    TextView textView1 = (TextView)findViewById(R.id.tv_title);
    ImageView imageView = (ImageView)findViewById(R.id.iv_back);
    textView1.setText("Scan QR code");
    imageView.setOnClickListener(new QRCodeScanActivity$$ExternalSyntheticLambda0(this));
    textView2.setOnClickListener(new QRCodeScanActivity$$ExternalSyntheticLambda1(editText, this));
  }
  
  private static final void initView$lambda$0(QRCodeScanActivity paramQRCodeScanActivity, View paramView) {
    paramQRCodeScanActivity.finish();
  }
  
  private static final void initView$lambda$1(EditText paramEditText, QRCodeScanActivity paramQRCodeScanActivity, View paramView) {
    if (!Intrinsics.areEqual(paramEditText.getText().toString(), "")) {
      paramQRCodeScanActivity.startActivity((new Intent((Context)paramQRCodeScanActivity, AuthenticityVerificationActivity.class)).putExtra("result", paramEditText.getText().toString()));
      paramQRCodeScanActivity.finish();
    } 
  }
  
  public Analyzer<Result> createAnalyzer() {
    DecodeConfig decodeConfig = new DecodeConfig();
    decodeConfig.setHints(DecodeFormatManager.ALL_HINTS).setFullAreaScan(false).setAreaRectRatio(0.8F).setAreaRectVerticalOffset(0).setAreaRectHorizontalOffset(0);
    return (Analyzer<Result>)new MultiFormatAnalyzer(decodeConfig);
  }
  
  public int getLayoutId() {
    return R.layout.act_qrcode_scan;
  }
  
  public void initCameraScan(CameraScan<Result> paramCameraScan) {
    Intrinsics.checkNotNullParameter(paramCameraScan, "cameraScan");
    super.initCameraScan(paramCameraScan);
    paramCameraScan.setPlayBeep(true);
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    initView();
  }
  
  public void onScanResultCallback(AnalyzeResult<Result> paramAnalyzeResult) {
    Intrinsics.checkNotNullParameter(paramAnalyzeResult, "result");
    getCameraScan().setAnalyzeImage(false);
    startActivity((new Intent((Context)this, AuthenticityVerificationActivity.class)).putExtra("result", ((Result)paramAnalyzeResult.getResult()).getText()));
    finish();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\verify_device\QRCodeScanActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */