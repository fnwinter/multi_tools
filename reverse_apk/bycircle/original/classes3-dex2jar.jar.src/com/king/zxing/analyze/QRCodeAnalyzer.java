package com.king.zxing.analyze;

import com.google.zxing.DecodeHintType;
import com.google.zxing.Reader;
import com.google.zxing.qrcode.QRCodeReader;
import com.king.zxing.DecodeConfig;
import com.king.zxing.DecodeFormatManager;
import java.util.Map;

public class QRCodeAnalyzer extends BarcodeFormatAnalyzer {
  public QRCodeAnalyzer() {
    this((new DecodeConfig()).setHints(DecodeFormatManager.QR_CODE_HINTS));
  }
  
  public QRCodeAnalyzer(DecodeConfig paramDecodeConfig) {
    super(paramDecodeConfig);
  }
  
  public QRCodeAnalyzer(Map<DecodeHintType, Object> paramMap) {
    this((new DecodeConfig()).setHints(paramMap));
  }
  
  public Reader createReader() {
    return (Reader)new QRCodeReader();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\analyze\QRCodeAnalyzer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */