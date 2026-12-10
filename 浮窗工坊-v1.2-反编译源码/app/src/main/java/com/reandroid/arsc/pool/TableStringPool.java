package com.reandroid.arsc.pool;

import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.chunk.UnknownChunk;
import com.reandroid.arsc.header.TableHeader;
import com.reandroid.arsc.item.StringCreator;
import com.reandroid.arsc.item.StringItem;
import com.reandroid.arsc.item.TableString;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.xml.StyleDocument;
import java.io.IOException;
import java.io.InputStream;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public class TableStringPool extends StringPool<TableString> {
    public TableStringPool(boolean z) {
        super(z, new StringCreator() { // from class: com.reandroid.arsc.pool.TableStringPool$$ExternalSyntheticLambda0
            @Override // com.reandroid.arsc.item.StringCreator
            public final StringItem newInstance(boolean z2) {
                return new TableString(z2);
            }
        });
    }

    public TableString getOrCreateStyled(String str) throws IOException, XmlPullParserException {
        return getOrCreate(StyleDocument.parseStyledString(str));
    }

    public TableString getOrCreate(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        return getOrCreate(StyleDocument.parseNext(xmlPullParser));
    }

    @Override // com.reandroid.arsc.pool.StringPool
    void linkStrings() {
        super.linkStrings();
        TableBlock tableBlock = (TableBlock) getParentInstance(TableBlock.class);
        if (tableBlock != null) {
            tableBlock.linkTableStringsInternal(this);
        }
    }

    public static TableStringPool readFromTable(InputStream inputStream) throws IOException {
        TableHeader tableHeader = new TableHeader();
        tableHeader.readBytes(inputStream);
        if (tableHeader.getChunkType() != ChunkType.TABLE) {
            throw new IOException("Not TableBlock: " + tableHeader);
        }
        UnknownChunk unknownChunk = new UnknownChunk();
        unknownChunk.readBytes(inputStream);
        if (unknownChunk.getHeaderBlock().getChunkType() != ChunkType.STRING) {
            throw new IOException("Not StringPool chunk: " + unknownChunk);
        }
        BlockReader blockReader = new BlockReader(unknownChunk.getBytes());
        TableStringPool tableStringPool = new TableStringPool(true);
        tableStringPool.readBytes(blockReader);
        blockReader.close();
        return tableStringPool;
    }
}
