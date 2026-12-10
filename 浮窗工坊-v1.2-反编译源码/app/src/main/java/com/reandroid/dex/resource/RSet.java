package com.reandroid.dex.resource;

import com.reandroid.apk.XmlHelper;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.UniqueIterator;
import com.reandroid.xml.XMLFactory;
import java.io.IOException;
import java.io.StringWriter;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class RSet implements Iterable<C1126R> {
    private final ArrayCollection<C1126R> rList = new ArrayCollection<>();

    @Override // java.lang.Iterable
    public Iterator<C1126R> iterator() {
        return getRList().iterator();
    }

    public void clear() {
        getRList().clear();
    }

    public int size() {
        return getRList().size();
    }

    public List<DeclareStyleable> listDeclareStyleables(TableBlock tableBlock) {
        ArrayCollection arrayCollection = new ArrayCollection();
        arrayCollection.addAll(getDeclareStyleables(tableBlock));
        arrayCollection.sort(CompareUtil.getComparableComparator());
        return arrayCollection;
    }

    public Iterator<DeclareStyleable> getDeclareStyleables(final TableBlock tableBlock) {
        return ComputeIterator.m186of(getRDeclareStyleables(), new Function() { // from class: com.reandroid.dex.resource.RSet$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                DeclareStyleable declareStyleable;
                declareStyleable = ((RDeclareStyleable) obj).toDeclareStyleable(TableBlock.this);
                return declareStyleable;
            }
        });
    }

    public Iterator<RDeclareStyleable> getRDeclareStyleables() {
        return new UniqueIterator(new IterableIterator<C1126R, RDeclareStyleable>(iterator()) { // from class: com.reandroid.dex.resource.RSet.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<RDeclareStyleable> iterator(C1126R c1126r) {
                return c1126r.getRDeclareStyleables();
            }
        });
    }

    private ArrayCollection<C1126R> getRList() {
        return this.rList;
    }

    public void load(DexClassRepository dexClassRepository) {
        this.rList.addAll(C1126R.findAll(dexClassRepository));
    }

    public String toXml(TableBlock tableBlock) throws IOException {
        StringWriter stringWriter = new StringWriter();
        XmlSerializer newSerializer = XMLFactory.newSerializer(stringWriter);
        serialize(tableBlock, newSerializer);
        newSerializer.flush();
        stringWriter.close();
        return stringWriter.toString();
    }

    public void serialize(TableBlock tableBlock, XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.startDocument("utf8", null);
        XmlHelper.setIndent(xmlSerializer, true);
        xmlSerializer.startTag(null, XmlHelper.RESOURCES_TAG);
        Iterator<DeclareStyleable> it = listDeclareStyleables(tableBlock).iterator();
        while (it.hasNext()) {
            it.next().serialize(xmlSerializer);
        }
        XmlHelper.setIndent(xmlSerializer, true);
        xmlSerializer.endTag(null, XmlHelper.RESOURCES_TAG);
        xmlSerializer.endDocument();
    }

    public static List<DeclareStyleable> readStyleables(DexClassRepository dexClassRepository, TableBlock tableBlock) {
        RSet rSet = new RSet();
        rSet.load(dexClassRepository);
        return rSet.listDeclareStyleables(tableBlock);
    }
}
