package com.reandroid.apkeditor.protect;

import com.reandroid.apk.ResFile;
import com.reandroid.apk.UncompressedFiles;
import com.reandroid.apkeditor.utils.CyclicIterator;
import com.reandroid.archive.Archive;

/* loaded from: classes2.dex */
public class DirectoryConfuser extends Confuser {
    private final CyclicIterator<String> namesIterator;

    public DirectoryConfuser(Protector protector) {
        super(protector, "DirectoryConfuser: ");
        this.namesIterator = new CyclicIterator<>(protector.getOptions().loadDirectoryNameDictionary());
    }

    @Override // com.reandroid.apkeditor.protect.Confuser
    public void confuse() {
        logMessage("Confusing ...");
        UncompressedFiles uncompressedFiles = getApkModule().getUncompressedFiles();
        for (ResFile resFile : getApkModule().listResFiles()) {
            int method = resFile.getInputSource().getMethod();
            String generateNewPath = generateNewPath(resFile);
            if (generateNewPath != null) {
                String filePath = resFile.getFilePath();
                if (method == Archive.STORED) {
                    uncompressedFiles.replacePath(filePath, generateNewPath);
                }
                resFile.setFilePath(generateNewPath);
                onPathChanged(filePath, generateNewPath);
            }
        }
    }

    private String generateNewPath(ResFile resFile) {
        if (isKeepType(resFile.pickOne().getTypeName())) {
            return null;
        }
        return generateNewPath(resFile.getFilePath());
    }

    private String generateNewPath(String str) {
        CyclicIterator<String> cyclicIterator = this.namesIterator;
        cyclicIterator.resetCycleCount();
        while (cyclicIterator.getCycleCount() == 0) {
            String replaceDirectory = replaceDirectory(str, cyclicIterator.next());
            if (!containsFilePath(replaceDirectory)) {
                return replaceDirectory;
            }
        }
        return null;
    }

    private static String replaceDirectory(String str, String str2) {
        int lastIndexOf = str.lastIndexOf(47);
        if (lastIndexOf < 0) {
            lastIndexOf = 0;
        } else {
            int i = lastIndexOf + 1;
            if (i != str.length()) {
                lastIndexOf = i;
            }
        }
        String substring = str.substring(lastIndexOf);
        if (str2.length() != 0) {
            str2 = str2 + "/";
        }
        return str2 + substring;
    }
}
