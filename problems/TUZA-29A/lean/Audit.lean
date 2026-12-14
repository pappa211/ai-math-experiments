import Tuza.Basic
import Tuza.Graph
import Research.Base
import Overlap.Statements
import Overlap.Foundation
import Overlap.Geometry
import Overlap.Exchange
import Overlap.Pages
import Overlap.Vertices
import Overlap.Routes
import Overlap.Marking
import Overlap.Conflicts
import Overlap.Booking
import Overlap.Joint
import Overlap.Accounts
import Overlap.Assignments
import Overlap.Optimum
import Overlap.Clique
import Overlap.Cells
import Overlap.Tags
import Overlap.Scheme
import Overlap.Kinds
import Overlap.Clauses
import Overlap.ValidB
import Overlap.ReductionB
import Overlap.Fives
import Overlap.Residual
import Overlap.Fit
import Overlap.Ranks
import Overlap.History
import Overlap.ReductionA
import Overlap.Sparse
import Overlap.Bonds
import Overlap.Unfold
import Overlap.SafeTriples
import Overlap.Forced
import Overlap.Item
import Overlap.Slots
import Overlap.Parity
import Overlap.Splice
import Overlap.Retire
import Overlap.Joined
import Overlap.JoinGraph
import Overlap.Paths
import Overlap.Cuts
import Overlap.Project
import Overlap.OddCore
import Overlap.Halves
import Overlap.Board
import Overlap.Incidence
import Overlap.LongB
import Overlap.FinishB
import Overlap.Replace
import Overlap.Reverse
import Overlap.Restore
import Overlap.PairModes
import Overlap.CoreCost
import Overlap.SpokeCore
import Overlap.CoreTriangle
import Overlap.SchemeProof
import Overlap.TheoremB
import Overlap.Requests
import Overlap.RequestIncidence
import Overlap.RequestFinish
import Overlap.RequestPlan
import Overlap.RequestReturn
import Overlap.ShortRuns
import Overlap.RequestCosts
import Overlap.RequestSteps
import Overlap.RequestProof
import Overlap.Peak
import Overlap.Critical
import Overlap.Destinations
import Overlap.Awards
import Overlap.Opposite
import Overlap.BadSingles
import Overlap.Rays
import Overlap.SingleFund
import Overlap.Wings
import Overlap.DoubleCover
import Overlap.DoubleFund
import Overlap.Contract
import Overlap.Scene
import Overlap.Losses
import Overlap.Attachments
import Overlap.Credits
import Overlap.Modes
import Overlap.Sources
import Overlap.Genuine
import Overlap.Mixed
import Overlap.Virtual
import Overlap.MixedLeg
import Overlap.Hubs
import Overlap.Intersections
import Overlap.Fork
import Overlap.NoFork
import Overlap.Labels
import Overlap.OwnerScheme
import Overlap.OwnerIncidence
import Overlap.OwnerValid
import Overlap.Release
import Overlap.CoverA
import Overlap.OwnerBill
import Overlap.OwnerSum
import Overlap.BlockSum
import Overlap.TheoremA

set_option pp.universes true
#print Tuza.Overlap.TheoremA
#print Tuza.Overlap.TheoremB
set_option pp.universes false

-- Overlap.Statements
#check Tuza.Overlap.through
#print axioms Tuza.Overlap.through
#check Tuza.Overlap.TheoremA
#print axioms Tuza.Overlap.TheoremA
#check Tuza.Overlap.TheoremB
#print axioms Tuza.Overlap.TheoremB

-- Overlap.Foundation
#check Tuza.Overlap.mem_through
#print axioms Tuza.Overlap.mem_through
#check Tuza.Overlap.support_iff
#print axioms Tuza.Overlap.support_iff
#check Tuza.Overlap.owner_cap_iff
#print axioms Tuza.Overlap.owner_cap_iff
#check Tuza.Overlap.cap_after_owner
#print axioms Tuza.Overlap.cap_after_owner
#check Tuza.Overlap.cap_after_page
#print axioms Tuza.Overlap.cap_after_page
#check Tuza.Overlap.multiplicity
#print axioms Tuza.Overlap.multiplicity
#check Tuza.Overlap.original_graph_cap_iff
#print axioms Tuza.Overlap.original_graph_cap_iff
#check Tuza.Overlap.max_iff
#print axioms Tuza.Overlap.max_iff
#check Tuza.Overlap.cover_iff
#print axioms Tuza.Overlap.cover_iff
#check Tuza.Overlap.no_four_iff
#print axioms Tuza.Overlap.no_four_iff

-- Overlap.Geometry
#check Tuza.Overlap.Frame
#print axioms Tuza.Overlap.Frame
#check Tuza.Overlap.Frame.sizes
#print axioms Tuza.Overlap.Frame.sizes
#check Tuza.Overlap.Frame.shrink
#print axioms Tuza.Overlap.Frame.shrink
#check Tuza.Overlap.Frame.of_free
#print axioms Tuza.Overlap.Frame.of_free
#check Tuza.Overlap.two_sides
#print axioms Tuza.Overlap.two_sides
#check Tuza.Overlap.shared_side
#print axioms Tuza.Overlap.shared_side
#check Tuza.Overlap.unique_side
#print axioms Tuza.Overlap.unique_side
#check Tuza.Overlap.two_at_owner
#print axioms Tuza.Overlap.two_at_owner
#check Tuza.Overlap.same_owner
#print axioms Tuza.Overlap.same_owner
#check Tuza.Overlap.no_bridge
#print axioms Tuza.Overlap.no_bridge
#check Tuza.Overlap.no_fan
#print axioms Tuza.Overlap.no_fan

-- Overlap.Exchange
#check Tuza.Overlap.Uses
#print axioms Tuza.Overlap.Uses
#check Tuza.Overlap.Uses.mono
#print axioms Tuza.Overlap.Uses.mono
#check Tuza.Overlap.uses_iff
#print axioms Tuza.Overlap.uses_iff
#check Tuza.Overlap.Batch
#print axioms Tuza.Overlap.Batch
#check Tuza.Overlap.Batch.weaken
#print axioms Tuza.Overlap.Batch.weaken
#check Tuza.Overlap.Batch.one
#print axioms Tuza.Overlap.Batch.one
#check Tuza.Overlap.Batch.merge
#print axioms Tuza.Overlap.Batch.merge
#check Tuza.Overlap.Batch.append
#print axioms Tuza.Overlap.Batch.append
#check Tuza.Overlap.absent_of_separate
#print axioms Tuza.Overlap.absent_of_separate
#check Tuza.Overlap.append_card
#print axioms Tuza.Overlap.append_card
#check Tuza.Overlap.Batch.realize
#print axioms Tuza.Overlap.Batch.realize
#check Tuza.Overlap.Frame.exchange
#print axioms Tuza.Overlap.Frame.exchange
#check Tuza.Overlap.Frame.must_hit
#print axioms Tuza.Overlap.Frame.must_hit
#check Tuza.Overlap.Frame.meets
#print axioms Tuza.Overlap.Frame.meets
#check Tuza.Overlap.Frame.isolated
#print axioms Tuza.Overlap.Frame.isolated

-- Overlap.Pages
#check Tuza.Overlap.Page
#print axioms Tuza.Overlap.Page
#check Tuza.Overlap.Binary
#print axioms Tuza.Overlap.Binary
#check Tuza.Overlap.Page.packed
#print axioms Tuza.Overlap.Page.packed
#check Tuza.Overlap.Page.uses
#print axioms Tuza.Overlap.Page.uses
#check Tuza.Overlap.Binary.swap
#print axioms Tuza.Overlap.Binary.swap
#check Tuza.Overlap.Binary.uses
#print axioms Tuza.Overlap.Binary.uses
#check Tuza.Overlap.Page.other_free
#print axioms Tuza.Overlap.Page.other_free
#check Tuza.Overlap.Page.common_free
#print axioms Tuza.Overlap.Page.common_free
#check Tuza.Overlap.Binary.owners_ne
#print axioms Tuza.Overlap.Binary.owners_ne
#check Tuza.Overlap.Page.base_eq
#print axioms Tuza.Overlap.Page.base_eq
#check Tuza.Overlap.Page.avoids
#print axioms Tuza.Overlap.Page.avoids
#check Tuza.Overlap.Page.unique_against
#print axioms Tuza.Overlap.Page.unique_against
#check Tuza.Overlap.Page.no_both
#print axioms Tuza.Overlap.Page.no_both
#check Tuza.Overlap.Binary.pages_meet
#print axioms Tuza.Overlap.Binary.pages_meet
#check Tuza.Overlap.Binary.free_pair
#print axioms Tuza.Overlap.Binary.free_pair

-- Overlap.Vertices
#check Tuza.Overlap.side_pair
#print axioms Tuza.Overlap.side_pair
#check Tuza.Overlap.side_points
#print axioms Tuza.Overlap.side_points
#check Tuza.Overlap.side_meets
#print axioms Tuza.Overlap.side_meets
#check Tuza.Overlap.side_other
#print axioms Tuza.Overlap.side_other
#check Tuza.Overlap.outside_unique
#print axioms Tuza.Overlap.outside_unique
#check Tuza.Overlap.side_dichotomy
#print axioms Tuza.Overlap.side_dichotomy
#check Tuza.Overlap.owners_point
#print axioms Tuza.Overlap.owners_point
#check Tuza.Overlap.exclusive_nonadj
#print axioms Tuza.Overlap.exclusive_nonadj
#check Tuza.Overlap.Page.leg_free
#print axioms Tuza.Overlap.Page.leg_free
#check Tuza.Overlap.Page.adj_forces_base
#print axioms Tuza.Overlap.Page.adj_forces_base
#check Tuza.Overlap.Page.no_tip_in_owner
#print axioms Tuza.Overlap.Page.no_tip_in_owner
#check Tuza.Overlap.Page.shared_point
#print axioms Tuza.Overlap.Page.shared_point
#check Tuza.Overlap.Rooted
#print axioms Tuza.Overlap.Rooted
#check Tuza.Overlap.Rooted.center
#print axioms Tuza.Overlap.Rooted.center
#check Tuza.Overlap.Rooted.free
#print axioms Tuza.Overlap.Rooted.free
#check Tuza.Overlap.Rooted.same_tip
#print axioms Tuza.Overlap.Rooted.same_tip
#check Tuza.Overlap.Rooted.same_spoke
#print axioms Tuza.Overlap.Rooted.same_spoke
#check Tuza.Overlap.Rooted.same_root
#print axioms Tuza.Overlap.Rooted.same_root
#check Tuza.Overlap.Binary.rooted_pair
#print axioms Tuza.Overlap.Binary.rooted_pair

-- Overlap.Routes
#check Tuza.Overlap.Rooted.tip_out
#print axioms Tuza.Overlap.Rooted.tip_out
#check Tuza.Overlap.Route
#print axioms Tuza.Overlap.Route
#check Tuza.Overlap.Route.seed
#print axioms Tuza.Overlap.Route.seed
#check Tuza.Overlap.Route.clean
#print axioms Tuza.Overlap.Route.clean
#check Tuza.Overlap.Route.clean_owner
#print axioms Tuza.Overlap.Route.clean_owner
#check Tuza.Overlap.Route.sep
#print axioms Tuza.Overlap.Route.sep
#check Tuza.Overlap.Route.enlarge
#print axioms Tuza.Overlap.Route.enlarge
#check Tuza.Overlap.Route.align
#print axioms Tuza.Overlap.Route.align
#check Tuza.Overlap.Route.extend
#print axioms Tuza.Overlap.Route.extend

-- Overlap.Marking
#check Tuza.Overlap.Marked
#print axioms Tuza.Overlap.Marked
#check Tuza.Overlap.ClosedRoutes
#print axioms Tuza.Overlap.ClosedRoutes
#check Tuza.Overlap.Certified
#print axioms Tuza.Overlap.Certified
#check Tuza.Overlap.Certified.seed
#print axioms Tuza.Overlap.Certified.seed
#check Tuza.Overlap.Certified.data
#print axioms Tuza.Overlap.Certified.data
#check Tuza.Overlap.Certified.propagate
#print axioms Tuza.Overlap.Certified.propagate
#check Tuza.Overlap.Marked.certified
#print axioms Tuza.Overlap.Marked.certified
#check Tuza.Overlap.Certified.intrinsic
#print axioms Tuza.Overlap.Certified.intrinsic
#check Tuza.Overlap.Marked.step_group
#print axioms Tuza.Overlap.Marked.step_group
#check Tuza.Overlap.Binary.seed_group
#print axioms Tuza.Overlap.Binary.seed_group

-- Overlap.Conflicts
#check Tuza.Overlap.Route.away
#print axioms Tuza.Overlap.Route.away
#check Tuza.Overlap.Route.avoid_base_point
#print axioms Tuza.Overlap.Route.avoid_base_point
#check Tuza.Overlap.Route.both
#print axioms Tuza.Overlap.Route.both
#check Tuza.Overlap.Marked.one_spoke
#print axioms Tuza.Overlap.Marked.one_spoke
#check Tuza.Overlap.Rooted.tips_ne
#print axioms Tuza.Overlap.Rooted.tips_ne
#check Tuza.Overlap.ClosedRoutes.separate
#print axioms Tuza.Overlap.ClosedRoutes.separate
#check Tuza.Overlap.Route.same_center
#print axioms Tuza.Overlap.Route.same_center
#check Tuza.Overlap.Marked.no_binary_bases
#print axioms Tuza.Overlap.Marked.no_binary_bases

-- Overlap.Booking
#check Tuza.Overlap.Booked
#print axioms Tuza.Overlap.Booked
#check Tuza.Overlap.deleted
#print axioms Tuza.Overlap.deleted
#check Tuza.Overlap.exterior
#print axioms Tuza.Overlap.exterior
#check Tuza.Overlap.Booked.deleted_sub
#print axioms Tuza.Overlap.Booked.deleted_sub
#check Tuza.Overlap.Booked.deleted_size
#print axioms Tuza.Overlap.Booked.deleted_size
#check Tuza.Overlap.Booked.independent
#print axioms Tuza.Overlap.Booked.independent
#check Tuza.Overlap.Booked.batch
#print axioms Tuza.Overlap.Booked.batch
#check Tuza.Overlap.Booked.replace
#print axioms Tuza.Overlap.Booked.replace
#check Tuza.Overlap.gather_faces
#print axioms Tuza.Overlap.gather_faces

-- Overlap.Joint
#check Tuza.Overlap.Available
#print axioms Tuza.Overlap.Available
#check Tuza.Overlap.Available.shrink
#print axioms Tuza.Overlap.Available.shrink
#check Tuza.Overlap.BlocksReady
#print axioms Tuza.Overlap.BlocksReady
#check Tuza.Overlap.BlocksReady.internal
#print axioms Tuza.Overlap.BlocksReady.internal
#check Tuza.Overlap.simultaneous
#print axioms Tuza.Overlap.simultaneous
#check Tuza.Overlap.simultaneous_lower
#print axioms Tuza.Overlap.simultaneous_lower

-- Overlap.Accounts
#check Tuza.Overlap.BlockBill
#print axioms Tuza.Overlap.BlockBill
#check Tuza.Overlap.BlockBill.increase
#print axioms Tuza.Overlap.BlockBill.increase
#check Tuza.Overlap.BlockBill.Valid
#print axioms Tuza.Overlap.BlockBill.Valid
#check Tuza.Overlap.BlockBill.local_bound
#print axioms Tuza.Overlap.BlockBill.local_bound
#check Tuza.Overlap.RecordBill
#print axioms Tuza.Overlap.RecordBill
#check Tuza.Overlap.RecordBill.total
#print axioms Tuza.Overlap.RecordBill.total
#check Tuza.Overlap.RecordBill.Allowed
#print axioms Tuza.Overlap.RecordBill.Allowed
#check Tuza.Overlap.RecordBill.bound
#print axioms Tuza.Overlap.RecordBill.bound
#check Tuza.Overlap.Accounts
#print axioms Tuza.Overlap.Accounts
#check Tuza.Overlap.Accounts.global_bound
#print axioms Tuza.Overlap.Accounts.global_bound
#check Tuza.Overlap.joint_bound
#print axioms Tuza.Overlap.joint_bound
#check Tuza.Overlap.restore
#print axioms Tuza.Overlap.restore

-- Overlap.Assignments
#check Tuza.Overlap.copies
#print axioms Tuza.Overlap.copies
#check Tuza.Overlap.in_copies
#print axioms Tuza.Overlap.in_copies
#check Tuza.Overlap.edges_size
#print axioms Tuza.Overlap.edges_size
#check Tuza.Overlap.enough_copies
#print axioms Tuza.Overlap.enough_copies
#check Tuza.Overlap.assignment_exists
#print axioms Tuza.Overlap.assignment_exists
#check Tuza.Overlap.assignment_preferred
#print axioms Tuza.Overlap.assignment_preferred

-- Overlap.Optimum
#check Tuza.Overlap.Optimum
#print axioms Tuza.Overlap.Optimum
#check Tuza.Overlap.optimum_exists
#print axioms Tuza.Overlap.optimum_exists
#check Tuza.Overlap.Optimum.filtered
#print axioms Tuza.Overlap.Optimum.filtered
#check Tuza.Overlap.changed
#print axioms Tuza.Overlap.changed
#check Tuza.Overlap.Optimum.test
#print axioms Tuza.Overlap.Optimum.test
#check Tuza.Overlap.Page.switch
#print axioms Tuza.Overlap.Page.switch
#check Tuza.Overlap.Page.no_gain
#print axioms Tuza.Overlap.Page.no_gain
#check Tuza.Overlap.Binary.mixed_switch
#print axioms Tuza.Overlap.Binary.mixed_switch
#check Tuza.Overlap.Binary.mixed_obstruction
#print axioms Tuza.Overlap.Binary.mixed_obstruction

-- Overlap.Clique
#check Tuza.Overlap.GlobalCap
#print axioms Tuza.Overlap.GlobalCap
#check Tuza.Overlap.exposedRows
#print axioms Tuza.Overlap.exposedRows
#check Tuza.Overlap.exposed_iff
#print axioms Tuza.Overlap.exposed_iff
#check Tuza.Overlap.exposed_frame
#print axioms Tuza.Overlap.exposed_frame
#check Tuza.Overlap.subset_clique
#print axioms Tuza.Overlap.subset_clique
#check Tuza.Overlap.graph_side
#print axioms Tuza.Overlap.graph_side
#check Tuza.Overlap.tips
#print axioms Tuza.Overlap.tips
#check Tuza.Overlap.tip_iff
#print axioms Tuza.Overlap.tip_iff
#check Tuza.Overlap.GlobalCap.tip_bound
#print axioms Tuza.Overlap.GlobalCap.tip_bound
#check Tuza.Overlap.clique_tips
#print axioms Tuza.Overlap.clique_tips
#check Tuza.Overlap.four_five
#print axioms Tuza.Overlap.four_five
#check Tuza.Overlap.GlobalCap.shared
#print axioms Tuza.Overlap.GlobalCap.shared
#check Tuza.Overlap.GlobalCap.saturated
#print axioms Tuza.Overlap.GlobalCap.saturated
#check Tuza.Overlap.GlobalCap.five_sealed
#print axioms Tuza.Overlap.GlobalCap.five_sealed
#check Tuza.Overlap.GlobalCap.sealed
#print axioms Tuza.Overlap.GlobalCap.sealed

-- Overlap.Cells
#check Tuza.Overlap.five_cross
#print axioms Tuza.Overlap.five_cross
#check Tuza.Overlap.union_clique_cases
#print axioms Tuza.Overlap.union_clique_cases
#check Tuza.Overlap.Cell
#print axioms Tuza.Overlap.Cell
#check Tuza.Overlap.GlobalCap.cell_of_four
#print axioms Tuza.Overlap.GlobalCap.cell_of_four
#check Tuza.Overlap.Cell.size
#print axioms Tuza.Overlap.Cell.size
#check Tuza.Overlap.Cell.seal
#print axioms Tuza.Overlap.Cell.seal
#check Tuza.Overlap.Cell.extend
#print axioms Tuza.Overlap.Cell.extend
#check Tuza.Overlap.Cell.internal
#print axioms Tuza.Overlap.Cell.internal
#check Tuza.Overlap.Cell.contains
#print axioms Tuza.Overlap.Cell.contains
#check Tuza.Overlap.graphEdges
#print axioms Tuza.Overlap.graphEdges
#check Tuza.Overlap.Cell.disjoint
#print axioms Tuza.Overlap.Cell.disjoint
#check Tuza.Overlap.GlobalCap.partition
#print axioms Tuza.Overlap.GlobalCap.partition
#check Tuza.Overlap.Cell.one_tag
#print axioms Tuza.Overlap.Cell.one_tag

-- Overlap.Tags
#check Tuza.Overlap.insert_exclusive
#print axioms Tuza.Overlap.insert_exclusive
#check Tuza.Overlap.GlobalCap.one_exposed
#print axioms Tuza.Overlap.GlobalCap.one_exposed
#check Tuza.Overlap.Cell.unique_contact
#print axioms Tuza.Overlap.Cell.unique_contact
#check Tuza.Overlap.Cell.ordinary
#print axioms Tuza.Overlap.Cell.ordinary
#check Tuza.Overlap.exposed_inside_tag
#print axioms Tuza.Overlap.exposed_inside_tag
#check Tuza.Overlap.single_shared_point
#print axioms Tuza.Overlap.single_shared_point
#check Tuza.Overlap.single_separation
#print axioms Tuza.Overlap.single_separation

-- Overlap.Scheme
#check Tuza.Overlap.Scheme
#print axioms Tuza.Overlap.Scheme
#check Tuza.Overlap.Scheme.vars
#print axioms Tuza.Overlap.Scheme.vars
#check Tuza.Overlap.occurrences
#print axioms Tuza.Overlap.occurrences
#check Tuza.Overlap.Scheme.Valid
#print axioms Tuza.Overlap.Scheme.Valid
#check Tuza.Overlap.Scheme.Solution
#print axioms Tuza.Overlap.Scheme.Solution
#check Tuza.Overlap.SchemeRounding
#print axioms Tuza.Overlap.SchemeRounding

-- Overlap.Kinds
#check Tuza.Overlap.Active
#print axioms Tuza.Overlap.Active
#check Tuza.Overlap.active
#print axioms Tuza.Overlap.active
#check Tuza.Overlap.bareOwners
#print axioms Tuza.Overlap.bareOwners
#check Tuza.Overlap.spokeSides
#print axioms Tuza.Overlap.spokeSides
#check Tuza.Overlap.bareSides
#print axioms Tuza.Overlap.bareSides
#check Tuza.Overlap.MarkLeg
#print axioms Tuza.Overlap.MarkLeg
#check Tuza.Overlap.reserved
#print axioms Tuza.Overlap.reserved
#check Tuza.Overlap.live
#print axioms Tuza.Overlap.live
#check Tuza.Overlap.mem_active
#print axioms Tuza.Overlap.mem_active
#check Tuza.Overlap.Page.active
#print axioms Tuza.Overlap.Page.active
#check Tuza.Overlap.mem_bare
#print axioms Tuza.Overlap.mem_bare
#check Tuza.Overlap.mem_spoke
#print axioms Tuza.Overlap.mem_spoke
#check Tuza.Overlap.mem_reserved
#print axioms Tuza.Overlap.mem_reserved
#check Tuza.Overlap.live_packed
#print axioms Tuza.Overlap.live_packed
#check Tuza.Overlap.Page.not_bare
#print axioms Tuza.Overlap.Page.not_bare
#check Tuza.Overlap.Page.base_not_spoke
#print axioms Tuza.Overlap.Page.base_not_spoke
#check Tuza.Overlap.Page.live_base
#print axioms Tuza.Overlap.Page.live_base
#check Tuza.Overlap.sides_separate
#print axioms Tuza.Overlap.sides_separate
#check Tuza.Overlap.support_size
#print axioms Tuza.Overlap.support_size
#check Tuza.Overlap.spokes_at_owner
#print axioms Tuza.Overlap.spokes_at_owner
#check Tuza.Overlap.spokes_size
#print axioms Tuza.Overlap.spokes_size
#check Tuza.Overlap.targets
#print axioms Tuza.Overlap.targets

-- Overlap.Clauses
#check Tuza.Overlap.contact
#print axioms Tuza.Overlap.contact
#check Tuza.Overlap.obligations
#print axioms Tuza.Overlap.obligations
#check Tuza.Overlap.schemeOf
#print axioms Tuza.Overlap.schemeOf
#check Tuza.Overlap.mem_contact
#print axioms Tuza.Overlap.mem_contact
#check Tuza.Overlap.obligation_iff
#print axioms Tuza.Overlap.obligation_iff
#check Tuza.Overlap.obligation_arity
#print axioms Tuza.Overlap.obligation_arity
#check Tuza.Overlap.binary_of_pair
#print axioms Tuza.Overlap.binary_of_pair
#check Tuza.Overlap.Page.single_contact
#print axioms Tuza.Overlap.Page.single_contact
#check Tuza.Overlap.obligation_count
#print axioms Tuza.Overlap.obligation_count
#check Tuza.Overlap.occurrences_two
#print axioms Tuza.Overlap.occurrences_two
#check Tuza.Overlap.occurrences_one
#print axioms Tuza.Overlap.occurrences_one
#check Tuza.Overlap.pair_row
#print axioms Tuza.Overlap.pair_row
#check Tuza.Overlap.binary_triangle_free
#print axioms Tuza.Overlap.binary_triangle_free

-- Overlap.ValidB
#check Tuza.Overlap.MarkLeg.spoke
#print axioms Tuza.Overlap.MarkLeg.spoke
#check Tuza.Overlap.MarkLeg.unique
#print axioms Tuza.Overlap.MarkLeg.unique
#check Tuza.Overlap.MarkLeg.injective
#print axioms Tuza.Overlap.MarkLeg.injective
#check Tuza.Overlap.MarkLeg.propagate
#print axioms Tuza.Overlap.MarkLeg.propagate
#check Tuza.Overlap.seed_marks
#print axioms Tuza.Overlap.seed_marks
#check Tuza.Overlap.no_two_reserved
#print axioms Tuza.Overlap.no_two_reserved
#check Tuza.Overlap.scheme_valid
#print axioms Tuza.Overlap.scheme_valid

-- Overlap.ReductionB
#check Tuza.Overlap.Page.released
#print axioms Tuza.Overlap.Page.released
#check Tuza.Overlap.private_of_small
#print axioms Tuza.Overlap.private_of_small
#check Tuza.Overlap.reconstruct
#print axioms Tuza.Overlap.reconstruct
#check Tuza.Overlap.reconstructed_bound
#print axioms Tuza.Overlap.reconstructed_bound
#check Tuza.Overlap.theoremB_of_rounding
#print axioms Tuza.Overlap.theoremB_of_rounding

-- Overlap.Fives
#check Tuza.Overlap.faces
#print axioms Tuza.Overlap.faces
#check Tuza.Overlap.face_iff
#print axioms Tuza.Overlap.face_iff
#check Tuza.Overlap.face_valid
#print axioms Tuza.Overlap.face_valid
#check Tuza.Overlap.clique_faces
#print axioms Tuza.Overlap.clique_faces
#check Tuza.Overlap.sides_disjoint_iff
#print axioms Tuza.Overlap.sides_disjoint_iff
#check Tuza.Overlap.split_cover
#print axioms Tuza.Overlap.split_cover
#check Tuza.Overlap.five_certificate
#print axioms Tuza.Overlap.five_certificate
#check Tuza.Overlap.fives
#print axioms Tuza.Overlap.fives
#check Tuza.Overlap.five_iff
#print axioms Tuza.Overlap.five_iff
#check Tuza.Overlap.rest
#print axioms Tuza.Overlap.rest
#check Tuza.Overlap.rest_iff
#print axioms Tuza.Overlap.rest_iff
#check Tuza.Overlap.five_distinct
#print axioms Tuza.Overlap.five_distinct
#check Tuza.Overlap.restore_fives
#print axioms Tuza.Overlap.restore_fives

-- Overlap.Residual
#check Tuza.Overlap.five_cell
#print axioms Tuza.Overlap.five_cell
#check Tuza.Overlap.blocks
#print axioms Tuza.Overlap.blocks
#check Tuza.Overlap.block_iff
#print axioms Tuza.Overlap.block_iff
#check Tuza.Overlap.insideRows
#print axioms Tuza.Overlap.insideRows
#check Tuza.Overlap.inside_iff
#print axioms Tuza.Overlap.inside_iff
#check Tuza.Overlap.exposed_rest
#print axioms Tuza.Overlap.exposed_rest
#check Tuza.Overlap.block_rest
#print axioms Tuza.Overlap.block_rest
#check Tuza.Overlap.residual_partition
#print axioms Tuza.Overlap.residual_partition
#check Tuza.Overlap.residual_cover
#print axioms Tuza.Overlap.residual_cover
#check Tuza.Overlap.taken
#print axioms Tuza.Overlap.taken
#check Tuza.Overlap.availableRows
#print axioms Tuza.Overlap.availableRows
#check Tuza.Overlap.blockLevel
#print axioms Tuza.Overlap.blockLevel
#check Tuza.Overlap.rankScore
#print axioms Tuza.Overlap.rankScore
#check Tuza.Overlap.tagScore
#print axioms Tuza.Overlap.tagScore
#check Tuza.Overlap.actual_optimum
#print axioms Tuza.Overlap.actual_optimum
#check Tuza.Overlap.inside_edges
#print axioms Tuza.Overlap.inside_edges
#check Tuza.Overlap.original_level
#print axioms Tuza.Overlap.original_level

-- Overlap.Fit
#check Tuza.Overlap.OnStar
#print axioms Tuza.Overlap.OnStar
#check Tuza.Overlap.Fits
#print axioms Tuza.Overlap.Fits
#check Tuza.Overlap.one_from_star
#print axioms Tuza.Overlap.one_from_star
#check Tuza.Overlap.star_from_face
#print axioms Tuza.Overlap.star_from_face
#check Tuza.Overlap.double_cross
#print axioms Tuza.Overlap.double_cross
#check Tuza.Overlap.two_pack
#print axioms Tuza.Overlap.two_pack
#check Tuza.Overlap.Fits.realize
#print axioms Tuza.Overlap.Fits.realize
#check Tuza.Overlap.Fits.available
#print axioms Tuza.Overlap.Fits.available

-- Overlap.Ranks
#check Tuza.Overlap.four_intersection
#print axioms Tuza.Overlap.four_intersection
#check Tuza.Overlap.double_necessary
#print axioms Tuza.Overlap.double_necessary
#check Tuza.Overlap.local_necessary
#print axioms Tuza.Overlap.local_necessary
#check Tuza.Overlap.rank_test
#print axioms Tuza.Overlap.rank_test

-- Overlap.History
#check Tuza.Overlap.History
#print axioms Tuza.Overlap.History
#check Tuza.Overlap.Binary.only_closing
#print axioms Tuza.Overlap.Binary.only_closing
#check Tuza.Overlap.History.invariant
#print axioms Tuza.Overlap.History.invariant

-- Overlap.ReductionA
#check Tuza.Overlap.allTagged
#print axioms Tuza.Overlap.allTagged
#check Tuza.Overlap.hold
#print axioms Tuza.Overlap.hold
#check Tuza.Overlap.PlanA
#print axioms Tuza.Overlap.PlanA
#check Tuza.Overlap.PlanA.ready
#print axioms Tuza.Overlap.PlanA.ready
#check Tuza.Overlap.PlanA.bound
#print axioms Tuza.Overlap.PlanA.bound
#check Tuza.Overlap.AllocationConstruction
#print axioms Tuza.Overlap.AllocationConstruction
#check Tuza.Overlap.theoremA_of_allocation
#print axioms Tuza.Overlap.theoremA_of_allocation

-- Overlap.Sparse
#check Tuza.Overlap.neighbors
#print axioms Tuza.Overlap.neighbors
#check Tuza.Overlap.neighbor_iff
#print axioms Tuza.Overlap.neighbor_iff
#check Tuza.Overlap.Stable
#print axioms Tuza.Overlap.Stable
#check Tuza.Overlap.LowDegree
#print axioms Tuza.Overlap.LowDegree
#check Tuza.Overlap.NoComplete
#print axioms Tuza.Overlap.NoComplete
#check Tuza.Overlap.Largest
#print axioms Tuza.Overlap.Largest
#check Tuza.Overlap.largest_exists
#print axioms Tuza.Overlap.largest_exists
#check Tuza.Overlap.Stable.extend
#print axioms Tuza.Overlap.Stable.extend
#check Tuza.Overlap.Largest.dominates
#print axioms Tuza.Overlap.Largest.dominates
#check Tuza.Overlap.privateSet
#print axioms Tuza.Overlap.privateSet
#check Tuza.Overlap.private_avoids
#print axioms Tuza.Overlap.private_avoids
#check Tuza.Overlap.Largest.private_pair
#print axioms Tuza.Overlap.Largest.private_pair
#check Tuza.Overlap.triangle_of_neighbors
#print axioms Tuza.Overlap.triangle_of_neighbors
#check Tuza.Overlap.neighbor_sum
#print axioms Tuza.Overlap.neighbor_sum
#check Tuza.Overlap.Largest.private_bound
#print axioms Tuza.Overlap.Largest.private_bound
#check Tuza.Overlap.stable_triangle_free
#print axioms Tuza.Overlap.stable_triangle_free

-- Overlap.Bonds
#check Tuza.Overlap.bond
#print axioms Tuza.Overlap.bond
#check Tuza.Overlap.neighbor_mono
#print axioms Tuza.Overlap.neighbor_mono
#check Tuza.Overlap.LowDegree.shrink
#print axioms Tuza.Overlap.LowDegree.shrink
#check Tuza.Overlap.NoComplete.shrink
#print axioms Tuza.Overlap.NoComplete.shrink
#check Tuza.Overlap.bond_deg
#print axioms Tuza.Overlap.bond_deg
#check Tuza.Overlap.new_clique_ends
#print axioms Tuza.Overlap.new_clique_ends
#check Tuza.Overlap.bond_obstruction
#print axioms Tuza.Overlap.bond_obstruction

-- Overlap.Unfold
#check Tuza.Overlap.neighbor_split
#print axioms Tuza.Overlap.neighbor_split
#check Tuza.Overlap.one_attachment
#print axioms Tuza.Overlap.one_attachment
#check Tuza.Overlap.Attached
#print axioms Tuza.Overlap.Attached
#check Tuza.Overlap.Attached.room
#print axioms Tuza.Overlap.Attached.room
#check Tuza.Overlap.safe_attachment_pair
#print axioms Tuza.Overlap.safe_attachment_pair
#check Tuza.Overlap.extend_triangle
#print axioms Tuza.Overlap.extend_triangle
#check Tuza.Overlap.stable_subcubic
#print axioms Tuza.Overlap.stable_subcubic

-- Overlap.SafeTriples
#check Tuza.Overlap.Respects
#print axioms Tuza.Overlap.Respects
#check Tuza.Overlap.FreeSlots
#print axioms Tuza.Overlap.FreeSlots
#check Tuza.Overlap.Apart
#print axioms Tuza.Overlap.Apart
#check Tuza.Overlap.Apart.erase
#print axioms Tuza.Overlap.Apart.erase
#check Tuza.Overlap.Stable.unbond
#print axioms Tuza.Overlap.Stable.unbond
#check Tuza.Overlap.Stable.miss
#print axioms Tuza.Overlap.Stable.miss
#check Tuza.Overlap.neighbor_bond_off
#print axioms Tuza.Overlap.neighbor_bond_off
#check Tuza.Overlap.FreeSlots.bond_rest
#print axioms Tuza.Overlap.FreeSlots.bond_rest
#check Tuza.Overlap.Respects.unbond
#print axioms Tuza.Overlap.Respects.unbond
#check Tuza.Overlap.safe_three
#print axioms Tuza.Overlap.safe_three
#check Tuza.Overlap.stable_triples
#print axioms Tuza.Overlap.stable_triples

-- Overlap.Forced
#check Tuza.Overlap.fullDegree
#print axioms Tuza.Overlap.fullDegree
#check Tuza.Overlap.full_four
#print axioms Tuza.Overlap.full_four
#check Tuza.Overlap.triple_debt
#print axioms Tuza.Overlap.triple_debt
#check Tuza.Overlap.bond_debt
#print axioms Tuza.Overlap.bond_debt
#check Tuza.Overlap.touched
#print axioms Tuza.Overlap.touched
#check Tuza.Overlap.SmallRows
#print axioms Tuza.Overlap.SmallRows
#check Tuza.Overlap.apart_bound
#print axioms Tuza.Overlap.apart_bound

-- Overlap.Item
#check Tuza.Overlap.binary_or_ternary_size
#print axioms Tuza.Overlap.binary_or_ternary_size
#check Tuza.Overlap.touched_sub
#print axioms Tuza.Overlap.touched_sub
#check Tuza.Overlap.itemSize
#print axioms Tuza.Overlap.itemSize
#check Tuza.Overlap.item_selection
#print axioms Tuza.Overlap.item_selection

-- Overlap.Slots
#check Tuza.Overlap.pairedSlots
#print axioms Tuza.Overlap.pairedSlots
#check Tuza.Overlap.loadAt
#print axioms Tuza.Overlap.loadAt
#check Tuza.Overlap.Profile
#print axioms Tuza.Overlap.Profile
#check Tuza.Overlap.SlotData
#print axioms Tuza.Overlap.SlotData
#check Tuza.Overlap.paired_subset
#print axioms Tuza.Overlap.paired_subset
#check Tuza.Overlap.slot_credit
#print axioms Tuza.Overlap.slot_credit
#check Tuza.Overlap.slot_budget
#print axioms Tuza.Overlap.slot_budget
#check Tuza.Overlap.projection
#print axioms Tuza.Overlap.projection
#check Tuza.Overlap.projected_union
#print axioms Tuza.Overlap.projected_union
#check Tuza.Overlap.projected_sizes
#print axioms Tuza.Overlap.projected_sizes
#check Tuza.Overlap.slot_selection
#print axioms Tuza.Overlap.slot_selection

-- Overlap.Parity
#check Tuza.Overlap.Tiny
#print axioms Tuza.Overlap.Tiny
#check Tuza.Overlap.TwoColors
#print axioms Tuza.Overlap.TwoColors
#check Tuza.Overlap.Parity
#print axioms Tuza.Overlap.Parity
#check Tuza.Overlap.PathData
#print axioms Tuza.Overlap.PathData
#check Tuza.Overlap.Picks
#print axioms Tuza.Overlap.Picks
#check Tuza.Overlap.TwoColors.shrink
#print axioms Tuza.Overlap.TwoColors.shrink
#check Tuza.Overlap.Parity.shrink
#print axioms Tuza.Overlap.Parity.shrink
#check Tuza.Overlap.bool_chain
#print axioms Tuza.Overlap.bool_chain
#check Tuza.Overlap.TwoColors.noTriangle
#print axioms Tuza.Overlap.TwoColors.noTriangle
#check Tuza.Overlap.Parity.apex
#print axioms Tuza.Overlap.Parity.apex
#check Tuza.Overlap.Parity.between
#print axioms Tuza.Overlap.Parity.between
#check Tuza.Overlap.degree_loss
#print axioms Tuza.Overlap.degree_loss
#check Tuza.Overlap.PathData.top
#print axioms Tuza.Overlap.PathData.top

-- Overlap.Splice
#check Tuza.Overlap.splice
#print axioms Tuza.Overlap.splice
#check Tuza.Overlap.splice_degree
#print axioms Tuza.Overlap.splice_degree
#check Tuza.Overlap.Parity.splice
#print axioms Tuza.Overlap.Parity.splice
#check Tuza.Overlap.PathData.splice_pair
#print axioms Tuza.Overlap.PathData.splice_pair
#check Tuza.Overlap.splice_lift
#print axioms Tuza.Overlap.splice_lift

-- Overlap.Retire
#check Tuza.Overlap.remain
#print axioms Tuza.Overlap.remain
#check Tuza.Overlap.load_mono
#print axioms Tuza.Overlap.load_mono
#check Tuza.Overlap.SlotData.retire
#print axioms Tuza.Overlap.SlotData.retire
#check Tuza.Overlap.PathData.retire
#print axioms Tuza.Overlap.PathData.retire
#check Tuza.Overlap.Stable.join
#print axioms Tuza.Overlap.Stable.join
#check Tuza.Overlap.retire_lift
#print axioms Tuza.Overlap.retire_lift
#check Tuza.Overlap.PathData.cheap
#print axioms Tuza.Overlap.PathData.cheap
#check Tuza.Overlap.neighbor_sub
#print axioms Tuza.Overlap.neighbor_sub
#check Tuza.Overlap.PathData.small_neighbors
#print axioms Tuza.Overlap.PathData.small_neighbors
#check Tuza.Overlap.PathData.shared
#print axioms Tuza.Overlap.PathData.shared

-- Overlap.Joined
#check Tuza.Overlap.joinTerm
#print axioms Tuza.Overlap.joinTerm
#check Tuza.Overlap.joinCost
#print axioms Tuza.Overlap.joinCost
#check Tuza.Overlap.joinOwner
#print axioms Tuza.Overlap.joinOwner
#check Tuza.Overlap.join_load
#print axioms Tuza.Overlap.join_load
#check Tuza.Overlap.join_unchanged
#print axioms Tuza.Overlap.join_unchanged
#check Tuza.Overlap.SlotData.joined
#print axioms Tuza.Overlap.SlotData.joined
#check Tuza.Overlap.joined_sum
#print axioms Tuza.Overlap.joined_sum
#check Tuza.Overlap.costly_pair
#print axioms Tuza.Overlap.costly_pair

-- Overlap.JoinGraph
#check Tuza.Overlap.joinGraph
#print axioms Tuza.Overlap.joinGraph
#check Tuza.Overlap.join_degree
#print axioms Tuza.Overlap.join_degree
#check Tuza.Overlap.join_parity
#print axioms Tuza.Overlap.join_parity
#check Tuza.Overlap.joined_sub
#print axioms Tuza.Overlap.joined_sub
#check Tuza.Overlap.joined_free
#print axioms Tuza.Overlap.joined_free
#check Tuza.Overlap.PathData.joined
#print axioms Tuza.Overlap.PathData.joined

-- Overlap.Paths
#check Tuza.Overlap.joined_lift
#print axioms Tuza.Overlap.joined_lift
#check Tuza.Overlap.path_selection
#print axioms Tuza.Overlap.path_selection

-- Overlap.Cuts
#check Tuza.Overlap.NoCross
#print axioms Tuza.Overlap.NoCross
#check Tuza.Overlap.ConnectedBound
#print axioms Tuza.Overlap.ConnectedBound
#check Tuza.Overlap.ConnectedBound.step
#print axioms Tuza.Overlap.ConnectedBound.step
#check Tuza.Overlap.grow_cut
#print axioms Tuza.Overlap.grow_cut
#check Tuza.Overlap.long_cut
#print axioms Tuza.Overlap.long_cut
#check Tuza.Overlap.TwoColors.bridge
#print axioms Tuza.Overlap.TwoColors.bridge
#check Tuza.Overlap.Parity.bridge
#print axioms Tuza.Overlap.Parity.bridge

-- Overlap.Project
#check Tuza.Overlap.uses
#print axioms Tuza.Overlap.uses
#check Tuza.Overlap.Hits
#print axioms Tuza.Overlap.Hits
#check Tuza.Overlap.LongOn
#print axioms Tuza.Overlap.LongOn
#check Tuza.Overlap.Capacity
#print axioms Tuza.Overlap.Capacity
#check Tuza.Overlap.uses_erase
#print axioms Tuza.Overlap.uses_erase
#check Tuza.Overlap.bond_increase
#print axioms Tuza.Overlap.bond_increase
#check Tuza.Overlap.Capacity.project
#print axioms Tuza.Overlap.Capacity.project
#check Tuza.Overlap.project_selection
#print axioms Tuza.Overlap.project_selection

-- Overlap.OddCore
#check Tuza.Overlap.OddCore
#print axioms Tuza.Overlap.OddCore
#check Tuza.Overlap.find_core
#print axioms Tuza.Overlap.find_core
#check Tuza.Overlap.TwoColors.join
#print axioms Tuza.Overlap.TwoColors.join
#check Tuza.Overlap.OddCore.spread
#print axioms Tuza.Overlap.OddCore.spread
#check Tuza.Overlap.OddCore.some
#print axioms Tuza.Overlap.OddCore.some
#check Tuza.Overlap.OddCore.color
#print axioms Tuza.Overlap.OddCore.color
#check Tuza.Overlap.OddCore.flanks
#print axioms Tuza.Overlap.OddCore.flanks
#check Tuza.Overlap.OddCore.full
#print axioms Tuza.Overlap.OddCore.full
#check Tuza.Overlap.OddCore.size
#print axioms Tuza.Overlap.OddCore.size
#check Tuza.Overlap.OddCore.three
#print axioms Tuza.Overlap.OddCore.three

-- Overlap.Halves
#check Tuza.Overlap.colors_half
#print axioms Tuza.Overlap.colors_half
#check Tuza.Overlap.OddCore.stable_bound
#print axioms Tuza.Overlap.OddCore.stable_bound
#check Tuza.Overlap.OddCore.oddSize
#print axioms Tuza.Overlap.OddCore.oddSize
#check Tuza.Overlap.OddCore.avoid
#print axioms Tuza.Overlap.OddCore.avoid
#check Tuza.Overlap.OddCore.adjacent
#print axioms Tuza.Overlap.OddCore.adjacent

-- Overlap.Board
#check Tuza.Overlap.Bundle
#print axioms Tuza.Overlap.Bundle
#check Tuza.Overlap.Ordinary
#print axioms Tuza.Overlap.Ordinary
#check Tuza.Overlap.UnitSpoke
#print axioms Tuza.Overlap.UnitSpoke
#check Tuza.Overlap.WeightSlots
#print axioms Tuza.Overlap.WeightSlots
#check Tuza.Overlap.Board
#print axioms Tuza.Overlap.Board
#check Tuza.Overlap.binaryGraph
#print axioms Tuza.Overlap.binaryGraph
#check Tuza.Overlap.Bonus
#print axioms Tuza.Overlap.Bonus
#check Tuza.Overlap.Return
#print axioms Tuza.Overlap.Return
#check Tuza.Overlap.Solvable
#print axioms Tuza.Overlap.Solvable
#check Tuza.Overlap.arms
#print axioms Tuza.Overlap.arms
#check Tuza.Overlap.endsOf
#print axioms Tuza.Overlap.endsOf
#check Tuza.Overlap.arms_split
#print axioms Tuza.Overlap.arms_split
#check Tuza.Overlap.arms_sep
#print axioms Tuza.Overlap.arms_sep
#check Tuza.Overlap.arm_counts
#print axioms Tuza.Overlap.arm_counts
#check Tuza.Overlap.arm_weights
#print axioms Tuza.Overlap.arm_weights
#check Tuza.Overlap.Bundle.base
#print axioms Tuza.Overlap.Bundle.base
#check Tuza.Overlap.Bundle.label
#print axioms Tuza.Overlap.Bundle.label
#check Tuza.Overlap.Bundle.notSpoke
#print axioms Tuza.Overlap.Bundle.notSpoke
#check Tuza.Overlap.Board.single
#print axioms Tuza.Overlap.Board.single
#check Tuza.Overlap.Board.fin
#print axioms Tuza.Overlap.Board.fin
#check Tuza.Overlap.Board.slot_bound
#print axioms Tuza.Overlap.Board.slot_bound
#check Tuza.Overlap.Board.ne
#print axioms Tuza.Overlap.Board.ne
#check Tuza.Overlap.Board.noPair
#print axioms Tuza.Overlap.Board.noPair
#check Tuza.Overlap.single_binary
#print axioms Tuza.Overlap.single_binary

-- Overlap.Incidence
#check Tuza.Overlap.contactSum
#print axioms Tuza.Overlap.contactSum
#check Tuza.Overlap.contact_count
#print axioms Tuza.Overlap.contact_count
#check Tuza.Overlap.Board.limit
#print axioms Tuza.Overlap.Board.limit
#check Tuza.Overlap.Board.distinct
#print axioms Tuza.Overlap.Board.distinct
#check Tuza.Overlap.Board.charge
#print axioms Tuza.Overlap.Board.charge
#check Tuza.Overlap.Board.degree
#print axioms Tuza.Overlap.Board.degree
#check Tuza.Overlap.Board.saturated
#print axioms Tuza.Overlap.Board.saturated

-- Overlap.LongB
#check Tuza.Overlap.home
#print axioms Tuza.Overlap.home
#check Tuza.Overlap.at_home
#print axioms Tuza.Overlap.at_home
#check Tuza.Overlap.Board.home_eq
#print axioms Tuza.Overlap.Board.home_eq
#check Tuza.Overlap.awakeLong
#print axioms Tuza.Overlap.awakeLong
#check Tuza.Overlap.toLong
#print axioms Tuza.Overlap.toLong
#check Tuza.Overlap.remainingLong
#print axioms Tuza.Overlap.remainingLong
#check Tuza.Overlap.original_long
#print axioms Tuza.Overlap.original_long
#check Tuza.Overlap.long_count
#print axioms Tuza.Overlap.long_count
#check Tuza.Overlap.image_sum_le_nat
#print axioms Tuza.Overlap.image_sum_le_nat
#check Tuza.Overlap.Board.capacity
#print axioms Tuza.Overlap.Board.capacity
#check Tuza.Overlap.Board.hits
#print axioms Tuza.Overlap.Board.hits

-- Overlap.FinishB
#check Tuza.Overlap.Board.place
#print axioms Tuza.Overlap.Board.place
#check Tuza.Overlap.Board.placed
#print axioms Tuza.Overlap.Board.placed
#check Tuza.Overlap.Board.finish
#print axioms Tuza.Overlap.Board.finish
#check Tuza.Overlap.Board.obstruction
#print axioms Tuza.Overlap.Board.obstruction

-- Overlap.Replace
#check Tuza.Overlap.afterSet
#print axioms Tuza.Overlap.afterSet
#check Tuza.Overlap.afterCost
#print axioms Tuza.Overlap.afterCost
#check Tuza.Overlap.afterSlots
#print axioms Tuza.Overlap.afterSlots
#check Tuza.Overlap.PlanB
#print axioms Tuza.Overlap.PlanB
#check Tuza.Overlap.Mode
#print axioms Tuza.Overlap.Mode
#check Tuza.Overlap.Modes
#print axioms Tuza.Overlap.Modes
#check Tuza.Overlap.PlanB.clear
#print axioms Tuza.Overlap.PlanB.clear
#check Tuza.Overlap.PlanB.fresh
#print axioms Tuza.Overlap.PlanB.fresh
#check Tuza.Overlap.PlanB.cross
#print axioms Tuza.Overlap.PlanB.cross
#check Tuza.Overlap.PlanB.previous
#print axioms Tuza.Overlap.PlanB.previous
#check Tuza.Overlap.PlanB.next
#print axioms Tuza.Overlap.PlanB.next
#check Tuza.Overlap.PlanB.decrease
#print axioms Tuza.Overlap.PlanB.decrease
#check Tuza.Overlap.PlanB.sum
#print axioms Tuza.Overlap.PlanB.sum

-- Overlap.Reverse
#check Tuza.Overlap.Board.restore_hits
#print axioms Tuza.Overlap.Board.restore_hits
#check Tuza.Overlap.PlanB.pending_clear
#print axioms Tuza.Overlap.PlanB.pending_clear
#check Tuza.Overlap.PlanB.pending_new
#print axioms Tuza.Overlap.PlanB.pending_new
#check Tuza.Overlap.PlanB.return_hits
#print axioms Tuza.Overlap.PlanB.return_hits
#check Tuza.Overlap.PlanB.return_slots
#print axioms Tuza.Overlap.PlanB.return_slots
#check Tuza.Overlap.PlanB.return_pending
#print axioms Tuza.Overlap.PlanB.return_pending

-- Overlap.Restore
#check Tuza.Overlap.PlanB.restore
#print axioms Tuza.Overlap.PlanB.restore
#check Tuza.Overlap.Reduces
#print axioms Tuza.Overlap.Reduces
#check Tuza.Overlap.Board.induct
#print axioms Tuza.Overlap.Board.induct

-- Overlap.PairModes
#check Tuza.Overlap.CycleCost
#print axioms Tuza.Overlap.CycleCost
#check Tuza.Overlap.mode_none
#print axioms Tuza.Overlap.mode_none
#check Tuza.Overlap.touched_count
#print axioms Tuza.Overlap.touched_count
#check Tuza.Overlap.PlanB.block_list
#print axioms Tuza.Overlap.PlanB.block_list
#check Tuza.Overlap.PlanB.pair_modes
#print axioms Tuza.Overlap.PlanB.pair_modes

-- Overlap.CoreCost
#check Tuza.Overlap.Board.slot_sum
#print axioms Tuza.Overlap.Board.slot_sum
#check Tuza.Overlap.Board.one_fee
#print axioms Tuza.Overlap.Board.one_fee
#check Tuza.Overlap.Board.two_fee
#print axioms Tuza.Overlap.Board.two_fee
#check Tuza.Overlap.single_plan
#print axioms Tuza.Overlap.single_plan
#check Tuza.Overlap.Board.pair_step
#print axioms Tuza.Overlap.Board.pair_step

-- Overlap.SpokeCore
#check Tuza.Overlap.Board.triangle_bundle
#print axioms Tuza.Overlap.Board.triangle_bundle
#check Tuza.Overlap.Board.common_label
#print axioms Tuza.Overlap.Board.common_label
#check Tuza.Overlap.Board.four_bases
#print axioms Tuza.Overlap.Board.four_bases
#check Tuza.Overlap.two_groups
#print axioms Tuza.Overlap.two_groups
#check Tuza.Overlap.Board.spoke_step
#print axioms Tuza.Overlap.Board.spoke_step

-- Overlap.CoreTriangle
#check Tuza.Overlap.Board.triangle_step
#print axioms Tuza.Overlap.Board.triangle_step
#check Tuza.Overlap.Board.reduce
#print axioms Tuza.Overlap.Board.reduce
#check Tuza.Overlap.Board.solve
#print axioms Tuza.Overlap.Board.solve

-- Overlap.SchemeProof
#check Tuza.Overlap.units
#print axioms Tuza.Overlap.units
#check Tuza.Overlap.initialW
#print axioms Tuza.Overlap.initialW
#check Tuza.Overlap.initialF
#print axioms Tuza.Overlap.initialF
#check Tuza.Overlap.units_under
#print axioms Tuza.Overlap.units_under
#check Tuza.Overlap.units_no_base
#print axioms Tuza.Overlap.units_no_base
#check Tuza.Overlap.initial_board
#print axioms Tuza.Overlap.initial_board
#check Tuza.Overlap.unit_weight
#print axioms Tuza.Overlap.unit_weight
#check Tuza.Overlap.unit_mem
#print axioms Tuza.Overlap.unit_mem
#check Tuza.Overlap.unit_size
#print axioms Tuza.Overlap.unit_size
#check Tuza.Overlap.to_solution
#print axioms Tuza.Overlap.to_solution
#check Tuza.Overlap.solve_schemes
#print axioms Tuza.Overlap.solve_schemes

-- Overlap.TheoremB
#check Tuza.Overlap.theoremB
#print axioms Tuza.Overlap.theoremB

-- Overlap.Requests
#check Tuza.Overlap.Scheme.Requests
#print axioms Tuza.Overlap.Scheme.Requests
#check Tuza.Overlap.slotProfile
#print axioms Tuza.Overlap.slotProfile
#check Tuza.Overlap.RBoard
#print axioms Tuza.Overlap.RBoard
#check Tuza.Overlap.RReturn
#print axioms Tuza.Overlap.RReturn
#check Tuza.Overlap.RSolvable
#print axioms Tuza.Overlap.RSolvable
#check Tuza.Overlap.Bundle.baseReq
#print axioms Tuza.Overlap.Bundle.baseReq
#check Tuza.Overlap.Bundle.labelReq
#print axioms Tuza.Overlap.Bundle.labelReq
#check Tuza.Overlap.Bundle.notSpokeReq
#print axioms Tuza.Overlap.Bundle.notSpokeReq
#check Tuza.Overlap.RBoard.single
#print axioms Tuza.Overlap.RBoard.single
#check Tuza.Overlap.RBoard.fin
#print axioms Tuza.Overlap.RBoard.fin
#check Tuza.Overlap.RBoard.slot_bound
#print axioms Tuza.Overlap.RBoard.slot_bound
#check Tuza.Overlap.RBoard.ne
#print axioms Tuza.Overlap.RBoard.ne

-- Overlap.RequestIncidence
#check Tuza.Overlap.RBoard.limit
#print axioms Tuza.Overlap.RBoard.limit
#check Tuza.Overlap.RBoard.distinct
#print axioms Tuza.Overlap.RBoard.distinct
#check Tuza.Overlap.RBoard.charge
#print axioms Tuza.Overlap.RBoard.charge
#check Tuza.Overlap.RBoard.degree
#print axioms Tuza.Overlap.RBoard.degree
#check Tuza.Overlap.RBoard.saturated
#print axioms Tuza.Overlap.RBoard.saturated
#check Tuza.Overlap.RBoard.home_eq
#print axioms Tuza.Overlap.RBoard.home_eq
#check Tuza.Overlap.request_long
#print axioms Tuza.Overlap.request_long
#check Tuza.Overlap.request_count
#print axioms Tuza.Overlap.request_count
#check Tuza.Overlap.RBoard.capacity
#print axioms Tuza.Overlap.RBoard.capacity
#check Tuza.Overlap.RBoard.hits
#print axioms Tuza.Overlap.RBoard.hits

-- Overlap.RequestFinish
#check Tuza.Overlap.surviving
#print axioms Tuza.Overlap.surviving
#check Tuza.Overlap.RBoard.place
#print axioms Tuza.Overlap.RBoard.place
#check Tuza.Overlap.RBoard.placed
#print axioms Tuza.Overlap.RBoard.placed
#check Tuza.Overlap.RBoard.finish
#print axioms Tuza.Overlap.RBoard.finish
#check Tuza.Overlap.RBoard.obstruction
#print axioms Tuza.Overlap.RBoard.obstruction

-- Overlap.RequestPlan
#check Tuza.Overlap.RPlan
#print axioms Tuza.Overlap.RPlan
#check Tuza.Overlap.RModes
#print axioms Tuza.Overlap.RModes
#check Tuza.Overlap.RPlan.clear
#print axioms Tuza.Overlap.RPlan.clear
#check Tuza.Overlap.RPlan.fresh
#print axioms Tuza.Overlap.RPlan.fresh
#check Tuza.Overlap.RPlan.cross
#print axioms Tuza.Overlap.RPlan.cross
#check Tuza.Overlap.RPlan.previous
#print axioms Tuza.Overlap.RPlan.previous
#check Tuza.Overlap.RPlan.next
#print axioms Tuza.Overlap.RPlan.next
#check Tuza.Overlap.RPlan.decrease
#print axioms Tuza.Overlap.RPlan.decrease
#check Tuza.Overlap.RPlan.sum
#print axioms Tuza.Overlap.RPlan.sum

-- Overlap.RequestReturn
#check Tuza.Overlap.RBoard.restore_hits
#print axioms Tuza.Overlap.RBoard.restore_hits
#check Tuza.Overlap.RPlan.pending_clear
#print axioms Tuza.Overlap.RPlan.pending_clear
#check Tuza.Overlap.RPlan.pending_new
#print axioms Tuza.Overlap.RPlan.pending_new
#check Tuza.Overlap.RPlan.return_hits
#print axioms Tuza.Overlap.RPlan.return_hits
#check Tuza.Overlap.RPlan.return_slots
#print axioms Tuza.Overlap.RPlan.return_slots
#check Tuza.Overlap.RPlan.return_pending
#print axioms Tuza.Overlap.RPlan.return_pending
#check Tuza.Overlap.RPlan.restore
#print axioms Tuza.Overlap.RPlan.restore
#check Tuza.Overlap.RReduces
#print axioms Tuza.Overlap.RReduces
#check Tuza.Overlap.RBoard.induct
#print axioms Tuza.Overlap.RBoard.induct

-- Overlap.ShortRuns
#check Tuza.Overlap.OddCore.other
#print axioms Tuza.Overlap.OddCore.other
#check Tuza.Overlap.OddCore.only
#print axioms Tuza.Overlap.OddCore.only
#check Tuza.Overlap.OddCore.noSquare
#print axioms Tuza.Overlap.OddCore.noSquare
#check Tuza.Overlap.OddCore.noTri
#print axioms Tuza.Overlap.OddCore.noTri
#check Tuza.Overlap.OddCore.run
#print axioms Tuza.Overlap.OddCore.run

-- Overlap.RequestCosts
#check Tuza.Overlap.RBoard.no_heavy_triangle
#print axioms Tuza.Overlap.RBoard.no_heavy_triangle
#check Tuza.Overlap.RBoard.must_low
#print axioms Tuza.Overlap.RBoard.must_low
#check Tuza.Overlap.RBoard.carry
#print axioms Tuza.Overlap.RBoard.carry
#check Tuza.Overlap.RBoard.feeOne
#print axioms Tuza.Overlap.RBoard.feeOne
#check Tuza.Overlap.RBoard.feeTwo
#print axioms Tuza.Overlap.RBoard.feeTwo

-- Overlap.RequestSteps
#check Tuza.Overlap.req_none
#print axioms Tuza.Overlap.req_none
#check Tuza.Overlap.RPlan.block_list
#print axioms Tuza.Overlap.RPlan.block_list
#check Tuza.Overlap.RPlan.pair_modes
#print axioms Tuza.Overlap.RPlan.pair_modes
#check Tuza.Overlap.RBoard.pair_step
#print axioms Tuza.Overlap.RBoard.pair_step
#check Tuza.Overlap.RBoard.reduce
#print axioms Tuza.Overlap.RBoard.reduce
#check Tuza.Overlap.RBoard.solve
#print axioms Tuza.Overlap.RBoard.solve

-- Overlap.RequestProof
#check Tuza.Overlap.requestW
#print axioms Tuza.Overlap.requestW
#check Tuza.Overlap.Scheme.ASolution
#print axioms Tuza.Overlap.Scheme.ASolution
#check Tuza.Overlap.units_no_reserved
#print axioms Tuza.Overlap.units_no_reserved
#check Tuza.Overlap.request_board
#print axioms Tuza.Overlap.request_board
#check Tuza.Overlap.request_weight
#print axioms Tuza.Overlap.request_weight
#check Tuza.Overlap.request_size
#print axioms Tuza.Overlap.request_size
#check Tuza.Overlap.request_result
#print axioms Tuza.Overlap.request_result
#check Tuza.Overlap.solve_requests
#print axioms Tuza.Overlap.solve_requests

-- Overlap.Peak
#check Tuza.Overlap.tags
#print axioms Tuza.Overlap.tags
#check Tuza.Overlap.ordinary
#print axioms Tuza.Overlap.ordinary
#check Tuza.Overlap.tagged
#print axioms Tuza.Overlap.tagged
#check Tuza.Overlap.ext_tri
#print axioms Tuza.Overlap.ext_tri
#check Tuza.Overlap.ext_sz
#print axioms Tuza.Overlap.ext_sz
#check Tuza.Overlap.graph_iff
#print axioms Tuza.Overlap.graph_iff
#check Tuza.Overlap.in_tag
#print axioms Tuza.Overlap.in_tag
#check Tuza.Overlap.tag_unique
#print axioms Tuza.Overlap.tag_unique
#check Tuza.Overlap.plain
#print axioms Tuza.Overlap.plain
#check Tuza.Overlap.tag_score
#print axioms Tuza.Overlap.tag_score
#check Tuza.Overlap.score
#print axioms Tuza.Overlap.score
#check Tuza.Overlap.Peak
#print axioms Tuza.Overlap.Peak
#check Tuza.Overlap.peak_exists
#print axioms Tuza.Overlap.peak_exists
#check Tuza.Overlap.Peak.lower
#print axioms Tuza.Overlap.Peak.lower
#check Tuza.Overlap.Peak.test
#print axioms Tuza.Overlap.Peak.test

-- Overlap.Critical
#check Tuza.Overlap.ranks_compare
#print axioms Tuza.Overlap.ranks_compare
#check Tuza.Overlap.level_mono
#print axioms Tuza.Overlap.level_mono
#check Tuza.Overlap.unattacked
#print axioms Tuza.Overlap.unattacked
#check Tuza.Overlap.Single
#print axioms Tuza.Overlap.Single
#check Tuza.Overlap.Critical
#print axioms Tuza.Overlap.Critical
#check Tuza.Overlap.single_good
#print axioms Tuza.Overlap.single_good
#check Tuza.Overlap.Critical.gain
#print axioms Tuza.Overlap.Critical.gain
#check Tuza.Overlap.Critical.same
#print axioms Tuza.Overlap.Critical.same
#check Tuza.Overlap.Critical.same_tag
#print axioms Tuza.Overlap.Critical.same_tag

-- Overlap.Destinations
#check Tuza.Overlap.all_info
#print axioms Tuza.Overlap.all_info
#check Tuza.Overlap.tagContact
#print axioms Tuza.Overlap.tagContact
#check Tuza.Overlap.priority
#print axioms Tuza.Overlap.priority
#check Tuza.Overlap.urgent
#print axioms Tuza.Overlap.urgent
#check Tuza.Overlap.Peak.priority_eq
#print axioms Tuza.Overlap.Peak.priority_eq
#check Tuza.Overlap.destinations
#print axioms Tuza.Overlap.destinations

-- Overlap.Awards
#check Tuza.Overlap.Award
#print axioms Tuza.Overlap.Award
#check Tuza.Overlap.awards
#print axioms Tuza.Overlap.awards
#check Tuza.Overlap.Star
#print axioms Tuza.Overlap.Star
#check Tuza.Overlap.Star.sub
#print axioms Tuza.Overlap.Star.sub
#check Tuza.Overlap.Release
#print axioms Tuza.Overlap.Release
#check Tuza.Overlap.Policy
#print axioms Tuza.Overlap.Policy

-- Overlap.Opposite
#check Tuza.Overlap.opp
#print axioms Tuza.Overlap.opp
#check Tuza.Overlap.held_sub
#print axioms Tuza.Overlap.held_sub
#check Tuza.Overlap.graph_of_single
#print axioms Tuza.Overlap.graph_of_single
#check Tuza.Overlap.opp_edge
#print axioms Tuza.Overlap.opp_edge
#check Tuza.Overlap.opp_mem
#print axioms Tuza.Overlap.opp_mem
#check Tuza.Overlap.opp_sub
#print axioms Tuza.Overlap.opp_sub
#check Tuza.Overlap.opp_other
#print axioms Tuza.Overlap.opp_other
#check Tuza.Overlap.opp_ne
#print axioms Tuza.Overlap.opp_ne
#check Tuza.Overlap.opp_card
#print axioms Tuza.Overlap.opp_card
#check Tuza.Overlap.opp_cover
#print axioms Tuza.Overlap.opp_cover
#check Tuza.Overlap.in_faces
#print axioms Tuza.Overlap.in_faces
#check Tuza.Overlap.pair_pay
#print axioms Tuza.Overlap.pair_pay
#check Tuza.Overlap.single_level
#print axioms Tuza.Overlap.single_level
#check Tuza.Overlap.have_center
#print axioms Tuza.Overlap.have_center
#check Tuza.Overlap.small_star
#print axioms Tuza.Overlap.small_star
#check Tuza.Overlap.single_bad
#print axioms Tuza.Overlap.single_bad
#check Tuza.Overlap.three_adjacent
#print axioms Tuza.Overlap.three_adjacent
#check Tuza.Overlap.weak_two
#print axioms Tuza.Overlap.weak_two

-- Overlap.BadSingles
#check Tuza.Overlap.Funded
#print axioms Tuza.Overlap.Funded
#check Tuza.Overlap.fund_fixed
#print axioms Tuza.Overlap.fund_fixed
#check Tuza.Overlap.extra_purchase
#print axioms Tuza.Overlap.extra_purchase
#check Tuza.Overlap.single_cost
#print axioms Tuza.Overlap.single_cost
#check Tuza.Overlap.bad_funded
#print axioms Tuza.Overlap.bad_funded

-- Overlap.Rays
#check Tuza.Overlap.ray
#print axioms Tuza.Overlap.ray
#check Tuza.Overlap.ray_mem
#print axioms Tuza.Overlap.ray_mem
#check Tuza.Overlap.ray_size
#print axioms Tuza.Overlap.ray_size
#check Tuza.Overlap.opp_through
#print axioms Tuza.Overlap.opp_through
#check Tuza.Overlap.opp_off
#print axioms Tuza.Overlap.opp_off
#check Tuza.Overlap.opp_away
#print axioms Tuza.Overlap.opp_away
#check Tuza.Overlap.two_pairs
#print axioms Tuza.Overlap.two_pairs
#check Tuza.Overlap.survive_one
#print axioms Tuza.Overlap.survive_one

-- Overlap.SingleFund
#check Tuza.Overlap.single_funded
#print axioms Tuza.Overlap.single_funded

-- Overlap.Wings
#check Tuza.Overlap.Double
#print axioms Tuza.Overlap.Double
#check Tuza.Overlap.wing
#print axioms Tuza.Overlap.wing
#check Tuza.Overlap.wings
#print axioms Tuza.Overlap.wings
#check Tuza.Overlap.bar
#print axioms Tuza.Overlap.bar
#check Tuza.Overlap.Double.flip
#print axioms Tuza.Overlap.Double.flip
#check Tuza.Overlap.Double.core
#print axioms Tuza.Overlap.Double.core
#check Tuza.Overlap.Double.choose
#print axioms Tuza.Overlap.Double.choose
#check Tuza.Overlap.Double.taken_sub
#print axioms Tuza.Overlap.Double.taken_sub
#check Tuza.Overlap.Double.wing_size
#print axioms Tuza.Overlap.Double.wing_size
#check Tuza.Overlap.Double.wings_size
#print axioms Tuza.Overlap.Double.wings_size
#check Tuza.Overlap.Double.wings_sub
#print axioms Tuza.Overlap.Double.wings_sub
#check Tuza.Overlap.Double.cross
#print axioms Tuza.Overlap.Double.cross
#check Tuza.Overlap.Double.bar_in
#print axioms Tuza.Overlap.Double.bar_in
#check Tuza.Overlap.Double.bar_only
#print axioms Tuza.Overlap.Double.bar_only
#check Tuza.Overlap.Double.on_bar
#print axioms Tuza.Overlap.Double.on_bar
#check Tuza.Overlap.Double.bar_ne
#print axioms Tuza.Overlap.Double.bar_ne
#check Tuza.Overlap.Double.bar_split
#print axioms Tuza.Overlap.Double.bar_split

-- Overlap.DoubleCover
#check Tuza.Overlap.bars
#print axioms Tuza.Overlap.bars
#check Tuza.Overlap.doubleBill
#print axioms Tuza.Overlap.doubleBill
#check Tuza.Overlap.swap_core
#print axioms Tuza.Overlap.swap_core
#check Tuza.Overlap.Double.bars_sub
#print axioms Tuza.Overlap.Double.bars_sub
#check Tuza.Overlap.Double.bars_size
#print axioms Tuza.Overlap.Double.bars_size
#check Tuza.Overlap.Double.on_bars
#print axioms Tuza.Overlap.Double.on_bars
#check Tuza.Overlap.Double.one
#print axioms Tuza.Overlap.Double.one
#check Tuza.Overlap.Double.two
#print axioms Tuza.Overlap.Double.two
#check Tuza.Overlap.Double.low
#print axioms Tuza.Overlap.Double.low
#check Tuza.Overlap.Double.cover
#print axioms Tuza.Overlap.Double.cover

-- Overlap.DoubleFund
#check Tuza.Overlap.Double.four
#print axioms Tuza.Overlap.Double.four
#check Tuza.Overlap.Double.funded_high
#print axioms Tuza.Overlap.Double.funded_high
#check Tuza.Overlap.Double.funded
#print axioms Tuza.Overlap.Double.funded
#check Tuza.Overlap.funded
#print axioms Tuza.Overlap.funded

-- Overlap.Contract
#check Tuza.Overlap.Contract
#print axioms Tuza.Overlap.Contract
#check Tuza.Overlap.contract_exists
#print axioms Tuza.Overlap.contract_exists
#check Tuza.Overlap.Contract.prepay
#print axioms Tuza.Overlap.Contract.prepay
#check Tuza.Overlap.Contract.alerts
#print axioms Tuza.Overlap.Contract.alerts
#check Tuza.Overlap.Contract.calls
#print axioms Tuza.Overlap.Contract.calls
#check Tuza.Overlap.Contract.rows
#print axioms Tuza.Overlap.Contract.rows
#check Tuza.Overlap.Contract.danger
#print axioms Tuza.Overlap.Contract.danger
#check Tuza.Overlap.Contract.demand
#print axioms Tuza.Overlap.Contract.demand
#check Tuza.Overlap.Contract.info
#print axioms Tuza.Overlap.Contract.info
#check Tuza.Overlap.Contract.alert_info
#print axioms Tuza.Overlap.Contract.alert_info
#check Tuza.Overlap.Contract.alarm
#print axioms Tuza.Overlap.Contract.alarm
#check Tuza.Overlap.Contract.call
#print axioms Tuza.Overlap.Contract.call
#check Tuza.Overlap.Contract.call_tag
#print axioms Tuza.Overlap.Contract.call_tag
#check Tuza.Overlap.Contract.demand_le
#print axioms Tuza.Overlap.Contract.demand_le
#check Tuza.Overlap.Contract.contact_ordinary
#print axioms Tuza.Overlap.Contract.contact_ordinary
#check Tuza.Overlap.Contract.danger_tag
#print axioms Tuza.Overlap.Contract.danger_tag
#check Tuza.Overlap.Contract.unique
#print axioms Tuza.Overlap.Contract.unique
#check Tuza.Overlap.Contract.sub
#print axioms Tuza.Overlap.Contract.sub
#check Tuza.Overlap.Contract.sz
#print axioms Tuza.Overlap.Contract.sz
#check Tuza.Overlap.Contract.ocard
#print axioms Tuza.Overlap.Contract.ocard

-- Overlap.Scene
#check Tuza.Overlap.Scene
#print axioms Tuza.Overlap.Scene
#check Tuza.Overlap.Contract.scene
#print axioms Tuza.Overlap.Contract.scene
#check Tuza.Overlap.Scene.sizes
#print axioms Tuza.Overlap.Scene.sizes
#check Tuza.Overlap.Scene.sub
#print axioms Tuza.Overlap.Scene.sub
#check Tuza.Overlap.Scene.frame
#print axioms Tuza.Overlap.Scene.frame
#check Tuza.Overlap.scene_two
#print axioms Tuza.Overlap.scene_two
#check Tuza.Overlap.Binary.owners_neA
#print axioms Tuza.Overlap.Binary.owners_neA
#check Tuza.Overlap.Page.avoidsA
#print axioms Tuza.Overlap.Page.avoidsA
#check Tuza.Overlap.Page.unique_againstA
#print axioms Tuza.Overlap.Page.unique_againstA
#check Tuza.Overlap.Page.no_bothA
#print axioms Tuza.Overlap.Page.no_bothA
#check Tuza.Overlap.Page.adj_forces_baseA
#print axioms Tuza.Overlap.Page.adj_forces_baseA
#check Tuza.Overlap.Page.no_tip_in_ownerA
#print axioms Tuza.Overlap.Page.no_tip_in_ownerA
#check Tuza.Overlap.Page.shared_pointA
#print axioms Tuza.Overlap.Page.shared_pointA
#check Tuza.Overlap.Rooted.same_spokeA
#print axioms Tuza.Overlap.Rooted.same_spokeA
#check Tuza.Overlap.Binary.only_closingA
#print axioms Tuza.Overlap.Binary.only_closingA
#check Tuza.Overlap.Batch.liftA
#print axioms Tuza.Overlap.Batch.liftA

-- Overlap.Losses
#check Tuza.Overlap.Contract.Drop
#print axioms Tuza.Overlap.Contract.Drop
#check Tuza.Overlap.Contract.Debit
#print axioms Tuza.Overlap.Contract.Debit
#check Tuza.Overlap.Contract.incoming
#print axioms Tuza.Overlap.Contract.incoming
#check Tuza.Overlap.Contract.trouble
#print axioms Tuza.Overlap.Contract.trouble
#check Tuza.Overlap.Contract.book
#print axioms Tuza.Overlap.Contract.book
#check Tuza.Overlap.Contract.balance
#print axioms Tuza.Overlap.Contract.balance
#check Tuza.Overlap.Contract.balance0
#print axioms Tuza.Overlap.Contract.balance0
#check Tuza.Overlap.Contract.balance1
#print axioms Tuza.Overlap.Contract.balance1
#check Tuza.Overlap.Contract.improve
#print axioms Tuza.Overlap.Contract.improve
#check Tuza.Overlap.Contract.recover
#print axioms Tuza.Overlap.Contract.recover

-- Overlap.Attachments
#check Tuza.Overlap.Contract.Linked
#print axioms Tuza.Overlap.Contract.Linked
#check Tuza.Overlap.Contract.away
#print axioms Tuza.Overlap.Contract.away
#check Tuza.Overlap.Contract.source_gain
#print axioms Tuza.Overlap.Contract.source_gain
#check Tuza.Overlap.Contract.point
#print axioms Tuza.Overlap.Contract.point
#check Tuza.Overlap.Contract.attached_star
#print axioms Tuza.Overlap.Contract.attached_star
#check Tuza.Overlap.Contract.one_star
#print axioms Tuza.Overlap.Contract.one_star
#check Tuza.Overlap.Contract.book_one
#print axioms Tuza.Overlap.Contract.book_one
#check Tuza.Overlap.Contract.book_two
#print axioms Tuza.Overlap.Contract.book_two
#check Tuza.Overlap.Contract.zero_charge
#print axioms Tuza.Overlap.Contract.zero_charge
#check Tuza.Overlap.Contract.page_charge
#print axioms Tuza.Overlap.Contract.page_charge
#check Tuza.Overlap.Contract.requested_page
#print axioms Tuza.Overlap.Contract.requested_page
#check Tuza.Overlap.Contract.page_tags
#print axioms Tuza.Overlap.Contract.page_tags

-- Overlap.Credits
#check Tuza.Overlap.Contract.isolated
#print axioms Tuza.Overlap.Contract.isolated
#check Tuza.Overlap.Contract.recipient
#print axioms Tuza.Overlap.Contract.recipient
#check Tuza.Overlap.Contract.sent
#print axioms Tuza.Overlap.Contract.sent
#check Tuza.Overlap.Contract.invoices
#print axioms Tuza.Overlap.Contract.invoices
#check Tuza.Overlap.Contract.credits
#print axioms Tuza.Overlap.Contract.credits
#check Tuza.Overlap.Contract.page_invoice
#print axioms Tuza.Overlap.Contract.page_invoice
#check Tuza.Overlap.Contract.row_credit
#print axioms Tuza.Overlap.Contract.row_credit
#check Tuza.Overlap.Contract.page_credit
#print axioms Tuza.Overlap.Contract.page_credit
#check Tuza.Overlap.Contract.danger_unique
#print axioms Tuza.Overlap.Contract.danger_unique
#check Tuza.Overlap.Contract.credits_bound
#print axioms Tuza.Overlap.Contract.credits_bound
#check Tuza.Overlap.Contract.pages
#print axioms Tuza.Overlap.Contract.pages
#check Tuza.Overlap.Contract.page_mem
#print axioms Tuza.Overlap.Contract.page_mem
#check Tuza.Overlap.Contract.pages_plain
#print axioms Tuza.Overlap.Contract.pages_plain
#check Tuza.Overlap.Contract.many_pages
#print axioms Tuza.Overlap.Contract.many_pages

-- Overlap.Modes
#check Tuza.Overlap.Contract.Live
#print axioms Tuza.Overlap.Contract.Live
#check Tuza.Overlap.Contract.Extra
#print axioms Tuza.Overlap.Contract.Extra
#check Tuza.Overlap.Contract.Sp
#print axioms Tuza.Overlap.Contract.Sp
#check Tuza.Overlap.Contract.Live.small
#print axioms Tuza.Overlap.Contract.Live.small
#check Tuza.Overlap.Contract.Live.cheap
#print axioms Tuza.Overlap.Contract.Live.cheap
#check Tuza.Overlap.Contract.Sp.base
#print axioms Tuza.Overlap.Contract.Sp.base
#check Tuza.Overlap.Contract.Sp.side
#print axioms Tuza.Overlap.Contract.Sp.side
#check Tuza.Overlap.Contract.Sp.diff
#print axioms Tuza.Overlap.Contract.Sp.diff
#check Tuza.Overlap.Contract.Sp.base_eq
#print axioms Tuza.Overlap.Contract.Sp.base_eq
#check Tuza.Overlap.Contract.Sp.same_owner
#print axioms Tuza.Overlap.Contract.Sp.same_owner
#check Tuza.Overlap.Contract.Sp.source
#print axioms Tuza.Overlap.Contract.Sp.source
#check Tuza.Overlap.Contract.Sp.tag_le
#print axioms Tuza.Overlap.Contract.Sp.tag_le
#check Tuza.Overlap.Contract.Sp.page_tag
#print axioms Tuza.Overlap.Contract.Sp.page_tag
#check Tuza.Overlap.Contract.Sp.alarm_le
#print axioms Tuza.Overlap.Contract.Sp.alarm_le
#check Tuza.Overlap.Contract.Sp.remember
#print axioms Tuza.Overlap.Contract.Sp.remember
#check Tuza.Overlap.Contract.Sp.no_charge
#print axioms Tuza.Overlap.Contract.Sp.no_charge
#check Tuza.Overlap.Contract.binary_clean
#print axioms Tuza.Overlap.Contract.binary_clean

-- Overlap.Sources
#check Tuza.Overlap.Contract.distinct_sources
#print axioms Tuza.Overlap.Contract.distinct_sources
#check Tuza.Overlap.Contract.no_aux_pair
#print axioms Tuza.Overlap.Contract.no_aux_pair
#check Tuza.Overlap.Contract.Sp.alarm_only
#print axioms Tuza.Overlap.Contract.Sp.alarm_only
#check Tuza.Overlap.Contract.Sp.alarm_avoids
#print axioms Tuza.Overlap.Contract.Sp.alarm_avoids
#check Tuza.Overlap.Contract.Sp.active_tags
#print axioms Tuza.Overlap.Contract.Sp.active_tags

-- Overlap.Genuine
#check Tuza.Overlap.Contract.three_debit
#print axioms Tuza.Overlap.Contract.three_debit
#check Tuza.Overlap.Contract.must_meet
#print axioms Tuza.Overlap.Contract.must_meet
#check Tuza.Overlap.Contract.genuine_pair
#print axioms Tuza.Overlap.Contract.genuine_pair

-- Overlap.Mixed
#check Tuza.Overlap.Contract.mixed_no_gain
#print axioms Tuza.Overlap.Contract.mixed_no_gain
#check Tuza.Overlap.Contract.force_tag
#print axioms Tuza.Overlap.Contract.force_tag
#check Tuza.Overlap.Contract.mixed_three
#print axioms Tuza.Overlap.Contract.mixed_three

-- Overlap.Virtual
#check Tuza.Overlap.Contract.pin
#print axioms Tuza.Overlap.Contract.pin
#check Tuza.Overlap.Contract.Fourth
#print axioms Tuza.Overlap.Contract.Fourth
#check Tuza.Overlap.Contract.Fourth.same
#print axioms Tuza.Overlap.Contract.Fourth.same
#check Tuza.Overlap.Contract.Virtual
#print axioms Tuza.Overlap.Contract.Virtual
#check Tuza.Overlap.Contract.Virtual.tip_eq
#print axioms Tuza.Overlap.Contract.Virtual.tip_eq
#check Tuza.Overlap.Contract.Virtual.guide
#print axioms Tuza.Overlap.Contract.Virtual.guide
#check Tuza.Overlap.Contract.Virtual.face
#print axioms Tuza.Overlap.Contract.Virtual.face
#check Tuza.Overlap.Contract.Virtual.release
#print axioms Tuza.Overlap.Contract.Virtual.release

-- Overlap.MixedLeg
#check Tuza.Overlap.Contract.mixed_leg
#print axioms Tuza.Overlap.Contract.mixed_leg
#check Tuza.Overlap.Contract.mixed_pair
#print axioms Tuza.Overlap.Contract.mixed_pair

-- Overlap.Hubs
#check Tuza.Overlap.Contract.Hub
#print axioms Tuza.Overlap.Contract.Hub
#check Tuza.Overlap.Contract.from_real
#print axioms Tuza.Overlap.Contract.from_real
#check Tuza.Overlap.Contract.from_extra
#print axioms Tuza.Overlap.Contract.from_extra
#check Tuza.Overlap.Contract.partners
#print axioms Tuza.Overlap.Contract.partners
#check Tuza.Overlap.Contract.Hub.xi
#print axioms Tuza.Overlap.Contract.Hub.xi
#check Tuza.Overlap.Contract.Hub.xd
#print axioms Tuza.Overlap.Contract.Hub.xd
#check Tuza.Overlap.Contract.Hub.db
#print axioms Tuza.Overlap.Contract.Hub.db
#check Tuza.Overlap.Contract.Hub.face
#print axioms Tuza.Overlap.Contract.Hub.face
#check Tuza.Overlap.Contract.Hub.leg
#print axioms Tuza.Overlap.Contract.Hub.leg
#check Tuza.Overlap.Contract.Hub.tip
#print axioms Tuza.Overlap.Contract.Hub.tip
#check Tuza.Overlap.Contract.Hub.root
#print axioms Tuza.Overlap.Contract.Hub.root
#check Tuza.Overlap.Contract.Hub.arm
#print axioms Tuza.Overlap.Contract.Hub.arm
#check Tuza.Overlap.Contract.Hub.nonadj
#print axioms Tuza.Overlap.Contract.Hub.nonadj
#check Tuza.Overlap.Contract.Hub.other
#print axioms Tuza.Overlap.Contract.Hub.other
#check Tuza.Overlap.Contract.Hub.only_arm
#print axioms Tuza.Overlap.Contract.Hub.only_arm

-- Overlap.Intersections
#check Tuza.Overlap.Contract.binary_apart
#print axioms Tuza.Overlap.Contract.binary_apart
#check Tuza.Overlap.Contract.Hub.partner_ne
#print axioms Tuza.Overlap.Contract.Hub.partner_ne
#check Tuza.Overlap.Contract.Hub.notOn
#print axioms Tuza.Overlap.Contract.Hub.notOn
#check Tuza.Overlap.Contract.page_new
#print axioms Tuza.Overlap.Contract.page_new
#check Tuza.Overlap.Contract.across
#print axioms Tuza.Overlap.Contract.across
#check Tuza.Overlap.Contract.Hub.face_diff
#print axioms Tuza.Overlap.Contract.Hub.face_diff
#check Tuza.Overlap.Contract.Hub.no_other_leg
#print axioms Tuza.Overlap.Contract.Hub.no_other_leg
#check Tuza.Overlap.Contract.pages_apart
#print axioms Tuza.Overlap.Contract.pages_apart

-- Overlap.Fork
#check Tuza.Overlap.Contract.Fork
#print axioms Tuza.Overlap.Contract.Fork
#check Tuza.Overlap.Contract.Hub.third
#print axioms Tuza.Overlap.Contract.Hub.third
#check Tuza.Overlap.Contract.Hub.new_point
#print axioms Tuza.Overlap.Contract.Hub.new_point
#check Tuza.Overlap.Contract.Hub.far
#print axioms Tuza.Overlap.Contract.Hub.far
#check Tuza.Overlap.Contract.Fork.rev
#print axioms Tuza.Overlap.Contract.Fork.rev
#check Tuza.Overlap.Contract.Fork.real
#print axioms Tuza.Overlap.Contract.Fork.real
#check Tuza.Overlap.Contract.Fork.real'
#print axioms Tuza.Overlap.Contract.Fork.real'
#check Tuza.Overlap.Contract.Fork.jk
#print axioms Tuza.Overlap.Contract.Fork.jk
#check Tuza.Overlap.Contract.Fork.deletions
#print axioms Tuza.Overlap.Contract.Fork.deletions
#check Tuza.Overlap.Contract.Fork.batch
#print axioms Tuza.Overlap.Contract.Fork.batch

-- Overlap.NoFork
#check Tuza.Overlap.Contract.Fork.stars
#print axioms Tuza.Overlap.Contract.Fork.stars
#check Tuza.Overlap.Contract.Fork.debit
#print axioms Tuza.Overlap.Contract.Fork.debit
#check Tuza.Overlap.Contract.Fork.gain
#print axioms Tuza.Overlap.Contract.Fork.gain
#check Tuza.Overlap.Contract.Fork.impossible
#print axioms Tuza.Overlap.Contract.Fork.impossible
#check Tuza.Overlap.Contract.one_arm
#print axioms Tuza.Overlap.Contract.one_arm

-- Overlap.Labels
#check Tuza.Overlap.Contract.Seed
#print axioms Tuza.Overlap.Contract.Seed
#check Tuza.Overlap.Contract.label
#print axioms Tuza.Overlap.Contract.label
#check Tuza.Overlap.Contract.bases
#print axioms Tuza.Overlap.Contract.bases
#check Tuza.Overlap.Contract.Seed.same
#print axioms Tuza.Overlap.Contract.Seed.same
#check Tuza.Overlap.Contract.Seed.diff
#print axioms Tuza.Overlap.Contract.Seed.diff
#check Tuza.Overlap.Contract.Seed.through
#print axioms Tuza.Overlap.Contract.Seed.through
#check Tuza.Overlap.Contract.Seed.packed
#print axioms Tuza.Overlap.Contract.Seed.packed
#check Tuza.Overlap.Contract.label.unique
#print axioms Tuza.Overlap.Contract.label.unique
#check Tuza.Overlap.Contract.base_iff
#print axioms Tuza.Overlap.Contract.base_iff
#check Tuza.Overlap.Contract.distinct_names
#print axioms Tuza.Overlap.Contract.distinct_names
#check Tuza.Overlap.Contract.run_bound
#print axioms Tuza.Overlap.Contract.run_bound

-- Overlap.OwnerScheme
#check Tuza.Overlap.Contract.loose
#print axioms Tuza.Overlap.Contract.loose
#check Tuza.Overlap.Contract.arms
#print axioms Tuza.Overlap.Contract.arms
#check Tuza.Overlap.Contract.terminals
#print axioms Tuza.Overlap.Contract.terminals
#check Tuza.Overlap.Contract.Needs
#print axioms Tuza.Overlap.Contract.Needs
#check Tuza.Overlap.Contract.slotted
#print axioms Tuza.Overlap.Contract.slotted
#check Tuza.Overlap.Contract.clauses
#print axioms Tuza.Overlap.Contract.clauses
#check Tuza.Overlap.Contract.scheme
#print axioms Tuza.Overlap.Contract.scheme
#check Tuza.Overlap.Contract.slot_iff
#print axioms Tuza.Overlap.Contract.slot_iff
#check Tuza.Overlap.Contract.arm_iff
#print axioms Tuza.Overlap.Contract.arm_iff
#check Tuza.Overlap.Contract.high_iff
#print axioms Tuza.Overlap.Contract.high_iff
#check Tuza.Overlap.Contract.slot_high
#print axioms Tuza.Overlap.Contract.slot_high
#check Tuza.Overlap.Contract.arm_sp
#print axioms Tuza.Overlap.Contract.arm_sp
#check Tuza.Overlap.Contract.spoke_iff
#print axioms Tuza.Overlap.Contract.spoke_iff
#check Tuza.Overlap.Contract.loose_sub
#print axioms Tuza.Overlap.Contract.loose_sub
#check Tuza.Overlap.Contract.arm_sub
#print axioms Tuza.Overlap.Contract.arm_sub
#check Tuza.Overlap.Contract.high_sub
#print axioms Tuza.Overlap.Contract.high_sub
#check Tuza.Overlap.Contract.loose_var
#print axioms Tuza.Overlap.Contract.loose_var
#check Tuza.Overlap.Contract.loose_packed
#print axioms Tuza.Overlap.Contract.loose_packed
#check Tuza.Overlap.Contract.loose_plain
#print axioms Tuza.Overlap.Contract.loose_plain
#check Tuza.Overlap.Contract.loose_no_page
#print axioms Tuza.Overlap.Contract.loose_no_page
#check Tuza.Overlap.Contract.kinds
#print axioms Tuza.Overlap.Contract.kinds
#check Tuza.Overlap.Contract.slots
#print axioms Tuza.Overlap.Contract.slots
#check Tuza.Overlap.Contract.apart
#print axioms Tuza.Overlap.Contract.apart

-- Overlap.OwnerIncidence
#check Tuza.Overlap.Contract.clause_iff
#print axioms Tuza.Overlap.Contract.clause_iff
#check Tuza.Overlap.Contract.pair_row
#print axioms Tuza.Overlap.Contract.pair_row
#check Tuza.Overlap.Contract.as_binary
#print axioms Tuza.Overlap.Contract.as_binary
#check Tuza.Overlap.Contract.incidence
#print axioms Tuza.Overlap.Contract.incidence
#check Tuza.Overlap.Contract.on_owner
#print axioms Tuza.Overlap.Contract.on_owner
#check Tuza.Overlap.Contract.owners_in
#print axioms Tuza.Overlap.Contract.owners_in
#check Tuza.Overlap.Contract.two
#print axioms Tuza.Overlap.Contract.two
#check Tuza.Overlap.Contract.one
#print axioms Tuza.Overlap.Contract.one
#check Tuza.Overlap.Contract.simple
#print axioms Tuza.Overlap.Contract.simple

-- Overlap.OwnerValid
#check Tuza.Overlap.Contract.seed
#print axioms Tuza.Overlap.Contract.seed
#check Tuza.Overlap.Contract.short
#print axioms Tuza.Overlap.Contract.short
#check Tuza.Overlap.Contract.valid
#print axioms Tuza.Overlap.Contract.valid
#check Tuza.Overlap.Contract.selected
#print axioms Tuza.Overlap.Contract.selected

-- Overlap.Release
#check Tuza.Overlap.Contract.Finished
#print axioms Tuza.Overlap.Contract.Finished
#check Tuza.Overlap.Contract.ask_tag
#print axioms Tuza.Overlap.Contract.ask_tag
#check Tuza.Overlap.Contract.selected_call
#print axioms Tuza.Overlap.Contract.selected_call
#check Tuza.Overlap.Contract.selected_page
#print axioms Tuza.Overlap.Contract.selected_page
#check Tuza.Overlap.Contract.finish_exists
#print axioms Tuza.Overlap.Contract.finish_exists
#check Tuza.Overlap.Contract.zero_payment
#print axioms Tuza.Overlap.Contract.zero_payment
#check Tuza.Overlap.Contract.plainSupport
#print axioms Tuza.Overlap.Contract.plainSupport
#check Tuza.Overlap.Contract.total
#print axioms Tuza.Overlap.Contract.total
#check Tuza.Overlap.Contract.Finished.keep_call
#print axioms Tuza.Overlap.Contract.Finished.keep_call
#check Tuza.Overlap.Contract.Finished.keep_all
#print axioms Tuza.Overlap.Contract.Finished.keep_all
#check Tuza.Overlap.Contract.Finished.keep_fixed
#print axioms Tuza.Overlap.Contract.Finished.keep_fixed

-- Overlap.CoverA
#check Tuza.Overlap.Contract.selected_bare
#print axioms Tuza.Overlap.Contract.selected_bare
#check Tuza.Overlap.Contract.Finished.owner
#print axioms Tuza.Overlap.Contract.Finished.owner
#check Tuza.Overlap.Contract.Finished.cover
#print axioms Tuza.Overlap.Contract.Finished.cover

-- Overlap.OwnerBill
#check Tuza.Overlap.Contract.owner_calc
#print axioms Tuza.Overlap.Contract.owner_calc
#check Tuza.Overlap.Contract.pairCost
#print axioms Tuza.Overlap.Contract.pairCost
#check Tuza.Overlap.Contract.allCost
#print axioms Tuza.Overlap.Contract.allCost
#check Tuza.Overlap.Contract.bill_owner
#print axioms Tuza.Overlap.Contract.bill_owner

-- Overlap.OwnerSum
#check Tuza.Overlap.Contract.owner_sum
#print axioms Tuza.Overlap.Contract.owner_sum
#check Tuza.Overlap.Contract.ordinary_sum
#print axioms Tuza.Overlap.Contract.ordinary_sum
#check Tuza.Overlap.Contract.demand_sum
#print axioms Tuza.Overlap.Contract.demand_sum
#check Tuza.Overlap.Contract.all_sum
#print axioms Tuza.Overlap.Contract.all_sum
#check Tuza.Overlap.Contract.pair_sum
#print axioms Tuza.Overlap.Contract.pair_sum
#check Tuza.Overlap.Contract.exterior_sum
#print axioms Tuza.Overlap.Contract.exterior_sum

-- Overlap.BlockSum
#check Tuza.Overlap.Contract.requests_apart
#print axioms Tuza.Overlap.Contract.requests_apart
#check Tuza.Overlap.Contract.requests_sum
#print axioms Tuza.Overlap.Contract.requests_sum
#check Tuza.Overlap.Contract.alarm_sum
#print axioms Tuza.Overlap.Contract.alarm_sum
#check Tuza.Overlap.Contract.interior_sum
#print axioms Tuza.Overlap.Contract.interior_sum
#check Tuza.Overlap.Contract.allowance
#print axioms Tuza.Overlap.Contract.allowance
#check Tuza.Overlap.Contract.ask_selected
#print axioms Tuza.Overlap.Contract.ask_selected

-- Overlap.TheoremA
#check Tuza.Overlap.Contract.Finished.use_selected
#print axioms Tuza.Overlap.Contract.Finished.use_selected
#check Tuza.Overlap.Contract.Finished.exterior_count
#print axioms Tuza.Overlap.Contract.Finished.exterior_count
#check Tuza.Overlap.Contract.Finished.interior_count
#print axioms Tuza.Overlap.Contract.Finished.interior_count
#check Tuza.Overlap.Contract.Finished.cost
#print axioms Tuza.Overlap.Contract.Finished.cost
#check Tuza.Overlap.Contract.Finished.conclusion
#print axioms Tuza.Overlap.Contract.Finished.conclusion
#check Tuza.Overlap.theoremA
#print axioms Tuza.Overlap.theoremA
