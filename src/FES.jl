module FES

using Reexport
using Observables
using UUIDs

@reexport using Pluto
@reexport using PlutoUI

@reexport using ScottishTaxBenefitModel
@reexport using .STBParameters
@reexport using .RunSettings
@reexport using .Incomes
@reexport using .Definitions

using MicroVisualisations

using .DataStore
using .ExampleHelpers
using .ExampleHouseholdGetter
using .GeneralTaxComponents
using .ModelHousehold
using .Monitor
using .Runner
using .RunSettings
using .SFCBehavioural
using .STBOutput


import MicroVisualisations as mv

export DEFAULT_SYS, DEFAULT_WEEKLY_PARAMS
export run_progress, do_run


const uuid :: UUID = UUID("c2ae9c83-d24a-431c-b04f-74662d2ba07e")
run_progress = Observable( Progress(uuid,"",0,0,0,0))

running_total = 0
phase = "Not Running"

function obs_processor( progress::Progress )
	global running_total, phase
	# sizep = progress.size
	running_total += progress.step
	phase = progress.phase
end 

observer_function = on( obs_processor, run_progress )

function make_default_settings()::Settings
    settings = Settings()
    settings.requested_threads = 4
    settings.do_marginal_rates = true
    return settings
end

const DEFAULT_SYS_2027 = get_default_system_for_fin_year(2027; scotland=true, autoweekly=false )
const DEFAULT_SYS = DEFAULT_SYS_2027
const DEFAULT_WEEKLY_PARAMS = get_default_system_for_fin_year(2027; scotland=true, autoweekly=true )

function do_run( systems::Vector{TaxBenefitSystem{Float64}}; settings::Union{Nothing,Settings}=nothing )::NamedTuple
    if isnothing( settings )
        settings = make_default_settings()
    end
    @info "do_run entered"
    sys = deepcopy( systems )
    weeklyise!.( sys )
     # FIXME jam this on because of a bug in visualisations, which doesn't check if MR tables is zero length
    
    results = do_one_run( settings, sys, run_progress )
    exres = [] # FIXME EXAMPLES
    summaries = summarise_frames!( results, settings )
    headlines = mv.format_headline_numbers( summaries.headline_figures[2] )
    html_tabs = mv.construct_tables( settings, results, summaries, mv.MV_HTML())
    typst_tabs = mv.construct_tables( settings, results, summaries, mv.MV_TYPST())
    graphs = mv.construct_images( settings, results, summaries, sys )
    path, zippath = mv.phunpackify( settings, graphs, typst_tabs, html_tabs, summaries )
    dump_frames( path, results )
    return (; summaries, headlines, graphs, html_tabs, typst_tabs, zippath, exres )
end

# Where the data is comes from LocalPreferences.toml, written by setup.jl
# (or DataStore.use_local_data). DataStore.data_status() shows what's in use.

end
