using FES
using Test

@testset "FES.jl" begin
    # Write your tests here.
    settings=Settings()
    sys1=deepcopy( DEFAULT_SYS )
    sys2=deepcopy( DEFAULT_SYS )
    out = do_run( settings, [sys1,sys2])
end
