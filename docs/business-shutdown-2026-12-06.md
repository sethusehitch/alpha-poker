# Alpha Poker shutdown preparation

Seth authorized the business teardown and retained recovery storage up to $5/month.
AWS account 134748918426, us-west-2: alpha-poker-prototype is stopped. Manual snapshot
alpha-poker-retirement-20261206 is available, source matches the instance, disk 80 GB.
Snapshot metadata was verified; no restore test was performed. The stopped instance
and attached static IP still exist and must not be reported as fully canceled.

This source selects retire_instance=true, removes instance/static IP/attachment/
public ports/apex/www from desired state, and keeps the Route 53 zone and external
manual snapshots outside destruction. Existing resource addresses move state-only
to indexed addresses before removal. Both ordinary and retired configurations remain
possible explicitly. The provider is fenced to the correct account.

Terraform validate and the offline retirement test pass. This is not a live deletion
plan. Original Terraform state is local under the historical AlphaSchool checkout;
macOS denies access to that path, including an elevated host-shell attempt. Do not
create another authoritative state or import over that unseen state. Restore access,
verify no concurrent writer, prepare a fresh plan from the original state on current
reviewed main, and review exact actions before permanent deletion. Retain recovery
snapshot verification and reconcile any writes between initial snapshot and stop.
No instance, IP, DNS or original application data was deleted by this source change.


## Original-state access recovered and final snapshot verified

Host access recovered. The original local state is serial 35 and owns exactly the
six expected resources for alpha-poker-prototype and alphapoker.io. A private copy
was retained in this worktree's Git metadata; no alternate authoritative state was
created. The actual original-state plan contains exactly six deletes and no creates
or updates: instance, public ports, static IP attachment, static IP, apex A and www
CNAME. Required unused SSH/CIDR inputs use noncredential placeholders; they cannot
configure any live resource in this delete-only plan and must not be used for an
ordinary creation apply. The provider is fenced to account 134748918426.

A new manual snapshot alpha-poker-final-retirement-20261206 is available, created
December 6 at 18:19 Pacific after the instance was fully stopped. Its source ARN
matches the stopped instance and its root disk is 80 GB. There are no extra attached
disks. This captures the frozen original data and supersedes the earlier pre-stop
recovery point. Retain the final snapshot. After successful teardown and verification,
remove the redundant earlier manual copy so ongoing new recovery storage stays
within the approved $5/month allowance. Snapshot availability/source metadata were
verified; no paid restoration test was performed or claimed.

Execution remains gated on required CI, clean current-main exact source, a fresh
saved six-delete plan using the ORIGINAL state path and normal local state lock,
and final snapshot availability. Do not apply the earlier feature-branch plan.
Preserve the DNS zone and non-web records, domain registration and the final manual
snapshot. Verify original instance/IP absent and a fresh original-state plan no-op.
