package smp;
import java.nio.file.*;
import java.io.IOException;
import java.util.List;
import net.minecraft.class_2338;

public final class Portals {
    public static final List<class_2338> POINTS=load();
    private static List<class_2338> load(){
        try {
            var rows=Files.readAllLines(Path.of("config/elosia-portals.txt"));
            if(rows.size()!=3) throw new IllegalArgumentException("Expected three portals");
            return rows.stream().map(row->{
                String[] p=row.trim().split("\\s+");
                return new class_2338(Integer.parseInt(p[0]),Integer.parseInt(p[1]),Integer.parseInt(p[2]));
            }).toList();
        } catch(IOException|IllegalArgumentException|IndexOutOfBoundsException ex){
            System.err.println("Elosia targeting disabled: "+ex);
            return List.of();
        }
    }
}
