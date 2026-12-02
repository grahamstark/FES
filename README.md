# FES

Pluto notebooks for analysing Scottish budget changes with ScotBen
([ScottishTaxBenefitModel](https://github.com/grahamstark/ScottishTaxBenefitModel.jl), branch `claude-dev`)
and [MicroVisualisations](https://github.com/grahamstark/MicroVisualisations.jl).

## Installing

You need:

* Julia 1.13. With [juliaup](https://github.com/JuliaLang/juliaup): `juliaup add 1.13` then `juliaup default 1.13`.
* The data bundle `scotben-data-2026-12.tar.gz` (and its `.sha256` file), sent to you separately.
  It contains licensed survey data: don't share it or put it anywhere public, including GitHub.

Then, in a terminal:

```sh
git clone https://github.com/grahamstark/FES.git
cd FES
julia setup.jl ~/Downloads/scotben-data-2026-12.tar.gz
julia --project=. -e 'import Pkg; Pkg.instantiate()'
```

Run `setup.jl` **before** `Pkg.instantiate()`: the model reads some of its data while it
compiles, so it has to know where the data is first. `setup.jl` unpacks the data into
`~/scotben-data` (give a second argument to put it somewhere else) and records that in
`LocalPreferences.toml`, which stays on your machine. This data is used in preference to
any older ScotBen data you may have from the MicrosimTraining notebooks.

`Pkg.instantiate()` downloads and compiles everything: expect it to take a while the first time.

## Running

```sh
julia --project=. -e 'using Pluto; Pluto.run( notebook = "notebooks/notebook.jl" )'
```

## If something goes wrong

To see where the model is reading each dataset from:

```sh
julia --project=. -e 'using ScottishTaxBenefitModel; DataStore.data_status()'
```

The first line should name the directory `setup.jl` unpacked the data into. The notebook
uses `augdata`, `scottish-frs-data`, `scottish-lcf-expenditure`, `scottish-shs-data` and
`scottish-was-wealth`, all in the bundle.

## Updating

`Manifest.toml` pins the exact model and visualisation versions. To pick up newer versions:

```sh
git pull
julia --project=. -e 'import Pkg; Pkg.update()'
```

## Developing

To work against local checkouts instead of GitHub, change `[sources]` in `Project.toml` to
`path = ...` entries and run `Pkg.resolve()`; don't commit that change.
