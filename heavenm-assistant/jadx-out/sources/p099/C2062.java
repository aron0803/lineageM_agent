package p099;

/* JADX INFO: renamed from: 㚠.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2062 implements android.hardware.SensorEventListener {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public float f9805;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float f9806;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float f9809;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.hardware.SensorManager f9810;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long f9808 = 0;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p099.C2062.InterfaceC2063 f9807 = null;

    /* JADX INFO: renamed from: 㚠.ᜩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2063 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo4266();
    }

    public C2062(android.content.Context context) {
        this.f9810 = null;
        this.f9810 = (android.hardware.SensorManager) context.getSystemService(p067.C1497.m6528("oDqlQhR0\n", "01/LMXsGmQ86/GZM0Dc4Mn0aTyHmZgLTCdWSoo2z0xE=\n"));
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(android.hardware.SensorEvent sensorEvent) {
        p099.C2062.InterfaceC2063 interfaceC2063;
        int type = sensorEvent.sensor.getType();
        float[] fArr = sensorEvent.values;
        if (type == 1) {
            float f = fArr[0] - this.f9805;
            float f2 = fArr[1] - this.f9806;
            float f3 = fArr[2] - this.f9809;
            if ((java.lang.Math.abs(f) > 14.0f || java.lang.Math.abs(f2) > 14.0f || java.lang.Math.abs(f3) > 14.0f) && java.lang.System.currentTimeMillis() - this.f9808 >= 2500 && (interfaceC2063 = this.f9807) != null) {
                interfaceC2063.mo4266();
                this.f9808 = java.lang.System.currentTimeMillis();
            }
            this.f9805 = fArr[0];
            this.f9806 = fArr[1];
            this.f9809 = fArr[2];
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m7441() {
        android.hardware.SensorManager sensorManager = this.f9810;
        sensorManager.registerListener(this, sensorManager.getDefaultSensor(1), 3);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m7442() {
        this.f9810.unregisterListener(this);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m7443(p099.C2062.InterfaceC2063 interfaceC2063) {
        this.f9807 = interfaceC2063;
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(android.hardware.Sensor sensor, int i) {
    }
}
