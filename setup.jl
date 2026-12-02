#=
One-off setup: unpack the ScotBen data bundle and point the model at it.

    julia setup.jl /path/to/scotben-data-2026-12.tar.gz [where-to-unpack]

Run this BEFORE the first `Pkg.instantiate()`: the model reads some data while it
compiles, so it must already know where the data is. Uses only Julia's standard
library and the system `tar`, so it needs no packages installed.

The data is unpacked into `where-to-unpack` (default: ~/scotben-data) and its location
written to LocalPreferences.toml next to this file. That location takes priority over
any older ScotBen data already on the machine (e.g. from the MicrosimTraining notebooks).

The bundle contains licensed survey data: don't redistribute it or put it anywhere public.
=#
using TOML, SHA

length( ARGS ) in 1:2 || error( "usage: julia setup.jl <bundle.tar.gz> [where-to-unpack]" )
const BUNDLE = abspath( expanduser( ARGS[1] ))
const DEST = abspath( expanduser( length( ARGS ) == 2 ? ARGS[2] : joinpath( homedir(), "scotben-data" )))
isfile( BUNDLE ) || error( "no such file: $BUNDLE" )

# Check the bundle against its checksum, if the .sha256 file came with it.
sumfile = BUNDLE * ".sha256"
if isfile( sumfile )
    expected = first( split( read( sumfile, String )))
    got = open( io -> bytes2hex( sha256( io )), BUNDLE )
    got == expected || error( "checksum mismatch for $BUNDLE: expected $expected, got $got. Is the download complete?" )
    println( "checksum OK" )
else
    println( "no $(basename( sumfile )) next to the bundle: skipping the checksum check" )
end

mkpath( DEST )
run( `tar -xzf $BUNDLE -C $DEST` )
# The bundle holds one top-level directory, e.g. scotben-data-2026-12/
top = replace( basename( BUNDLE ), r"\.tar\.gz$" => "" )
datadir = joinpath( DEST, top )
isdir( joinpath( datadir, "scottish-frs-data" )) || error( "unpacked, but $datadir has no scottish-frs-data: is this the right file?" )

# Same effect as DataStore.use_local_data( datadir ), without loading the model.
prefs_file = joinpath( @__DIR__, "LocalPreferences.toml" )
prefs = isfile( prefs_file ) ? TOML.parsefile( prefs_file ) : Dict{String,Any}()
prefs["ScottishTaxBenefitModel"] = merge( get( prefs, "ScottishTaxBenefitModel", Dict{String,Any}() ),
    Dict( "local_data_dir" => datadir ))
open( io -> TOML.print( io, prefs ), prefs_file, "w" )

println( """
ScotBen data unpacked to $datadir
and recorded in $prefs_file.

Next, from this directory:

    julia --project=. -e 'import Pkg; Pkg.instantiate()'
    julia --project=. -e 'using Pluto; Pluto.run( notebook = "notebooks/notebook.jl" )'
""" )
