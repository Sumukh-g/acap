# ACAP (Advanced Capital Allocation Platform)

ACAP is a high-performance financial data processing platform that leverages KDB+ for real-time market data ingestion, Kafka for event streaming, and Apache Iceberg for scalable data warehousing. The system employs intelligent agents and microservices to process, analyze, and optimize capital allocation decisions across multiple asset classes and trading strategies. Built with Python 3.11 and containerized using Docker, ACAP provides a robust foundation for quantitative trading, risk management, and portfolio optimization in modern financial markets.

## Architecture Overview

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Market Data   │    │   Trade Data    │    │ Reference Data  │
│   Sources       │    │   Sources       │    │ Sources         │
└─────────┬───────┘    └─────────┬───────┘    └─────────┬───────┘
          │                      │                      │
          ▼                      ▼                      ▼
┌─────────────────────────────────────────────────────────────────┐
│                    INGESTION LAYER                             │
│  ┌─────────────┐                              ┌─────────────┐  │
│  │    Kafka    │◄─────────────────────────────►│    KDB+     │  │
│  │  (Events)   │                              │ (Real-time) │  │
│  └─────────────┘                              └─────────────┘  │
└─────────────────────────────────────────────────────────────────┘
          │                              │
          ▼                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                   PROCESSING LAYER                             │
│  ┌─────────────┐                              ┌─────────────┐  │
│  │   Agents    │◄─────────────────────────────►│  Services   │  │
│  │ (Intelligent│                              │(Microservices│  │
│  │  Processing)│                              │   & APIs)    │  │
│  └─────────────┘                              └─────────────┘  │
└─────────────────────────────────────────────────────────────────┘
          │                              │
          ▼                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    STORAGE LAYER                               │
│  ┌─────────────┐                              ┌─────────────┐  │
│  │ Apache      │                              │ Data        │  │
│  │ Iceberg     │◄─────────────────────────────►│ Warehouse   │  │
│  │ (Analytics) │                              │ (Historical)│  │
│  └─────────────┘                              └─────────────┘  │
└─────────────────────────────────────────────────────────────────┘
          │                              │
          ▼                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                   ANALYTICS LAYER                              │
│  ┌─────────────┐                              ┌─────────────┐  │
│  │ Analytics   │◄─────────────────────────────►│ ML Models   │  │
│  │ Engine      │                              │ (Predictive)│  │
│  │ (Real-time) │                              │             │  │
│  └─────────────┘                              └─────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

## Quick Start

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd acap
   ```

2. **Install dependencies**
   ```bash
   poetry install
   ```

3. **Start infrastructure**
   ```bash
   docker-compose up -d
   ```

4. **Run tests**
   ```bash
   poetry run pytest
   ```

## Usage

### KDB+ Ticker Plant

The KDB+ ticker plant listens on port 5000 for CSV data and publishes to Kafka.

**Data Format:**
```
SYM,epoch,price
```

**Example:**
```
AAPL,1640995200,150.25
MSFT,1640995201,300.75
BTC,1640995202,45000.00
```

**Connect and Send Data:**
```bash
# Connect to KDB+ ticker plant
telnet localhost 5000

# Send CSV data
AAPL,1640995200,150.25
MSFT,1640995201,300.75
BTC,1640995202,45000.00
```

**Verify Kafka Topics:**
```bash
# Check if data is published to Kafka
docker exec -it acap-kafka-1 kafka-console-consumer.sh \
  --bootstrap-server localhost:9092 \
  --topic ticks.raw \
  --from-beginning
```

### Service Endpoints

- **KDB+ Ticker Plant**: `localhost:5000`
- **Kafka**: `localhost:9092`
- **Prometheus**: `http://localhost:9090`
- **Grafana**: `http://localhost:3000` (admin/acap)

### Kafka Topics

The system automatically creates these topics:
- `ticks.raw` - Raw market data ticks
- `signals.short` - Short-term trading signals
- `signals.long` - Long-term trading signals
- `orders.out` - Outgoing orders
- `fills.executed` - Executed fills
- `risk.metrics` - Risk management metrics
- `lh_snapshot.btc` - BTC snapshot (compacted)

## Project Structure

```
acap/
├── README.md              # This file
├── LICENSE                # MIT License
├── .gitignore            # Git ignore rules
├── pyproject.toml        # Poetry configuration
├── docker-compose.yaml   # Infrastructure setup
├── infra/                # Infrastructure configurations
│   ├── kdb/             # KDB+ configurations
│   │   ├── tick.q       # Ticker plant
│   │   ├── kfk.q        # Kafka wrapper
│   │   └── health.q     # Health check
│   ├── kafka/           # Kafka configurations
│   │   └── create_topics.sh
│   └── iceberg/         # Apache Iceberg configurations
├── agents/               # Intelligent processing agents
├── services/             # Microservices and APIs
├── tests/                # Test suite
└── docs/                 # Documentation
    ├── architecture.mmd  # Architecture diagram
    └── metrics.md        # Metrics documentation
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details. 