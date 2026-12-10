package org.p017jf.util.jcommander;

import com.beust.jcommander.JCommander;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import org.p017jf.util.ConsoleUtil;
import org.p017jf.util.collection.Iterables;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public abstract class Command {
    protected final List<JCommander> commandAncestors;

    public abstract void run();

    protected void setupCommand(JCommander jCommander) {
    }

    public Command(List<JCommander> list) {
        this.commandAncestors = list;
    }

    public void usage() {
        System.out.println(new HelpFormatter().width(ConsoleUtil.getConsoleWidth()).format(getCommandHierarchy()));
    }

    protected JCommander getJCommander() {
        return ((JCommander) Iterables.getLast(this.commandAncestors)).getCommands().get(((ExtendedParameters) getClass().getAnnotation(ExtendedParameters.class)).commandName());
    }

    public List<JCommander> getCommandHierarchy() {
        ArrayList newArrayList = ListUtil.newArrayList((Collection) this.commandAncestors);
        newArrayList.add(getJCommander());
        return newArrayList;
    }
}
