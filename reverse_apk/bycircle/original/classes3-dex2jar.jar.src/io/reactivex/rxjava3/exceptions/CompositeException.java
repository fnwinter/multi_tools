package io.reactivex.rxjava3.exceptions;

import java.io.PrintStream;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;

public final class CompositeException extends RuntimeException {
  private static final long serialVersionUID = 3026362227162912146L;
  
  private Throwable cause;
  
  private final List<Throwable> exceptions;
  
  private final String message;
  
  public CompositeException(Iterable<? extends Throwable> paramIterable) {
    LinkedHashSet<Throwable> linkedHashSet = new LinkedHashSet();
    if (paramIterable != null) {
      for (Throwable throwable : paramIterable) {
        if (throwable instanceof CompositeException) {
          linkedHashSet.addAll(((CompositeException)throwable).getExceptions());
          continue;
        } 
        if (throwable != null) {
          linkedHashSet.add(throwable);
          continue;
        } 
        linkedHashSet.add(new NullPointerException("Throwable was null!"));
      } 
    } else {
      linkedHashSet.add(new NullPointerException("errors was null"));
    } 
    if (!linkedHashSet.isEmpty()) {
      paramIterable = Collections.unmodifiableList(new ArrayList<>(linkedHashSet));
      this.exceptions = (List)paramIterable;
      this.message = paramIterable.size() + " exceptions occurred. ";
      return;
    } 
    throw new IllegalArgumentException("errors is empty");
  }
  
  public CompositeException(Throwable... paramVarArgs) {
    // Byte code:
    //   0: aload_1
    //   1: ifnonnull -> 20
    //   4: new java/lang/NullPointerException
    //   7: dup
    //   8: ldc 'exceptions was null'
    //   10: invokespecial <init> : (Ljava/lang/String;)V
    //   13: invokestatic singletonList : (Ljava/lang/Object;)Ljava/util/List;
    //   16: astore_1
    //   17: goto -> 25
    //   20: aload_1
    //   21: invokestatic asList : ([Ljava/lang/Object;)Ljava/util/List;
    //   24: astore_1
    //   25: aload_0
    //   26: aload_1
    //   27: invokespecial <init> : (Ljava/lang/Iterable;)V
    //   30: return
  }
  
  private void appendStackTrace(StringBuilder paramStringBuilder, Throwable paramThrowable, String paramString) {
    paramStringBuilder.append(paramString).append(paramThrowable).append('\n');
    for (StackTraceElement stackTraceElement : paramThrowable.getStackTrace())
      paramStringBuilder.append("\t\tat ").append(stackTraceElement).append('\n'); 
    if (paramThrowable.getCause() != null) {
      paramStringBuilder.append("\tCaused by: ");
      appendStackTrace(paramStringBuilder, paramThrowable.getCause(), "");
    } 
  }
  
  private void printStackTrace(PrintStreamOrWriter paramPrintStreamOrWriter) {
    StringBuilder stringBuilder = new StringBuilder(128);
    stringBuilder.append(this).append('\n');
    for (StackTraceElement stackTraceElement : getStackTrace())
      stringBuilder.append("\tat ").append(stackTraceElement).append('\n'); 
    Iterator<Throwable> iterator = this.exceptions.iterator();
    for (byte b = 1; iterator.hasNext(); b++) {
      Throwable throwable = iterator.next();
      stringBuilder.append("  ComposedException ").append(b).append(" :\n");
      appendStackTrace(stringBuilder, throwable, "\t");
    } 
    paramPrintStreamOrWriter.println(stringBuilder.toString());
  }
  
  public Throwable getCause() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield cause : Ljava/lang/Throwable;
    //   6: ifnonnull -> 514
    //   9: ldc 'line.separator'
    //   11: invokestatic getProperty : (Ljava/lang/String;)Ljava/lang/String;
    //   14: astore #7
    //   16: aload_0
    //   17: getfield exceptions : Ljava/util/List;
    //   20: invokeinterface size : ()I
    //   25: iconst_1
    //   26: if_icmple -> 497
    //   29: new java/util/IdentityHashMap
    //   32: astore #8
    //   34: aload #8
    //   36: invokespecial <init> : ()V
    //   39: new java/lang/StringBuilder
    //   42: astore #6
    //   44: aload #6
    //   46: invokespecial <init> : ()V
    //   49: aload #6
    //   51: ldc 'Multiple exceptions ('
    //   53: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   56: aload_0
    //   57: getfield exceptions : Ljava/util/List;
    //   60: invokeinterface size : ()I
    //   65: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   68: ldc ')'
    //   70: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   73: aload #7
    //   75: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   78: pop
    //   79: aload_0
    //   80: getfield exceptions : Ljava/util/List;
    //   83: invokeinterface iterator : ()Ljava/util/Iterator;
    //   88: astore #9
    //   90: aload #9
    //   92: invokeinterface hasNext : ()Z
    //   97: ifeq -> 470
    //   100: aload #9
    //   102: invokeinterface next : ()Ljava/lang/Object;
    //   107: checkcast java/lang/Throwable
    //   110: astore #5
    //   112: iconst_0
    //   113: istore_1
    //   114: aload #5
    //   116: ifnull -> 90
    //   119: iconst_0
    //   120: istore_2
    //   121: iload_2
    //   122: iload_1
    //   123: if_icmpge -> 140
    //   126: aload #6
    //   128: ldc '  '
    //   130: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   133: pop
    //   134: iinc #2, 1
    //   137: goto -> 121
    //   140: aload #6
    //   142: ldc '|-- '
    //   144: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   147: pop
    //   148: aload #6
    //   150: aload #5
    //   152: invokevirtual getClass : ()Ljava/lang/Class;
    //   155: invokevirtual getCanonicalName : ()Ljava/lang/String;
    //   158: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   161: ldc ': '
    //   163: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   166: pop
    //   167: aload #5
    //   169: invokevirtual getMessage : ()Ljava/lang/String;
    //   172: astore #10
    //   174: aload #10
    //   176: ifnull -> 267
    //   179: aload #10
    //   181: aload #7
    //   183: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   186: ifeq -> 267
    //   189: aload #6
    //   191: aload #7
    //   193: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   196: pop
    //   197: aload #10
    //   199: aload #7
    //   201: invokevirtual split : (Ljava/lang/String;)[Ljava/lang/String;
    //   204: astore #11
    //   206: aload #11
    //   208: arraylength
    //   209: istore #4
    //   211: iconst_0
    //   212: istore_2
    //   213: iload_2
    //   214: iload #4
    //   216: if_icmpge -> 283
    //   219: aload #11
    //   221: iload_2
    //   222: aaload
    //   223: astore #10
    //   225: iconst_0
    //   226: istore_3
    //   227: iload_3
    //   228: iload_1
    //   229: iconst_2
    //   230: iadd
    //   231: if_icmpge -> 248
    //   234: aload #6
    //   236: ldc '  '
    //   238: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   241: pop
    //   242: iinc #3, 1
    //   245: goto -> 227
    //   248: aload #6
    //   250: aload #10
    //   252: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   255: aload #7
    //   257: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   260: pop
    //   261: iinc #2, 1
    //   264: goto -> 213
    //   267: aload #6
    //   269: aload #10
    //   271: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   274: pop
    //   275: aload #6
    //   277: aload #7
    //   279: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   282: pop
    //   283: iconst_0
    //   284: istore_2
    //   285: iload_1
    //   286: iconst_2
    //   287: iadd
    //   288: istore_3
    //   289: iload_2
    //   290: iload_3
    //   291: if_icmpge -> 308
    //   294: aload #6
    //   296: ldc '  '
    //   298: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   301: pop
    //   302: iinc #2, 1
    //   305: goto -> 285
    //   308: aload #5
    //   310: invokevirtual getStackTrace : ()[Ljava/lang/StackTraceElement;
    //   313: astore #10
    //   315: aload #10
    //   317: arraylength
    //   318: ifle -> 341
    //   321: aload #6
    //   323: ldc 'at '
    //   325: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   328: aload #10
    //   330: iconst_0
    //   331: aaload
    //   332: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   335: aload #7
    //   337: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   340: pop
    //   341: aload #8
    //   343: aload #5
    //   345: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   350: ifne -> 380
    //   353: aload #8
    //   355: aload #5
    //   357: iconst_1
    //   358: invokestatic valueOf : (Z)Ljava/lang/Boolean;
    //   361: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   366: pop
    //   367: aload #5
    //   369: invokevirtual getCause : ()Ljava/lang/Throwable;
    //   372: astore #5
    //   374: iinc #1, 1
    //   377: goto -> 114
    //   380: aload #5
    //   382: invokevirtual getCause : ()Ljava/lang/Throwable;
    //   385: astore #5
    //   387: aload #5
    //   389: ifnull -> 90
    //   392: iconst_0
    //   393: istore_1
    //   394: iload_1
    //   395: iload_3
    //   396: if_icmpge -> 413
    //   399: aload #6
    //   401: ldc '  '
    //   403: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   406: pop
    //   407: iinc #1, 1
    //   410: goto -> 394
    //   413: aload #6
    //   415: ldc '|-- '
    //   417: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   420: pop
    //   421: aload #6
    //   423: ldc '(cause not expanded again) '
    //   425: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   428: pop
    //   429: aload #6
    //   431: aload #5
    //   433: invokevirtual getClass : ()Ljava/lang/Class;
    //   436: invokevirtual getCanonicalName : ()Ljava/lang/String;
    //   439: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   442: ldc ': '
    //   444: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   447: pop
    //   448: aload #6
    //   450: aload #5
    //   452: invokevirtual getMessage : ()Ljava/lang/String;
    //   455: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   458: pop
    //   459: aload #6
    //   461: aload #7
    //   463: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   466: pop
    //   467: goto -> 90
    //   470: new io/reactivex/rxjava3/exceptions/CompositeException$ExceptionOverview
    //   473: astore #5
    //   475: aload #5
    //   477: aload #6
    //   479: invokevirtual toString : ()Ljava/lang/String;
    //   482: invokevirtual trim : ()Ljava/lang/String;
    //   485: invokespecial <init> : (Ljava/lang/String;)V
    //   488: aload_0
    //   489: aload #5
    //   491: putfield cause : Ljava/lang/Throwable;
    //   494: goto -> 514
    //   497: aload_0
    //   498: aload_0
    //   499: getfield exceptions : Ljava/util/List;
    //   502: iconst_0
    //   503: invokeinterface get : (I)Ljava/lang/Object;
    //   508: checkcast java/lang/Throwable
    //   511: putfield cause : Ljava/lang/Throwable;
    //   514: aload_0
    //   515: getfield cause : Ljava/lang/Throwable;
    //   518: astore #5
    //   520: aload_0
    //   521: monitorexit
    //   522: aload #5
    //   524: areturn
    //   525: astore #5
    //   527: aload_0
    //   528: monitorexit
    //   529: aload #5
    //   531: athrow
    // Exception table:
    //   from	to	target	type
    //   2	90	525	finally
    //   90	112	525	finally
    //   126	134	525	finally
    //   140	174	525	finally
    //   179	211	525	finally
    //   234	242	525	finally
    //   248	261	525	finally
    //   267	283	525	finally
    //   294	302	525	finally
    //   308	341	525	finally
    //   341	374	525	finally
    //   380	387	525	finally
    //   399	407	525	finally
    //   413	467	525	finally
    //   470	494	525	finally
    //   497	514	525	finally
    //   514	520	525	finally
    //   527	529	525	finally
  }
  
  public List<Throwable> getExceptions() {
    return this.exceptions;
  }
  
  public String getMessage() {
    return this.message;
  }
  
  public void printStackTrace() {
    printStackTrace(System.err);
  }
  
  public void printStackTrace(PrintStream paramPrintStream) {
    printStackTrace(new WrappedPrintStream(paramPrintStream));
  }
  
  public void printStackTrace(PrintWriter paramPrintWriter) {
    printStackTrace(new WrappedPrintWriter(paramPrintWriter));
  }
  
  public int size() {
    return this.exceptions.size();
  }
  
  static final class ExceptionOverview extends RuntimeException {
    private static final long serialVersionUID = 3875212506787802066L;
    
    ExceptionOverview(String param1String) {
      super(param1String);
    }
    
    public Throwable fillInStackTrace() {
      /* monitor enter ThisExpression{InnerObjectType{ObjectType{io/reactivex/rxjava3/exceptions/CompositeException}.Lio/reactivex/rxjava3/exceptions/CompositeException$ExceptionOverview;}} */
      /* monitor exit ThisExpression{InnerObjectType{ObjectType{io/reactivex/rxjava3/exceptions/CompositeException}.Lio/reactivex/rxjava3/exceptions/CompositeException$ExceptionOverview;}} */
      return this;
    }
  }
  
  static abstract class PrintStreamOrWriter {
    abstract void println(Object param1Object);
  }
  
  static final class WrappedPrintStream extends PrintStreamOrWriter {
    private final PrintStream printStream;
    
    WrappedPrintStream(PrintStream param1PrintStream) {
      this.printStream = param1PrintStream;
    }
    
    void println(Object param1Object) {
      this.printStream.println(param1Object);
    }
  }
  
  static final class WrappedPrintWriter extends PrintStreamOrWriter {
    private final PrintWriter printWriter;
    
    WrappedPrintWriter(PrintWriter param1PrintWriter) {
      this.printWriter = param1PrintWriter;
    }
    
    void println(Object param1Object) {
      this.printWriter.println(param1Object);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\exceptions\CompositeException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */