---
name: scaling-performance
description: Diagnose performance and scaling problems by measuring first and fixing the design rather than the constant factor. Use when something is slow, when load will grow, or before optimizing anything.
---

# Scaling & Performance Analysis (S-9)

Real bottlenecks come from system design, not clever code: repeated disk or network access,
redundant computation, poor caching, oversized data flow, blocking workflows, expensive
cross-layer calls.

## Procedure

**1. Name the metric.** Latency, throughput, memory, startup time, or tail behavior — they
lead to different designs. "Make it faster" is not a target; state the number and the
percentile.

**2. Measure.** Profile before touching anything. Report the measurement. Optimizing an
unmeasured guess is forbidden (R-12 applies to performance claims too).

**3. Locate the bottleneck.** Compute, I/O, communication, synchronization, or architecture.

**4. Do the arithmetic at target scale.** The algorithm can stay correct while the design
becomes unacceptable. A 2-hop graph traversal over 20 follows each is 400 checks — fine.
The same code at 300 follows each is 90,000 per request; at 1,000 requests/second it is
90 million traversals/second. Nothing about the algorithm changed; the design has to.

**5. Change the design, not the constant.** Typical moves: take the expensive work out of
the request path (offline precomputation + fast online lookup), cache with an explicit
invalidation story, batch, paginate, index, or move work to a queue.

**6. Re-measure.** State the before/after numbers, and the conditions they were taken under.

## Guardrails
- Correct and readable first. Do not trade clarity for speed without a measurement
  justifying it.
- A design that works small can fail large — growth exposes hidden design weaknesses.
  Reducing coupling and duplication is a prerequisite for scaling, not a separate project.
- State the load assumption behind any design ("this is fine to ~10k rows").
