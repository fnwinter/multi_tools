package com.baidu.trace.a;

import com.baidu.trace.g;
import java.io.IOException;
import java.io.InputStream;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;

public final class l implements b {
  private DatagramSocket a = null;
  
  private DatagramPacket b = null;
  
  private InetAddress c = null;
  
  private int d;
  
  private l(int paramInt) {
    this.d = paramInt;
  }
  
  protected static l a(int paramInt) {
    return new l(paramInt);
  }
  
  public final void a() {
    try {
      this.b = null;
      this.c = null;
      DatagramSocket datagramSocket = this.a;
      if (datagramSocket != null && !datagramSocket.isClosed())
        this.a.close(); 
      return;
    } catch (Exception exception) {
      return;
    } finally {
      this.a = null;
    } 
  }
  
  public final void a(e parame) {
    try {
      DatagramSocket datagramSocket = new DatagramSocket();
      this(this.d);
      this.a = datagramSocket;
      this.c = InetAddress.getByName("gateway.yingyan.baidu.com");
      DatagramPacket datagramPacket = new DatagramPacket();
      this((byte[])null, 0, this.c, 8300);
      this.b = datagramPacket;
      return;
    } catch (IOException iOException) {
      g.a("udp socket connect failed");
      return;
    } 
  }
  
  public final void a(byte[] paramArrayOfbyte) throws IOException {
    DatagramPacket datagramPacket = this.b;
    if (datagramPacket == null) {
      this.b = new DatagramPacket(paramArrayOfbyte, paramArrayOfbyte.length, this.c, 8300);
    } else {
      datagramPacket.setData(paramArrayOfbyte);
      this.b.setLength(paramArrayOfbyte.length);
    } 
    this.a.send(this.b);
  }
  
  public final boolean b() {
    return true;
  }
  
  public final int c() {
    return this.d;
  }
  
  public final InputStream d() throws IOException {
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\l.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */