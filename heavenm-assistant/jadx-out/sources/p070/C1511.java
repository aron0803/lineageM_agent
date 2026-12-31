package p070;

/* JADX INFO: renamed from: Ὗ.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1511 extends p070.AbstractC1565 {

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public int f8088;

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public java.util.ArrayList<p070.AbstractC1565> f8085 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public boolean f8086 = true;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public boolean f8087 = false;

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public int f8084 = 0;

    /* JADX INFO: renamed from: Ὗ.ܓ$ᡋ, reason: contains not printable characters */
    public static class C1512 extends p070.C1575 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p070.C1511 f8089;

        public C1512(p070.C1511 c1511) {
            this.f8089 = c1511;
        }

        @Override // p070.C1575, p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo6620(p070.AbstractC1565 abstractC1565) {
            p070.C1511 c1511 = this.f8089;
            if (c1511.f8087) {
                return;
            }
            c1511.m6727();
            this.f8089.f8087 = true;
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            p070.C1511 c1511 = this.f8089;
            int i = c1511.f8088 - 1;
            c1511.f8088 = i;
            if (i == 0) {
                c1511.f8087 = false;
                c1511.m6734();
            }
            abstractC1565.mo6591(this);
        }
    }

    /* JADX INFO: renamed from: Ὗ.ܓ$Ⲩ, reason: contains not printable characters */
    public class C1513 extends p070.C1575 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p070.AbstractC1565 f8091;

        public C1513(p070.AbstractC1565 abstractC1565) {
            this.f8091 = abstractC1565;
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌 */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            this.f8091.mo6588();
            abstractC1565.mo6591(this);
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void mo6588() {
        if (this.f8085.isEmpty()) {
            m6727();
            m6734();
            return;
        }
        m6608();
        int i = 0;
        if (this.f8086) {
            java.util.ArrayList<p070.AbstractC1565> arrayList = this.f8085;
            int size = arrayList.size();
            while (i < size) {
                p070.AbstractC1565 abstractC1565 = arrayList.get(i);
                i++;
                abstractC1565.mo6588();
            }
            return;
        }
        for (int i2 = 1; i2 < this.f8085.size(); i2++) {
            this.f8085.get(i2 - 1).mo6605(new p070.C1511.C1513(this.f8085.get(i2)));
        }
        p070.AbstractC1565 abstractC1566 = this.f8085.get(0);
        if (abstractC1566 != null) {
            abstractC1566.mo6588();
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p070.C1511 mo6591(p070.AbstractC1565.InterfaceC1568 interfaceC1568) {
        return (p070.C1511) super.mo6591(interfaceC1568);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void mo6590(android.view.ViewGroup viewGroup, p070.C1553 c1553, p070.C1553 c1554, java.util.ArrayList<p070.C1549> arrayList, java.util.ArrayList<p070.C1549> arrayList2) {
        long jM6710 = m6710();
        int size = this.f8085.size();
        for (int i = 0; i < size; i++) {
            p070.AbstractC1565 abstractC1565 = this.f8085.get(i);
            if (jM6710 > 0 && (this.f8086 || i == 0)) {
                long jM6711 = abstractC1565.m6710();
                if (jM6711 > 0) {
                    abstractC1565.mo6603(jM6711 + jM6710);
                } else {
                    abstractC1565.mo6603(jM6710);
                }
            }
            abstractC1565.mo6590(viewGroup, c1553, c1554, arrayList, arrayList2);
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p070.C1511 mo6599(android.view.View view) {
        for (int i = 0; i < this.f8085.size(); i++) {
            this.f8085.get(i).mo6599(view);
        }
        return (p070.C1511) super.mo6599(view);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public void mo6593(android.view.View view) {
        super.mo6593(view);
        int size = this.f8085.size();
        for (int i = 0; i < size; i++) {
            this.f8085.get(i).mo6593(view);
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: མ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p070.C1511 mo6605(p070.AbstractC1565.InterfaceC1568 interfaceC1568) {
        return (p070.C1511) super.mo6605(interfaceC1568);
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public p070.AbstractC1565 m6595(int i) {
        if (i < 0 || i >= this.f8085.size()) {
            return null;
        }
        return this.f8085.get(i);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public void mo6596(p070.AbstractC1524 abstractC1524) {
        super.mo6596(abstractC1524);
        this.f8084 |= 2;
        int size = this.f8085.size();
        for (int i = 0; i < size; i++) {
            this.f8085.get(i).mo6596(abstractC1524);
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public void mo6597(p070.AbstractC1555 abstractC1555) {
        super.mo6597(abstractC1555);
        this.f8084 |= 4;
        if (this.f8085 != null) {
            for (int i = 0; i < this.f8085.size(); i++) {
                this.f8085.get(i).mo6597(abstractC1555);
            }
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p070.AbstractC1565 clone() {
        p070.C1511 c1511 = (p070.C1511) super.clone();
        c1511.f8085 = new java.util.ArrayList<>();
        int size = this.f8085.size();
        for (int i = 0; i < size; i++) {
            c1511.m6618(this.f8085.get(i).clone());
        }
        return c1511;
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public void mo6601(android.view.View view) {
        super.mo6601(view);
        int size = this.f8085.size();
        for (int i = 0; i < size; i++) {
            this.f8085.get(i).mo6601(view);
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p070.C1511 mo6600(long j) {
        java.util.ArrayList<p070.AbstractC1565> arrayList;
        super.mo6600(j);
        if (this.f8209 >= 0 && (arrayList = this.f8085) != null) {
            int size = arrayList.size();
            for (int i = 0; i < size; i++) {
                this.f8085.get(i).mo6600(j);
            }
        }
        return this;
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p070.C1511 mo6603(long j) {
        return (p070.C1511) super.mo6603(j);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public java.lang.String mo6607(java.lang.String str) {
        java.lang.String strMo6607 = super.mo6607(str);
        for (int i = 0; i < this.f8085.size(); i++) {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            sb.append(strMo6607);
            sb.append("\n");
            sb.append(this.f8085.get(i).mo6607(str + "  "));
            strMo6607 = sb.toString();
        }
        return strMo6607;
    }

    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public final void m6608() {
        p070.C1511.C1512 c1512 = new p070.C1511.C1512(this);
        java.util.ArrayList<p070.AbstractC1565> arrayList = this.f8085;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            p070.AbstractC1565 abstractC1565 = arrayList.get(i);
            i++;
            abstractC1565.mo6605(c1512);
        }
        this.f8088 = this.f8085.size();
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public void mo6609(p070.AbstractC1565.AbstractC1571 abstractC1571) {
        super.mo6609(abstractC1571);
        this.f8084 |= 8;
        int size = this.f8085.size();
        for (int i = 0; i < size; i++) {
            this.f8085.get(i).mo6609(abstractC1571);
        }
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public int m6610() {
        return this.f8085.size();
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void mo6611(p070.C1549 c1549) {
        if (m6716(c1549.f8166)) {
            java.util.ArrayList<p070.AbstractC1565> arrayList = this.f8085;
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                p070.AbstractC1565 abstractC1565 = arrayList.get(i);
                i++;
                p070.AbstractC1565 abstractC1566 = abstractC1565;
                if (abstractC1566.m6716(c1549.f8166)) {
                    abstractC1566.mo6611(c1549);
                    c1549.f8167.add(abstractC1566);
                }
            }
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void mo6612(p070.C1549 c1549) {
        if (m6716(c1549.f8166)) {
            java.util.ArrayList<p070.AbstractC1565> arrayList = this.f8085;
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                p070.AbstractC1565 abstractC1565 = arrayList.get(i);
                i++;
                p070.AbstractC1565 abstractC1566 = abstractC1565;
                if (abstractC1566.m6716(c1549.f8166)) {
                    abstractC1566.mo6612(c1549);
                    c1549.f8167.add(abstractC1566);
                }
            }
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p070.C1511 mo6615(android.view.View view) {
        for (int i = 0; i < this.f8085.size(); i++) {
            this.f8085.get(i).mo6615(view);
        }
        return (p070.C1511) super.mo6615(view);
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public p070.C1511 m6614(p070.AbstractC1565 abstractC1565) {
        m6618(abstractC1565);
        long j = this.f8209;
        if (j >= 0) {
            abstractC1565.mo6600(j);
        }
        if ((this.f8084 & 1) != 0) {
            abstractC1565.mo6604(m6728());
        }
        if ((this.f8084 & 2) != 0) {
            m6714();
            abstractC1565.mo6596(null);
        }
        if ((this.f8084 & 4) != 0) {
            abstractC1565.mo6597(m6723());
        }
        if ((this.f8084 & 8) != 0) {
            abstractC1565.mo6609(m6724());
        }
        return this;
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public p070.C1511 m6616(int i) {
        if (i == 0) {
            this.f8086 = true;
            return this;
        }
        if (i == 1) {
            this.f8086 = false;
            return this;
        }
        throw new android.util.AndroidRuntimeException("Invalid parameter for TransitionSet ordering: " + i);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void mo6617(p070.C1549 c1549) {
        super.mo6617(c1549);
        int size = this.f8085.size();
        for (int i = 0; i < size; i++) {
            this.f8085.get(i).mo6617(c1549);
        }
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public final void m6618(p070.AbstractC1565 abstractC1565) {
        this.f8085.add(abstractC1565);
        abstractC1565.f8201 = this;
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p070.C1511 mo6604(android.animation.TimeInterpolator timeInterpolator) {
        this.f8084 |= 1;
        java.util.ArrayList<p070.AbstractC1565> arrayList = this.f8085;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i = 0; i < size; i++) {
                this.f8085.get(i).mo6604(timeInterpolator);
            }
        }
        return (p070.C1511) super.mo6604(timeInterpolator);
    }
}
