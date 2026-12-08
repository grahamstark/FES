### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ 19f716fc-edb9-11f1-b14b-c77c4d6780f2
# ╠═╡ show_logs = false
begin
	
	import Pkg
	# activate the shared project environment
	Pkg.activate(Base.current_project())
	using FES
end

# ╔═╡ ba8690ba-8bd2-43ce-ae62-8f79e8c643be
md"""

# FES Budget Runs 2027

"""

# ╔═╡ 89c3b284-7df8-49f6-af68-f0d373f0bd82
html"""
<style>
	.table-sm, .table {
		background:oldlace;
	      color:black;
		font-family:"Arial","Gill Sans",sans-serif;
	}
</style>
"""

# ╔═╡ 879bedee-b227-4d68-809c-d5bae9acad54
# ╠═╡ show_logs = false
begin
    settings = Settings()
    settings.requested_threads=4
    settings.do_marginal_rates = true
    sys1 = deepcopy( DEFAULT_SYS )
	sys2 = deepcopy( DEFAULT_SYS )
    # turn off the U1 SCP change
    sys2.scottish_child_payment.amounts = [29.20, 0.0]  # ESTIMATE - see Scottish file
    # under 1 SCP
    sys2.scottish_child_payment.maximum_ages = [15, 99]
    
    # messing with the new pensioner allowance
    sys2.it.pensioner_allowance_withdrawal_rate = 0.5
    sys2.it.pensioner_allowance = 220.0
    
    # Household Energy Payment
    sys2.other_benefits.hep.abolished = false # till this afternoon ...
    sys2.other_benefits.hep.amount =220.0
    # England has .. Band_D
    sys2.other_benefits.hep.qualifying_ct_bands = Set([Band_A,Band_B,Band_C,Band_D,Band_E])
    # England blank
    sys2.other_benefits.hep.passported_bens = IncomeSet([council_tax_reduction])
    res = do_run([sys1,sys2]; settings=settings)

    nothing
end


# ╔═╡ a5c28cae-4a05-4036-b58a-57b5170c47f8


# ╔═╡ ec3d1ee2-4368-4de1-ad92-38f0598a8b05
begin
	res
end

# ╔═╡ ca0af847-09f0-4258-8dcd-a57c93196a55
md"### All the benefits you could put in sys2.other_benefits.hep.passported_bens"

# ╔═╡ 233e0034-c7bd-463f-bcef-fc21e8eebf16
sort(string.(collect(BENEFITS)))

# ╔═╡ b6d111be-85f2-40fd-bc13-5d1792bed773
Show(MIME"text/html"(), res.html_tabs.overall_cost_table.data )

# ╔═╡ c2f88065-f4c0-4b2d-bca2-5a6cdc93eb00
md"#### $(res.html_tabs.costs_table.description)"

# ╔═╡ a3b9b697-840d-484b-be31-61da330a0fdd
Show(MIME"text/html"(), res.html_tabs.costs_table.data )

# ╔═╡ 62ad8498-cbd2-4fb2-be37-22b87dd11756
md"#### $(res.graphs.summary_graphs.description)"

# ╔═╡ 02b29456-3f73-40b1-9801-6df39b58ebc5
res.graphs.summary_graphs.data

# ╔═╡ 19f6bb45-8d02-46d2-adfa-f6f48efb3adf
md"#### $(res.graphs.summary_graphs_v2.description)"

# ╔═╡ 2d276656-937b-451b-a687-b49fac23a315
res.graphs.summary_graphs_v2.data

# ╔═╡ c6cdd031-a8f5-47c5-b1a6-a4015e27fd2c
md"#### $(res.html_tabs.gain_lose_summary.description)"

# ╔═╡ dfce85bd-e4f4-4e75-bbdf-23f3f525f4a6
Show(MIME"text/html"(), res.html_tabs.gain_lose_summary.data )

# ╔═╡ 5f3e23b1-15e0-4eb8-9838-020373a7bcb0
md"#### $(res.graphs.deciles.description)"

# ╔═╡ a7aeb8a5-542f-4b0b-83d7-45f0c6840475
res.graphs.deciles.data

# ╔═╡ 74b8389f-f8c4-41a7-a33b-ca31d4e09d15
md"#### $(res.html_tabs.poverty_transitions.description)"

# ╔═╡ f7639a23-be8f-4f2e-8dd7-4a77da62a1c1
Show(MIME"text/html"(), res.html_tabs.poverty_transitions.data )


# ╔═╡ d089d077-1ad5-4c44-b5e8-e999bd344ee0
md"#### $(res.graphs.lorenz_curve.description)"


# ╔═╡ afea522a-0965-4d32-9a55-f9822367c9c6
res.graphs.lorenz_curve.data

# ╔═╡ 51bee10a-92ff-4e71-a421-cdabff76b913
md"#### $(res.html_tabs.sfc.description)"

# ╔═╡ a17b6755-8b6a-4974-a8d4-166ea0039e5a
Show(MIME"text/html"(), res.html_tabs.sfc.data )

# ╔═╡ 79b9b419-5cee-4560-bb2b-ae43ea225ea9
md"#### $(res.graphs.taxable_graph.description)"

# ╔═╡ ba373674-8556-42ce-b89c-28a4995b7752
res.graphs.taxable_graph.data

# ╔═╡ f6203e58-5a50-4f79-a8b8-f4c689e7e127
md"#### $(res.graphs.hbai.description)"

# ╔═╡ 786a8dba-3904-4842-a4d8-b16b9a703ebd
res.graphs.hbai.data

# ╔═╡ 3352e273-0015-458f-a55b-0169e49e16cb
if haskey( res.graphs, :metrs2)
	md"#### $(res.graphs.metrs2.description)"
end

# ╔═╡ e8bf884b-0ca7-4032-8be9-1dd5cd01d59a
if haskey( res.graphs, :metrs2)
	res.graphs.metrs2.data
end

# ╔═╡ bac5817b-706a-4b0e-a44c-a2df9dbe04ba
md"#### $(res.html_tabs.hhtype_gl.description)"

# ╔═╡ 8da9fd0e-f77c-408e-b432-ab0150b64e52
Show(MIME"text/html"(), res.html_tabs.hhtype_gl.data )

# ╔═╡ 4f2a9014-824e-42bf-81d1-bfb370f71a01
md"#### $(res.html_tabs.ten_gl.description)"

# ╔═╡ 68d54d78-05b8-4dd8-b5ad-45788941c84c
Show(MIME"text/html"(), res.html_tabs.ten_gl.data )

# ╔═╡ 68b2ff0f-7ef0-4a88-8f01-48bc504026a5
md"#### $(res.html_tabs.dec_gl.description)"

# ╔═╡ 09133a8f-6e64-4979-a71d-7f5090a3df9f
Show(MIME"text/html"(), res.html_tabs.dec_gl.data )

# ╔═╡ 6ce5efe9-40a6-4a75-ad63-0a8690456e47
md"#### $(res.html_tabs.children_gl.description)"

# ╔═╡ 380a9395-49fc-4423-a6a7-bee915339017
Show(MIME"text/html"(), res.html_tabs.children_gl.data )

# ╔═╡ 9c13cdbc-e4a8-4a2b-9564-b9f8b9557bb1
md"#### $(res.html_tabs.inequality_summary.description)"

# ╔═╡ 654c4057-b462-470f-a5e6-cf836c705562
Show(MIME"text/html"(), res.html_tabs.inequality_summary.data )

# ╔═╡ 10b92f81-320a-40db-901e-89ca222b126b
md"#### $(res.html_tabs.poverty_summary.description)"

# ╔═╡ 7a2c776e-debe-4d85-93ae-03dd8e861752
Show(MIME"text/html"(), res.html_tabs.poverty_summary.data )

# ╔═╡ 4e336db8-c737-4141-9b51-c07a51b710dc
md"#### $(res.html_tabs.poverty_transitions.description)"

# ╔═╡ 8e8f1c40-a059-4f35-8054-a73699e724a7
Show(MIME"text/html"(), res.html_tabs.poverty_transitions.data )

# ╔═╡ 1a5fbe2d-a97e-4a89-8558-9b978714cdd3
if haskey( res.html_tabs, :metrs_transitions )
	md"#### $(res.html_tabs.metrs_transitions.description)"
end

# ╔═╡ 178590d7-e4c4-4151-ad7b-309b112e0682
if haskey( res.html_tabs, :metrs_transitions )
	Show(MIME"text/html"(), res.html_tabs.metrs_transitions.data )
end

# ╔═╡ 741a3dbe-a934-40ac-be78-4c4c4429a838
if haskey( res.graphs, :metrs)
	md"#### $(res.graphs.metrs.description)"
end

# ╔═╡ eaa1fc7f-e4d3-4b36-a308-b869f40a8037
if haskey( res.graphs, :metrs)
	res.graphs.metrs.data
end

# ╔═╡ 42cc8c08-e2de-4a25-b0da-9ed1888a15bc
if haskey( res.graphs, :metrs_hist)
	md"#### $(res.graphs.metrs_hist.description)"
end

# ╔═╡ 81173791-5340-48e9-8b61-d4158d6a929d
if haskey( res.graphs, :metrs_hist)
	res.graphs.metrs_hist.data
end

# ╔═╡ 128a5223-6561-4093-8a7f-53d3cb0c24dc
if haskey( res.html_tabs, :metrs_table )
	md"#### $(res.html_tabs.metrs_table.description)"
end

# ╔═╡ 814bfacb-c55b-48b3-802c-c9137a788c00
if haskey( res.html_tabs, :metrs_table)
	Show(MIME"text/html"(), res.html_tabs.metrs_table.data )
end

# ╔═╡ 53830507-1805-43cd-8df6-f669f32006c6
md"#### $(res.html_tabs.run_settings_summary.description)"

# ╔═╡ ce3b073f-3fe2-4f19-9295-6ad1acd2b734
Show(MIME"text/html"(), res.html_tabs.run_settings_summary.data )

# ╔═╡ 1fc3dea4-1620-419e-9371-15d29db5a1b2
md"#### $(res.html_tabs.detailed_costs.description)"

# ╔═╡ c9532929-a1bb-4f1f-a415-3cdb5b4e981d
Show(MIME"text/html"(), res.html_tabs.detailed_costs.data )

# ╔═╡ Cell order:
# ╟─ba8690ba-8bd2-43ce-ae62-8f79e8c643be
# ╟─89c3b284-7df8-49f6-af68-f0d373f0bd82
# ╟─19f716fc-edb9-11f1-b14b-c77c4d6780f2
# ╠═879bedee-b227-4d68-809c-d5bae9acad54
# ╠═a5c28cae-4a05-4036-b58a-57b5170c47f8
# ╠═ec3d1ee2-4368-4de1-ad92-38f0598a8b05
# ╠═ca0af847-09f0-4258-8dcd-a57c93196a55
# ╠═233e0034-c7bd-463f-bcef-fc21e8eebf16
# ╟─b6d111be-85f2-40fd-bc13-5d1792bed773
# ╟─c2f88065-f4c0-4b2d-bca2-5a6cdc93eb00
# ╟─a3b9b697-840d-484b-be31-61da330a0fdd
# ╟─62ad8498-cbd2-4fb2-be37-22b87dd11756
# ╟─02b29456-3f73-40b1-9801-6df39b58ebc5
# ╟─19f6bb45-8d02-46d2-adfa-f6f48efb3adf
# ╠═2d276656-937b-451b-a687-b49fac23a315
# ╟─c6cdd031-a8f5-47c5-b1a6-a4015e27fd2c
# ╠═dfce85bd-e4f4-4e75-bbdf-23f3f525f4a6
# ╟─5f3e23b1-15e0-4eb8-9838-020373a7bcb0
# ╟─a7aeb8a5-542f-4b0b-83d7-45f0c6840475
# ╟─74b8389f-f8c4-41a7-a33b-ca31d4e09d15
# ╟─f7639a23-be8f-4f2e-8dd7-4a77da62a1c1
# ╟─d089d077-1ad5-4c44-b5e8-e999bd344ee0
# ╟─afea522a-0965-4d32-9a55-f9822367c9c6
# ╟─51bee10a-92ff-4e71-a421-cdabff76b913
# ╟─a17b6755-8b6a-4974-a8d4-166ea0039e5a
# ╟─79b9b419-5cee-4560-bb2b-ae43ea225ea9
# ╟─ba373674-8556-42ce-b89c-28a4995b7752
# ╟─f6203e58-5a50-4f79-a8b8-f4c689e7e127
# ╠═786a8dba-3904-4842-a4d8-b16b9a703ebd
# ╟─3352e273-0015-458f-a55b-0169e49e16cb
# ╟─e8bf884b-0ca7-4032-8be9-1dd5cd01d59a
# ╠═bac5817b-706a-4b0e-a44c-a2df9dbe04ba
# ╟─8da9fd0e-f77c-408e-b432-ab0150b64e52
# ╟─4f2a9014-824e-42bf-81d1-bfb370f71a01
# ╠═68d54d78-05b8-4dd8-b5ad-45788941c84c
# ╟─68b2ff0f-7ef0-4a88-8f01-48bc504026a5
# ╠═09133a8f-6e64-4979-a71d-7f5090a3df9f
# ╟─6ce5efe9-40a6-4a75-ad63-0a8690456e47
# ╠═380a9395-49fc-4423-a6a7-bee915339017
# ╟─9c13cdbc-e4a8-4a2b-9564-b9f8b9557bb1
# ╠═654c4057-b462-470f-a5e6-cf836c705562
# ╟─10b92f81-320a-40db-901e-89ca222b126b
# ╟─7a2c776e-debe-4d85-93ae-03dd8e861752
# ╟─4e336db8-c737-4141-9b51-c07a51b710dc
# ╟─8e8f1c40-a059-4f35-8054-a73699e724a7
# ╟─1a5fbe2d-a97e-4a89-8558-9b978714cdd3
# ╟─178590d7-e4c4-4151-ad7b-309b112e0682
# ╟─741a3dbe-a934-40ac-be78-4c4c4429a838
# ╟─eaa1fc7f-e4d3-4b36-a308-b869f40a8037
# ╟─42cc8c08-e2de-4a25-b0da-9ed1888a15bc
# ╟─81173791-5340-48e9-8b61-d4158d6a929d
# ╟─128a5223-6561-4093-8a7f-53d3cb0c24dc
# ╟─814bfacb-c55b-48b3-802c-c9137a788c00
# ╟─53830507-1805-43cd-8df6-f669f32006c6
# ╠═ce3b073f-3fe2-4f19-9295-6ad1acd2b734
# ╟─1fc3dea4-1620-419e-9371-15d29db5a1b2
# ╟─c9532929-a1bb-4f1f-a415-3cdb5b4e981d
