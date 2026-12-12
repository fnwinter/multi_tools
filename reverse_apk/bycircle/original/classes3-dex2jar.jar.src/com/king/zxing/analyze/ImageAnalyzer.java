package com.king.zxing.analyze;

import androidx.camera.core.ImageProxy;
import com.google.zxing.Result;
import com.king.camera.scan.AnalyzeResult;
import com.king.camera.scan.FrameMetadata;
import com.king.camera.scan.analyze.Analyzer;
import com.king.camera.scan.util.ImageUtils;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicBoolean;

public abstract class ImageAnalyzer implements Analyzer<Result> {
  private final AtomicBoolean joinQueue = new AtomicBoolean(false);
  
  private final Queue<byte[]> queue = (Queue)new ConcurrentLinkedQueue<>();
  
  public abstract Result analyze(byte[] paramArrayOfbyte, int paramInt1, int paramInt2);
  
  public void analyze(ImageProxy paramImageProxy, Analyzer.OnAnalyzeListener<Result> paramOnAnalyzeListener) {
    if (!this.joinQueue.get()) {
      int i = paramImageProxy.getWidth() * paramImageProxy.getHeight();
      byte[] arrayOfByte1 = new byte[i + i / 4 * 2];
      this.queue.add(arrayOfByte1);
      this.joinQueue.set(true);
    } 
    byte[] arrayOfByte = this.queue.poll();
    if (arrayOfByte == null)
      return; 
    try {
      Result result;
      int k = paramImageProxy.getImageInfo().getRotationDegrees();
      int i = paramImageProxy.getWidth();
      int j = paramImageProxy.getHeight();
      ImageUtils.yuv_420_888toNv21(paramImageProxy, arrayOfByte);
      if (k == 90 || k == 270) {
        byte[] arrayOfByte1 = new byte[arrayOfByte.length];
        for (byte b = 0; b < j; b++) {
          for (byte b1 = 0; b1 < i; b1++)
            arrayOfByte1[b1 * j + j - b - 1] = arrayOfByte[b * i + b1]; 
        } 
        result = analyze(arrayOfByte1, j, i);
      } else {
        result = analyze(arrayOfByte, i, j);
      } 
      if (result != null) {
        FrameMetadata frameMetadata = new FrameMetadata();
        this(i, j, k);
        this.joinQueue.set(false);
        AnalyzeResult analyzeResult = new AnalyzeResult();
        this(arrayOfByte, 17, frameMetadata, result);
        paramOnAnalyzeListener.onSuccess(analyzeResult);
      } else {
        this.queue.add(arrayOfByte);
        paramOnAnalyzeListener.onFailure(null);
      } 
    } catch (Exception exception) {
      this.queue.add(arrayOfByte);
      paramOnAnalyzeListener.onFailure(null);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\analyze\ImageAnalyzer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */