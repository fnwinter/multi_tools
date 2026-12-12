package com.clj.fastble.bluetooth;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.exception.OtherException;
import com.clj.fastble.utils.BleLog;
import java.util.LinkedList;
import java.util.Queue;

public class SplitWriter {
  private BleBluetooth mBleBluetooth;
  
  private BleWriteCallback mCallback;
  
  private int mCount;
  
  private byte[] mData;
  
  private Queue<byte[]> mDataQueue;
  
  private Handler mHandler;
  
  private HandlerThread mHandlerThread;
  
  private long mIntervalBetweenTwoPackage;
  
  private boolean mSendNextWhenLastSuccess;
  
  private int mTotalNum;
  
  private String mUuid_service;
  
  private String mUuid_write;
  
  public SplitWriter() {
    HandlerThread handlerThread = new HandlerThread("splitWriter");
    this.mHandlerThread = handlerThread;
    handlerThread.start();
    this.mHandler = new Handler(this.mHandlerThread.getLooper()) {
        final SplitWriter this$0;
        
        public void handleMessage(Message param1Message) {
          super.handleMessage(param1Message);
          if (param1Message.what == 51)
            SplitWriter.this.write(); 
        }
      };
  }
  
  private void release() {
    this.mHandlerThread.quit();
    this.mHandler.removeCallbacksAndMessages(null);
  }
  
  private static Queue<byte[]> splitByte(byte[] paramArrayOfbyte, int paramInt) {
    int i;
    if (paramInt > 20)
      BleLog.w("Be careful: split count beyond 20! Ensure MTU higher than 23!"); 
    LinkedList<byte[]> linkedList = new LinkedList();
    if (paramArrayOfbyte.length % paramInt == 0) {
      i = paramArrayOfbyte.length / paramInt;
    } else {
      i = Math.round((paramArrayOfbyte.length / paramInt + 1));
    } 
    if (i > 0)
      for (byte b = 0; b < i; b++) {
        byte[] arrayOfByte;
        if (i == 1 || b == i - 1) {
          int j;
          if (paramArrayOfbyte.length % paramInt == 0) {
            j = paramInt;
          } else {
            j = paramArrayOfbyte.length % paramInt;
          } 
          arrayOfByte = new byte[j];
          System.arraycopy(paramArrayOfbyte, b * paramInt, arrayOfByte, 0, j);
        } else {
          arrayOfByte = new byte[paramInt];
          System.arraycopy(paramArrayOfbyte, b * paramInt, arrayOfByte, 0, paramInt);
        } 
        linkedList.offer(arrayOfByte);
      }  
    return (Queue<byte[]>)linkedList;
  }
  
  private void splitWrite() {
    byte[] arrayOfByte = this.mData;
    if (arrayOfByte != null) {
      int i = this.mCount;
      if (i >= 1) {
        Queue<byte[]> queue = splitByte(arrayOfByte, i);
        this.mDataQueue = queue;
        this.mTotalNum = queue.size();
        write();
        return;
      } 
      throw new IllegalArgumentException("split count should higher than 0!");
    } 
    throw new IllegalArgumentException("data is Null!");
  }
  
  private void write() {
    if (this.mDataQueue.peek() == null) {
      release();
      return;
    } 
    byte[] arrayOfByte = this.mDataQueue.poll();
    this.mBleBluetooth.newBleConnector().withUUIDString(this.mUuid_service, this.mUuid_write).writeCharacteristic(arrayOfByte, new BleWriteCallback() {
          final SplitWriter this$0;
          
          public void onWriteFailure(BleException param1BleException) {
            if (SplitWriter.this.mCallback != null)
              SplitWriter.this.mCallback.onWriteFailure((BleException)new OtherException("exception occur while writing: " + param1BleException.getDescription())); 
            if (SplitWriter.this.mSendNextWhenLastSuccess) {
              Message message = SplitWriter.this.mHandler.obtainMessage(51);
              SplitWriter.this.mHandler.sendMessageDelayed(message, SplitWriter.this.mIntervalBetweenTwoPackage);
            } 
          }
          
          public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
            param1Int1 = SplitWriter.this.mTotalNum;
            param1Int2 = SplitWriter.this.mDataQueue.size();
            if (SplitWriter.this.mCallback != null)
              SplitWriter.this.mCallback.onWriteSuccess(param1Int1 - param1Int2, SplitWriter.this.mTotalNum, param1ArrayOfbyte); 
            if (SplitWriter.this.mSendNextWhenLastSuccess) {
              Message message = SplitWriter.this.mHandler.obtainMessage(51);
              SplitWriter.this.mHandler.sendMessageDelayed(message, SplitWriter.this.mIntervalBetweenTwoPackage);
            } 
          }
        }this.mUuid_write);
    if (!this.mSendNextWhenLastSuccess) {
      Message message = this.mHandler.obtainMessage(51);
      this.mHandler.sendMessageDelayed(message, this.mIntervalBetweenTwoPackage);
    } 
  }
  
  public void splitWrite(BleBluetooth paramBleBluetooth, String paramString1, String paramString2, byte[] paramArrayOfbyte, boolean paramBoolean, long paramLong, BleWriteCallback paramBleWriteCallback) {
    this.mBleBluetooth = paramBleBluetooth;
    this.mUuid_service = paramString1;
    this.mUuid_write = paramString2;
    this.mData = paramArrayOfbyte;
    this.mSendNextWhenLastSuccess = paramBoolean;
    this.mIntervalBetweenTwoPackage = paramLong;
    this.mCount = BleManager.getInstance().getSplitWriteNum();
    this.mCallback = paramBleWriteCallback;
    splitWrite();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\bluetooth\SplitWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */