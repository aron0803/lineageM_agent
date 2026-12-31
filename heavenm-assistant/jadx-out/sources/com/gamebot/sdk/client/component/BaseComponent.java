package com.gamebot.sdk.client.component;

/* JADX INFO: loaded from: classes.dex */
public class BaseComponent<T extends com.gamebot.sdk.listener.BaseScriptThreadListener> {
    protected T mListener;

    public BaseComponent(T t) {
        this.mListener = t;
    }

    public void delay(int i) {
        try {
            java.lang.Thread.sleep(i);
        } catch (java.lang.InterruptedException e) {
            e.printStackTrace();
        }
    }

    public boolean isInterrupted() {
        return this.mListener.isInterrupted();
    }

    public java.lang.String sendRequest(java.lang.Object obj) {
        java.lang.String strM7106 = p086.C1742.m7106(obj);
        java.nio.channels.SocketChannel channel = this.mListener.getChannel();
        java.nio.channels.Selector selector = this.mListener.getSelector();
        if (channel != null && selector != null) {
            try {
                channel.write(java.nio.ByteBuffer.wrap((strM7106 + "--end--").getBytes()));
                channel.register(selector, 1);
                selector.select();
                java.lang.StringBuilder sb = new java.lang.StringBuilder();
                java.nio.ByteBuffer byteBufferAllocate = java.nio.ByteBuffer.allocate(10240);
                long jCurrentTimeMillis = java.lang.System.currentTimeMillis();
                do {
                    int i = channel.read(byteBufferAllocate);
                    if (i <= 0) {
                        if (i != -1) {
                            break;
                        }
                        break;
                    }
                    sb.append(new java.lang.String(byteBufferAllocate.array(), 0, i, "UTF-8"));
                    if (sb.indexOf("--end--") >= 0) {
                        return sb.substring(0, sb.indexOf("--end--"));
                    }
                } while (java.lang.System.currentTimeMillis() - jCurrentTimeMillis < 5000);
            } catch (java.io.IOException e) {
                e.printStackTrace();
            }
        }
        return "";
    }
}
