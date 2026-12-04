-- U_{5,6}: a flag and complete building set with a non-Koszul Chow ring.
-- Run in a fresh process: M2 --script macaulay2/non-koszul.m2

R = QQ[x_0..x_8];
G = apply({{1,2},{3,4},{5,6},{1,2,3},{1,2,4},{3,4,5},
           {1,2,3,4},{3,4,5,6},{1,2,3,4,5,6}}, set);
B = join(apply(6, j -> set{j+1}), G);

-- A set of size at least five spans U_{5,6}; its closure is the top flat.
built = F -> (#F >= 5 or member(F,B));
inc = (F,H) -> (not isSubset(F,H) and not isSubset(H,F));
assert all(subsets(B,2), p -> #(p#0*p#1)==0 or built(p#0+p#1))
assert all(B, F -> all(1..#F, k -> built(set take(sort toList F,k))))

-- Test incomparable, pairwise nested members. Without a four-clique,
-- a minimal nonface of size greater than two could only be a triple.
cliques = k -> select(subsets(B,k), s -> all(subsets(s,2),
    p -> inc(p#0,p#1) and not built(p#0+p#1)));
assert (#cliques(4)==0 and all(cliques(3), s -> not built(s#0+s#1+s#2)))

-- X lists the images of the six atoms (in natural order), then the
-- nine nonatoms (in the displayed order of G). Flagness permits pairs only.
X = join(apply(6, j -> -sum(9, k ->
    if member(j+1,G#k) then x_k else 0_R)), flatten entries vars R);
bad = select(subsets(toList(0..14),2), p -> (
    F := B#(p#0); H := B#(p#1); inc(F,H) and built(F+H)));
A = R/ideal apply(bad, p -> X#(p#0)*X#(p#1));

-- Resolve the residue field *over A*, counting degree-four generators
-- in homological degree three of its minimal free resolution.
C = res(coker vars A, LengthLimit => 3);
beta34 = #select(degrees(C_3), D -> D == {4});
assert (beta34 == 1)
print ("U(5,6): dim_Q Tor_3(Q,Q)_4 = " | toString beta34)
