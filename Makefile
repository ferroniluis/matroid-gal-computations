M2 ?= M2

.PHONY: verify non-koszul two-vertex-cover
verify: non-koszul two-vertex-cover

non-koszul:
	@"$(M2)" --script macaulay2/non-koszul.m2

two-vertex-cover:
	@"$(M2)" --script macaulay2/two-vertex-cover.m2
