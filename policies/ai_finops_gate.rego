package enterprise.ai.finops

import rego.v1

default decision := "allow_frontier"

# Circuit breaker for runaway autonomous agent loops (K_gate = 10)
decision := "escalate_hitl" if {
    input.workload_type == "agent"
    input.agent_step_count > 10
}

# Decouple deferrable workloads to async batch queues (50% discount)
decision := "route_batch_queue" if {
    input.sla_latency_ms >= 3600000
    input.workload_type != "realtime_chatbot"
}

# Enforce 90% quarterly soft-cap for non-critical workloads
decision := "throttle_or_downgrade_model_b" if {
    input.team_quarterly_net_spend_usd >= (input.team_quarterly_budget_usd * 0.90)
    input.priority != "critical"
}
