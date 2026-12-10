package com.reandroid.apkeditor.protect;

import com.reandroid.apkeditor.APKEditor;
import com.reandroid.arsc.ARSCLib;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.chunk.UnknownChunk;
import com.reandroid.arsc.item.ByteArray;
import com.reandroid.arsc.item.FixedLengthString;
import com.reandroid.arsc.item.TypeString;
import java.util.Iterator;
import org.antlr.stringtemplate.language.ASTExpr;

/* loaded from: classes2.dex */
public class TableConfuser extends Confuser {
    public TableConfuser(Protector protector) {
        super(protector, "TableConfuser: ");
    }

    @Override // com.reandroid.apkeditor.protect.Confuser
    public void confuse() {
        logMessage("Confusing ...");
        confuseWithUnknownChunk();
        confuseTypeNames();
    }

    private void confuseWithUnknownChunk() {
        TableBlock tableBlock = getApkModule().getTableBlock();
        UnknownChunk unknownChunk = new UnknownChunk();
        FixedLengthString fixedLengthString = new FixedLengthString(256);
        fixedLengthString.set(APKEditor.getRepo());
        ByteArray extraBytes = unknownChunk.getHeaderBlock().getExtraBytes();
        byte[] bytes = fixedLengthString.getBytes();
        extraBytes.setSize(bytes.length);
        extraBytes.putByteArray(0, bytes);
        fixedLengthString.set(ARSCLib.getRepo());
        ByteArray body = unknownChunk.getBody();
        byte[] bytes2 = fixedLengthString.getBytes();
        body.setSize(bytes2.length);
        body.putByteArray(0, bytes2);
        fixedLengthString.set(ARSCLib.getRepo());
        unknownChunk.refresh();
        tableBlock.getFirstPlaceHolder().setItem(unknownChunk);
        tableBlock.refresh();
    }

    private void confuseTypeNames() {
        if (isKeepAllTypes()) {
            logMessage("Skip type names");
            return;
        }
        logMessage("Type names ...");
        TableBlock tableBlock = getApkModule().getTableBlock();
        Iterator<PackageBlock> it = tableBlock.listPackages().iterator();
        while (it.hasNext()) {
            Iterator<TypeString> it2 = it.next().getTypeStringPool().iterator();
            while (it2.hasNext()) {
                TypeString next = it2.next();
                String str = next.get();
                String replacement = getReplacement(str);
                if (!str.equals(replacement)) {
                    next.set(replacement);
                    logVerbose("'" + str + "' -> '" + next.get() + "'");
                }
            }
        }
        tableBlock.refresh();
    }

    private String getReplacement(String str) {
        if (!isKeepType(str)) {
            String str2 = ASTExpr.DEFAULT_ATTRIBUTE_NAME_DEPRECATED;
            if (ASTExpr.DEFAULT_ATTRIBUTE_NAME_DEPRECATED.equals(str)) {
                str2 = "style";
            } else if ("style".equals(str)) {
                str2 = "plurals";
            } else if (!"id".equals(str)) {
                str2 = "mipmap".equals(str) ? "id" : str;
            }
            if (!isKeepType(str2)) {
                return str2;
            }
        }
        return str;
    }
}
