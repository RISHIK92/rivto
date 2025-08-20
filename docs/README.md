# AI Router SDK

A comprehensive AI routing service that intelligently routes requests to different LLM providers based on cost, performance, and availability.

## Features

- **Smart Routing**: Automatically route requests to the best available LLM provider
- **Multi-Provider Support**: OpenAI, Anthropic, and local models
- **Cost Optimization**: Choose providers based on cost efficiency
- **Rate Limiting**: Built-in rate limiting and quota management
- **Analytics Dashboard**: Real-time monitoring and analytics
- **Multiple SDKs**: Node.js and Python client libraries

## Quick Start

### Using Docker Compose

```bash
# Clone the repository
git clone <repository-url>
cd ai-router-sdk

# Start all services
docker-compose -f deployments/docker-compose.yml up -d

# The AI Router will be available at http://localhost:8080
# The Dashboard will be available at http://localhost:3000
```

### Using the SDK

#### Node.js

```javascript
const { AIRouterClient } = require('ai-router-sdk');

const client = new AIRouterClient('your-api-key');
const response = await client.query('Hello, world!');
console.log(response);
```

#### Python

```python
from ai_router_sdk import AIRouterClient

client = AIRouterClient('your-api-key')
response = client.query('Hello, world!')
print(response)
```

## Architecture

- **Router**: Go-based gRPC/HTTP service for AI routing
- **Dashboard**: React frontend with Express.js backend
- **SDKs**: Client libraries for easy integration
- **Deployments**: Docker and Kubernetes configurations

## Documentation

- [SDK Usage Guide](./sdk-usage.md)
- [Architecture Overview](./architecture.md)
- [API Documentation](./api.md)

## Development

```bash
# Build the router
cd router
go build -o bin/server cmd/server/main.go

# Run the dashboard backend
cd dashboard/backend
npm install
npm start

# Run the dashboard frontend
cd dashboard/frontend
npm install
npm run dev
```

## Contributing

Please read our contributing guidelines before submitting pull requests.

## License

This project is licensed under the MIT License.
