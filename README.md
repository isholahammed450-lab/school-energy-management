# School Energy Management

Blockchain solution designed to transform how schools monitor, analyze, and optimize energy consumption. The energy-manager smart contract enables educational facilities to track power usage in real-time, analyze cost trends, and work toward sustainability targets.

## Core Functionality

The contract manages energy consumption data for schools by maintaining detailed records of every kilowatt-hour consumed. Each reading captures consumption volume, associated costs, and unit pricing. This data gets aggregated into building-wide statistics that automatically calculate daily averages—crucial for understanding energy patterns and identifying optimization opportunities.

**Key Features:**
- Real-time consumption recording with cost tracking
- Automatic statistical aggregation for consumption analytics
- Dynamic sustainability goal tracking and progress monitoring
- Conservation goal validation with efficiency percentage calculations
- Multi-school management with isolated data per facility

## Implementation Details

Using Clarity maps for efficient storage, the contract implements proper error handling to prevent invalid data entry. The conservation-goal check runs efficiency calculations that compare actual consumption against targets, making it straightforward to determine whether schools are meeting their energy reduction objectives.

## What It Addresses

Schools often lack visibility into their energy spending patterns. Facility managers can now record consumption readings, set sustainability targets, and instantly see whether conservation efforts are paying off. This creates accountability and data-driven decision-making around utility spending—a significant operational cost for most educational institutions.

## Next Steps

Integration with automated IoT meter readers could enable continuous consumption tracking without manual entry. Real-time alerts when usage spikes beyond targets could prompt immediate investigation into inefficiencies. Cross-school benchmarking would allow facilities to compare their energy performance against peer institutions.
