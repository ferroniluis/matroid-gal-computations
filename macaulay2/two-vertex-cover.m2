-- Four finite obstructions used in the proof for U_{5,10}.
-- Arithmetic is over ZZ, with 2 and the supported coefficients inverted
-- simultaneously by an equation. See docs/two-vertex-cover.md.
-- Run in a fresh process: M2 --script macaulay2/two-vertex-cover.m2

inside = (P,Q) -> isSubset(set P,set Q);

-- Is the ideal the unit ideal for the nonempty support S on V?
-- H is a graph, represented by a list of pairs P with w_{F,P}=0
-- on every four-set F containing P.
impossible = (V,H,S) -> (
    T := select(subsets(V,3), Q -> any(S, P -> inside(P,Q)));
    R := ZZ[x_0..x_(#S+#T-1)];
    -- x_0 is the inverse variable; normalize the first edge to 1.
    p := P -> if not member(P,S) then 0_R else
         if P==first S then 1_R else x_(position(S,e->e==P));
    m := Q -> if not member(Q,T) then 0_R else x_(#S+position(T,e->e==Q));
    q := Q -> sum(subsets(Q,2), P -> (p(P))^2);
    rel := {1-2*x_0*product(S,p)} | apply(T, Q -> (m(Q))^2-q(Q));
    scan(subsets(V,4), F -> (
        B := select(subsets(F,2), P -> member(P,H) or member(P,S));
        if #B>0 then (
            -- Each forced pair gives an expression for the same s_F.
            ds := apply(B, P -> sum(select(subsets(F,3),
                              Q -> inside(P,Q)),m)-p(P));
            d := first ds;
            rel = rel | {d^2-q(F)} | apply(drop(ds,1),v->v-d))));
    1_R % ideal rel == 0_R);

verifyH = (label,n,H) -> (
    V := toList(0..n-1); E := subsets(V,2); F := subsets(V,4);
    -- On each four-set record all supports not excluded there. Normalization
    -- may be performed independently because the equations are homogeneous.
    tables := apply(F, f -> (
        ef := subsets(f,2); h := select(H, P -> inside(P,f));
        good := select(subsets(ef), S -> #S==0 or not impossible(f,h,S));
        (set ef,set apply(good,set))));
    checked := 0;
    scan(subsets(E), S -> if #S>0 and all(tables,
        g -> member(set S*g#0,g#1)) then (
            checked = checked+1;
            assert impossible(V,H,S)));
    print (label | ": " | toString(2^(#E)-1) | " nonempty supports; " |
           toString checked | " after four-set filtering; all excluded."));

verifyH("K4",4,subsets(toList(0..3),2));
verifyH("C5",5,{{0,1},{1,2},{2,3},{3,4},{0,4}});
verifyH("K3 + K2",5,{{0,1},{0,2},{1,2},{3,4}});
verifyH("3K2",6,{{0,1},{2,3},{4,5}});
print "U(5,10): all four graph obstructions verified."
