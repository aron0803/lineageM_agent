package p113;

/* JADX INFO: renamed from: 㬸.ᐂ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2328 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f10794;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.widget.RemoteViews f10795;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.app.Notification.Builder f10796;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p113.C2333 f10797;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f10799;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.widget.RemoteViews f10801;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.RemoteViews f10802;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.List<android.os.Bundle> f10798 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.os.Bundle f10800 = new android.os.Bundle();

    public C2328(p113.C2333 c2333) {
        int i;
        this.f10797 = c2333;
        this.f10799 = c2333.f10828;
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            p113.C2334.m8496();
            this.f10796 = p113.C2363.m8555(c2333.f10828, c2333.f10822);
        } else {
            this.f10796 = new android.app.Notification.Builder(c2333.f10828);
        }
        android.app.Notification notification = c2333.f10809;
        int i2 = 0;
        this.f10796.setWhen(notification.when).setSmallIcon(notification.icon, notification.iconLevel).setContent(notification.contentView).setTicker(notification.tickerText, c2333.f10818).setVibrate(notification.vibrate).setLights(notification.ledARGB, notification.ledOnMS, notification.ledOffMS).setOngoing((notification.flags & 2) != 0).setOnlyAlertOnce((notification.flags & 8) != 0).setAutoCancel((notification.flags & 16) != 0).setDefaults(notification.defaults).setContentTitle(c2333.f10850).setContentText(c2333.f10826).setContentInfo(c2333.f10837).setContentIntent(c2333.f10835).setDeleteIntent(notification.deleteIntent).setFullScreenIntent(c2333.f10806, (notification.flags & 128) != 0).setLargeIcon(c2333.f10846).setNumber(c2333.f10842).setProgress(c2333.f10829, c2333.f10833, c2333.f10836);
        this.f10796.setSubText(c2333.f10808).setUsesChronometer(c2333.f10816).setPriority(c2333.f10847);
        java.util.ArrayList<p113.C2353> arrayList = c2333.f10820;
        int size = arrayList.size();
        int i3 = 0;
        while (i3 < size) {
            p113.C2353 c2353 = arrayList.get(i3);
            i3++;
            m8481(c2353);
        }
        android.os.Bundle bundle = c2333.f10812;
        if (bundle != null) {
            this.f10800.putAll(bundle);
        }
        int i4 = android.os.Build.VERSION.SDK_INT;
        this.f10801 = c2333.f10832;
        this.f10802 = c2333.f10817;
        this.f10796.setShowWhen(c2333.f10819);
        this.f10796.setLocalOnly(c2333.f10807).setGroup(c2333.f10823).setGroupSummary(c2333.f10827).setSortKey(c2333.f10814);
        this.f10794 = c2333.f10824;
        this.f10796.setCategory(c2333.f10841).setColor(c2333.f10830).setVisibility(c2333.f10843).setPublicVersion(c2333.f10838).setSound(notification.sound, notification.audioAttributes);
        java.util.List listM8476 = i4 < 28 ? m8476(m8477(c2333.f10825), c2333.f10840) : c2333.f10840;
        if (listM8476 != null && !listM8476.isEmpty()) {
            java.util.Iterator it = listM8476.iterator();
            while (it.hasNext()) {
                this.f10796.addPerson((java.lang.String) it.next());
            }
        }
        this.f10795 = c2333.f10834;
        if (c2333.f10839.size() > 0) {
            android.os.Bundle bundle2 = c2333.m8491().getBundle("android.car.EXTENSIONS");
            bundle2 = bundle2 == null ? new android.os.Bundle() : bundle2;
            android.os.Bundle bundle3 = new android.os.Bundle(bundle2);
            android.os.Bundle bundle4 = new android.os.Bundle();
            for (int i5 = 0; i5 < c2333.f10839.size(); i5++) {
                bundle4.putBundle(java.lang.Integer.toString(i5), p113.C2322.m8471(c2333.f10839.get(i5)));
            }
            bundle2.putBundle("invisible_actions", bundle4);
            bundle3.putBundle("invisible_actions", bundle4);
            c2333.m8491().putBundle("android.car.EXTENSIONS", bundle2);
            this.f10800.putBundle("android.car.EXTENSIONS", bundle3);
        }
        int i6 = android.os.Build.VERSION.SDK_INT;
        android.graphics.drawable.Icon icon = c2333.f10821;
        if (icon != null) {
            this.f10796.setSmallIcon(icon);
        }
        this.f10796.setExtras(c2333.f10812).setRemoteInputHistory(c2333.f10811);
        android.widget.RemoteViews remoteViews = c2333.f10832;
        if (remoteViews != null) {
            this.f10796.setCustomContentView(remoteViews);
        }
        android.widget.RemoteViews remoteViews2 = c2333.f10817;
        if (remoteViews2 != null) {
            this.f10796.setCustomBigContentView(remoteViews2);
        }
        android.widget.RemoteViews remoteViews3 = c2333.f10834;
        if (remoteViews3 != null) {
            this.f10796.setCustomHeadsUpContentView(remoteViews3);
        }
        if (i6 >= 26) {
            this.f10796.setBadgeIconType(c2333.f10813).setSettingsText(c2333.f10845).setShortcutId(c2333.f10815).setTimeoutAfter(c2333.f10831).setGroupAlertBehavior(c2333.f10824);
            if (c2333.f10849) {
                this.f10796.setColorized(c2333.f10805);
            }
            if (!android.text.TextUtils.isEmpty(c2333.f10822)) {
                this.f10796.setSound(null).setDefaults(0).setLights(0, 0, 0).setVibrate(null);
            }
        }
        if (i6 >= 28) {
            java.util.ArrayList<p113.C2352> arrayList2 = c2333.f10825;
            int size2 = arrayList2.size();
            while (i2 < size2) {
                p113.C2352 c2352 = arrayList2.get(i2);
                i2++;
                this.f10796.addPerson(c2352.m8529());
            }
        }
        int i7 = android.os.Build.VERSION.SDK_INT;
        if (i7 >= 29) {
            this.f10796.setAllowSystemGeneratedContextualActions(c2333.f10848);
            this.f10796.setBubbleMetadata(p113.C2323.m8472(null));
        }
        if (p129.C2574.m9285() && (i = c2333.f10810) != 0) {
            this.f10796.setForegroundServiceBehavior(i);
        }
        if (c2333.f10844) {
            if (this.f10797.f10827) {
                this.f10794 = 2;
            } else {
                this.f10794 = 1;
            }
            this.f10796.setVibrate(null);
            this.f10796.setSound(null);
            int i8 = notification.defaults & (-4);
            notification.defaults = i8;
            this.f10796.setDefaults(i8);
            if (i7 >= 26) {
                if (android.text.TextUtils.isEmpty(this.f10797.f10823)) {
                    this.f10796.setGroup("silent");
                }
                this.f10796.setGroupAlertBehavior(this.f10794);
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.util.List<java.lang.String> m8476(java.util.List<java.lang.String> list, java.util.List<java.lang.String> list2) {
        if (list == null) {
            return list2;
        }
        if (list2 == null) {
            return list;
        }
        p137.C2604 c2604 = new p137.C2604(list.size() + list2.size());
        c2604.addAll(list);
        c2604.addAll(list2);
        return new java.util.ArrayList(c2604);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.util.List<java.lang.String> m8477(java.util.List<p113.C2352> list) {
        if (list == null) {
            return null;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList(list.size());
        java.util.Iterator<p113.C2352> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().m8534());
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.app.Notification m8478() {
        this.f10797.getClass();
        android.app.Notification notificationM8479 = m8479();
        android.widget.RemoteViews remoteViews = this.f10797.f10832;
        if (remoteViews != null) {
            notificationM8479.contentView = remoteViews;
        }
        return notificationM8479;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.app.Notification m8479() {
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            return this.f10796.build();
        }
        android.app.Notification notificationBuild = this.f10796.build();
        if (this.f10794 != 0) {
            if (notificationBuild.getGroup() != null && (notificationBuild.flags & 512) != 0 && this.f10794 == 2) {
                m8480(notificationBuild);
            }
            if (notificationBuild.getGroup() != null && (notificationBuild.flags & 512) == 0 && this.f10794 == 1) {
                m8480(notificationBuild);
            }
        }
        return notificationBuild;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m8480(android.app.Notification notification) {
        notification.sound = null;
        notification.vibrate = null;
        notification.defaults &= -4;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m8481(p113.C2353 c2353) {
        androidx.core.graphics.drawable.IconCompat iconCompatM8544 = c2353.m8544();
        android.app.Notification.Action.Builder builder = new android.app.Notification.Action.Builder(iconCompatM8544 != null ? iconCompatM8544.m782() : null, c2353.m8537(), c2353.m8542());
        if (c2353.m8545() != null) {
            for (android.app.RemoteInput remoteInput : p113.C2340.m8506(c2353.m8545())) {
                builder.addRemoteInput(remoteInput);
            }
        }
        android.os.Bundle bundle = c2353.m8540() != null ? new android.os.Bundle(c2353.m8540()) : new android.os.Bundle();
        bundle.putBoolean("android.support.allowGeneratedReplies", c2353.m8539());
        int i = android.os.Build.VERSION.SDK_INT;
        builder.setAllowGeneratedReplies(c2353.m8539());
        bundle.putInt("android.support.action.semanticAction", c2353.m8541());
        if (i >= 28) {
            builder.setSemanticAction(c2353.m8541());
        }
        if (i >= 29) {
            builder.setContextual(c2353.m8538());
        }
        bundle.putBoolean("android.support.action.showsUserInterface", c2353.m8543());
        builder.addExtras(bundle);
        this.f10796.addAction(builder.build());
    }
}
