# Matroid analogues of Gal's conjecture

Macaulay2 computations accompanying the [paper by Basile Coron, Luis Ferroni and Shiyue Li](https://arxiv.org/abs/2604.04550). The two scripts verify the finite calculations in its section on quadraticity and Koszulity. The notes explain how to deduce the statements over fields other than the one used in a computation.

| Result | Computation | Explanation |
| --- | --- | --- |
| A flag and complete building set on $U_{5,6}$ has a non-Koszul Chow ring over every field. | [Minimal resolution of the residue field](macaulay2/non-koszul.m2) | [The presentation and the passage from $\mathbb Q$ to arbitrary fields](docs/non-koszul.md) |
| The maximal building set on $U_{5,10}$ has no quadratic Gröbner basis in any degree-one coordinates in characteristic different from two. | [Four graph obstructions](macaulay2/two-vertex-cover.m2) | [The two-vertex cover argument](docs/two-vertex-cover.md) |

## Reproduce the calculations

With [Macaulay2](https://macaulay2.com/) and GNU Make installed, run the following command from the root of the repository:

```sh
make verify
```

Alternatively, run either script directly in a fresh process:

```sh
M2 --script macaulay2/non-koszul.m2
M2 --script macaulay2/two-vertex-cover.m2
```

Tested with Macaulay2 **1.24.11**. There are no input files, random seeds or optional Macaulay2 packages. If the executable is not on your path, use `make verify M2=/path/to/M2`. The [GitHub Actions workflow](.github/workflows/verify.yml) runs the same command with the Debian 13 package.

### Expected output

```text
U(5,6): dim_Q Tor_3(Q,Q)_4 = 1
K4: 63 nonempty supports; 0 after four-set filtering; all excluded.
C5: 1023 nonempty supports; 5 after four-set filtering; all excluded.
K3 + K2: 1023 nonempty supports; 7 after four-set filtering; all excluded.
3K2: 32767 nonempty supports; 15 after four-set filtering; all excluded.
U(5,10): all four graph obstructions verified.
```

Each script checks its conclusion with assertions. In the first line the dimension is **exactly one over $\mathbb Q$** and **at least one** over every field. In the second calculation, each remaining support is excluded by a unit-ideal test over $\mathbb Z$ with $2$ inverted. It does not test a sample of primes and gives no conclusion in characteristic two.

## Citation

For the mathematical results, cite Coron, Ferroni and Li, *Matroid analogues of Gal's conjecture*, [arXiv:2604.04550](https://arxiv.org/abs/2604.04550). For a specific computation, also cite the version of these scripts used. Machine-readable software citation information is in [CITATION.cff](CITATION.cff).
