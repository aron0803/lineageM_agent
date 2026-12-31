package com.lineagem.botv3.verification;

/* JADX INFO: loaded from: classes.dex */
public class Verify {
    static {
        java.lang.System.loadLibrary(p067.C1497.m6528("H7ttU7pp\n", "d94BI98bmER5ibG0OJv7lJVpS25vlaTXV+EZCocgJWU=\n"));
    }

    private static native java.lang.String getBackup(java.lang.String str, java.lang.String str2);

    private static native java.lang.String postBackup(java.lang.String str, java.lang.String str2, java.lang.String str3);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static com.lineagem.botv3.verification.BackupResult m4274(java.lang.String str) {
        java.lang.String backup = getBackup(str, p067.C1497.m6528("aOcVqXmC69v1R6l9ae8=\n", "Wtcnn0iw2+LHdplIWNzBV1jNYRfEvxYK9oYlYvdY3YI=\n"));
        if (backup == null || backup.isEmpty()) {
            return com.lineagem.botv3.verification.BackupResult.emptyResponse();
        }
        com.lineagem.botv3.verification.BackupResult backupResult = (com.lineagem.botv3.verification.BackupResult) p086.C1742.m7105(backup, com.lineagem.botv3.verification.BackupResult.class);
        return backupResult != null ? backupResult : com.lineagem.botv3.verification.BackupResult.emptyResponse();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static com.lineagem.botv3.verification.BackupResult m4275(java.lang.String str, java.lang.String str2) {
        java.lang.String strPostBackup = postBackup(str, str2, p067.C1497.m6528("l2T6OG1YK8ZfPjJdUZE=\n", "pVTIDlxqG/9tDwJoYKLSy17xUaxwoMyKRP3wm4RjsBA=\n"));
        if (strPostBackup == null || strPostBackup.isEmpty()) {
            return com.lineagem.botv3.verification.BackupResult.emptyResponse();
        }
        com.lineagem.botv3.verification.BackupResult backupResult = (com.lineagem.botv3.verification.BackupResult) p086.C1742.m7105(strPostBackup, com.lineagem.botv3.verification.BackupResult.class);
        return backupResult != null ? backupResult : com.lineagem.botv3.verification.BackupResult.emptyResponse();
    }
}
