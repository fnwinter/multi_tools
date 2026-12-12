package com.liulishuo.okdownload;

import android.os.SystemClock;
import com.liulishuo.okdownload.core.Util;

public class SpeedCalculator {
  long allIncreaseBytes;
  
  long beginTimestamp;
  
  long bytesPerSecond;
  
  long endTimestamp;
  
  long increaseBytes;
  
  long timestamp;
  
  private static String humanReadableSpeed(long paramLong, boolean paramBoolean) {
    return Util.humanReadableBytes(paramLong, paramBoolean) + "/s";
  }
  
  public String averageSpeed() {
    return speedFromBegin();
  }
  
  public void downloading(long paramLong) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield timestamp : J
    //   6: lconst_0
    //   7: lcmp
    //   8: ifne -> 26
    //   11: aload_0
    //   12: invokevirtual nowMillis : ()J
    //   15: lstore_3
    //   16: aload_0
    //   17: lload_3
    //   18: putfield timestamp : J
    //   21: aload_0
    //   22: lload_3
    //   23: putfield beginTimestamp : J
    //   26: aload_0
    //   27: aload_0
    //   28: getfield increaseBytes : J
    //   31: lload_1
    //   32: ladd
    //   33: putfield increaseBytes : J
    //   36: aload_0
    //   37: aload_0
    //   38: getfield allIncreaseBytes : J
    //   41: lload_1
    //   42: ladd
    //   43: putfield allIncreaseBytes : J
    //   46: aload_0
    //   47: monitorexit
    //   48: return
    //   49: astore #5
    //   51: aload_0
    //   52: monitorexit
    //   53: aload #5
    //   55: athrow
    // Exception table:
    //   from	to	target	type
    //   2	26	49	finally
    //   26	46	49	finally
    //   51	53	49	finally
  }
  
  public void endTask() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_0
    //   4: invokevirtual nowMillis : ()J
    //   7: putfield endTimestamp : J
    //   10: aload_0
    //   11: monitorexit
    //   12: return
    //   13: astore_1
    //   14: aload_0
    //   15: monitorexit
    //   16: aload_1
    //   17: athrow
    // Exception table:
    //   from	to	target	type
    //   2	10	13	finally
    //   14	16	13	finally
  }
  
  public void flush() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokevirtual nowMillis : ()J
    //   6: lstore_3
    //   7: aload_0
    //   8: getfield increaseBytes : J
    //   11: lstore #5
    //   13: lconst_1
    //   14: lload_3
    //   15: aload_0
    //   16: getfield timestamp : J
    //   19: lsub
    //   20: invokestatic max : (JJ)J
    //   23: lstore_1
    //   24: aload_0
    //   25: lconst_0
    //   26: putfield increaseBytes : J
    //   29: aload_0
    //   30: lload_3
    //   31: putfield timestamp : J
    //   34: aload_0
    //   35: lload #5
    //   37: l2f
    //   38: lload_1
    //   39: l2f
    //   40: fdiv
    //   41: ldc 1000.0
    //   43: fmul
    //   44: f2l
    //   45: putfield bytesPerSecond : J
    //   48: aload_0
    //   49: monitorexit
    //   50: return
    //   51: astore #7
    //   53: aload_0
    //   54: monitorexit
    //   55: aload #7
    //   57: athrow
    // Exception table:
    //   from	to	target	type
    //   2	48	51	finally
    //   53	55	51	finally
  }
  
  public long getBytesPerSecondAndFlush() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokevirtual nowMillis : ()J
    //   6: aload_0
    //   7: getfield timestamp : J
    //   10: lsub
    //   11: lstore_1
    //   12: lload_1
    //   13: ldc2_w 1000
    //   16: lcmp
    //   17: ifge -> 35
    //   20: aload_0
    //   21: getfield bytesPerSecond : J
    //   24: lstore_3
    //   25: lload_3
    //   26: lconst_0
    //   27: lcmp
    //   28: ifeq -> 35
    //   31: aload_0
    //   32: monitorexit
    //   33: lload_3
    //   34: lreturn
    //   35: aload_0
    //   36: getfield bytesPerSecond : J
    //   39: lstore_3
    //   40: lload_3
    //   41: lconst_0
    //   42: lcmp
    //   43: ifne -> 58
    //   46: lload_1
    //   47: ldc2_w 500
    //   50: lcmp
    //   51: ifge -> 58
    //   54: aload_0
    //   55: monitorexit
    //   56: lconst_0
    //   57: lreturn
    //   58: aload_0
    //   59: invokevirtual getInstantBytesPerSecondAndFlush : ()J
    //   62: lstore_1
    //   63: aload_0
    //   64: monitorexit
    //   65: lload_1
    //   66: lreturn
    //   67: astore #5
    //   69: aload_0
    //   70: monitorexit
    //   71: aload #5
    //   73: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	67	finally
    //   20	25	67	finally
    //   35	40	67	finally
    //   58	63	67	finally
    //   69	71	67	finally
  }
  
  public long getBytesPerSecondFromBegin() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield endTimestamp : J
    //   6: lstore_3
    //   7: lload_3
    //   8: lstore_1
    //   9: lload_3
    //   10: lconst_0
    //   11: lcmp
    //   12: ifne -> 20
    //   15: aload_0
    //   16: invokevirtual nowMillis : ()J
    //   19: lstore_1
    //   20: aload_0
    //   21: getfield allIncreaseBytes : J
    //   24: lstore_3
    //   25: lconst_1
    //   26: lload_1
    //   27: aload_0
    //   28: getfield beginTimestamp : J
    //   31: lsub
    //   32: invokestatic max : (JJ)J
    //   35: lstore_1
    //   36: lload_3
    //   37: l2f
    //   38: lload_1
    //   39: l2f
    //   40: fdiv
    //   41: ldc 1000.0
    //   43: fmul
    //   44: f2l
    //   45: lstore_1
    //   46: aload_0
    //   47: monitorexit
    //   48: lload_1
    //   49: lreturn
    //   50: astore #5
    //   52: aload_0
    //   53: monitorexit
    //   54: aload #5
    //   56: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	50	finally
    //   15	20	50	finally
    //   20	36	50	finally
    //   52	54	50	finally
  }
  
  public long getInstantBytesPerSecondAndFlush() {
    flush();
    return this.bytesPerSecond;
  }
  
  public long getInstantSpeedDurationMillis() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokevirtual nowMillis : ()J
    //   6: lstore_3
    //   7: aload_0
    //   8: getfield timestamp : J
    //   11: lstore_1
    //   12: aload_0
    //   13: monitorexit
    //   14: lload_3
    //   15: lload_1
    //   16: lsub
    //   17: lreturn
    //   18: astore #5
    //   20: aload_0
    //   21: monitorexit
    //   22: aload #5
    //   24: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	18	finally
    //   20	22	18	finally
  }
  
  public String getSpeedWithBinaryAndFlush() {
    return humanReadableSpeed(getInstantBytesPerSecondAndFlush(), false);
  }
  
  public String getSpeedWithSIAndFlush() {
    return humanReadableSpeed(getInstantBytesPerSecondAndFlush(), true);
  }
  
  public String instantSpeed() {
    return getSpeedWithSIAndFlush();
  }
  
  public String lastSpeed() {
    return humanReadableSpeed(this.bytesPerSecond, true);
  }
  
  long nowMillis() {
    return SystemClock.uptimeMillis();
  }
  
  public void reset() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: lconst_0
    //   4: putfield timestamp : J
    //   7: aload_0
    //   8: lconst_0
    //   9: putfield increaseBytes : J
    //   12: aload_0
    //   13: lconst_0
    //   14: putfield bytesPerSecond : J
    //   17: aload_0
    //   18: lconst_0
    //   19: putfield beginTimestamp : J
    //   22: aload_0
    //   23: lconst_0
    //   24: putfield endTimestamp : J
    //   27: aload_0
    //   28: lconst_0
    //   29: putfield allIncreaseBytes : J
    //   32: aload_0
    //   33: monitorexit
    //   34: return
    //   35: astore_1
    //   36: aload_0
    //   37: monitorexit
    //   38: aload_1
    //   39: athrow
    // Exception table:
    //   from	to	target	type
    //   2	32	35	finally
    //   36	38	35	finally
  }
  
  public String speed() {
    return humanReadableSpeed(getBytesPerSecondAndFlush(), true);
  }
  
  public String speedFromBegin() {
    return humanReadableSpeed(getBytesPerSecondFromBegin(), true);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\SpeedCalculator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */