import Config

config :bonfire_valueflows,
  valid_agent_schemas: [Bonfire.Data.Identity.User]

# the boundary preset a record gets when its creator picks none: the ledger records and agreements are private. A type with no entry here gets the creator's own `[:bonfire_boundaries, :default_boundary_preset]` setting, then the instance's, then public.
config :bonfire_valueflows, ValueFlows.EconomicEvent, default_boundary_preset: "private"
config :bonfire_valueflows, ValueFlows.Planning.Commitment, default_boundary_preset: "private"
config :bonfire_valueflows, ValueFlows.Agreement, default_boundary_preset: "private"
config :bonfire_valueflows, ValueFlows.ProposalList, default_boundary_preset: "private"
config :bonfire_valueflows, ValueFlows.AgreementBundle, default_boundary_preset: "private"
