# NSGA-III-UR

**NSGA-III that adapts its reference points only when the Pareto front calls for it.** Code of the paper presented at [ENIAC 2025](https://doi.org/10.5753/eniac.2025.14037), for [PlatEMO](https://github.com/BIMK/PlatEMO) 4.

## The idea

NSGA-III spreads its reference points uniformly. That suits regular fronts, but on irregular ones some points never match a solution. A-NSGA-III adapts the points, which adds complexity where it is not needed. NSGA-III-UR chooses between the two:

1. **Start as NSGA-III.**
2. **Test the front once.** After 20% of the run, a spread index classifies it as regular or irregular.
3. **Regular:** continue as NSGA-III. **Irregular:** add and remove reference points from then on.

In the paper, it outperformed NSGA-III and A-NSGA-III across DTLZ1-7, IDTLZ1-2 and real-world problems.

## Use

Copy the `NSGA-III-UR` folder into `PlatEMO/Algorithms/Multi-objective optimization/` and run:

```matlab
platemo('algorithm',@NSGAIIIUR,'problem',@IDTLZ1,'M',3,'N',91,'maxFE',30000);
```

| Parameter | Default | Meaning |
| --- | --- | --- |
| `start` | 0.2 | Fraction of the run at which the front is tested |

## Files

| File | Role |
| --- | --- |
| `NSGAIIIUR.m` | Main loop and the test of regularity |
| `Adaptive.m` | Adds and removes reference points |
| `EnvironmentalSelection.m` | Selection of NSGA-III |

## Citation

```bibtex
@inproceedings{farias2025nsgaiiiur,
  author    = {Farias, Lucas R. C. and Santos, Abimael J. F. and Nobre, Matheus R. B.},
  title     = {A Non-Dominated Sorting Evolutionary Algorithm Updating When Required},
  booktitle = {Anais do XXII Encontro Nacional de Intelig{\^e}ncia Artificial e Computacional (ENIAC 2025)},
  pages     = {724--735},
  year      = {2025},
  publisher = {SBC},
  doi       = {10.5753/eniac.2025.14037}
}
```

## Related

The test of regularity comes from [MOEA/D-UR](https://github.com/fariaslrc/MOEA-D-UR).

## License

All source files contain code derived from PlatEMO and keep [its terms](LICENSE): free use for research purposes, with acknowledgment of PlatEMO and a reference to Tian et al., "PlatEMO: A MATLAB Platform for Evolutionary Multi-Objective Optimization", *IEEE Computational Intelligence Magazine*, 12(4), 73-87, 2017.
