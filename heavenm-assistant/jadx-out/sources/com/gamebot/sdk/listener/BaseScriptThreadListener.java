package com.gamebot.sdk.listener;

/* JADX INFO: loaded from: classes.dex */
public interface BaseScriptThreadListener {
    java.nio.channels.SocketChannel getChannel();

    android.content.Context getContext();

    java.nio.channels.Selector getSelector();

    boolean isInterrupted();
}
