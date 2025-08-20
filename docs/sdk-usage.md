# SDK Usage Guide

This guide covers how to use the AI Router SDKs in your applications.

## Installation

### Node.js

```bash
npm install ai-router-sdk
```

### Python

```bash
pip install ai-router-sdk
```

## Authentication

All SDK methods require an API key. You can obtain an API key from the dashboard.

```javascript
// Node.js
const { AIRouterClient } = require('ai-router-sdk');
const client = new AIRouterClient('your-api-key');
```

```python
# Python
from ai_router_sdk import AIRouterClient
client = AIRouterClient('your-api-key')
```

## Basic Usage

### Making Queries

```javascript
// Node.js
const response = await client.query('Explain quantum computing', {
  model_preference: 'gpt-4',
  max_tokens: 150,
  temperature: 0.7
});

console.log(response.response);
console.log(`Model used: ${response.model_used}`);
console.log(`Tokens: ${response.tokens_used}`);
console.log(`Cost: $${response.cost}`);
```

```python
# Python
response = client.query('Explain quantum computing', {
    'model_preference': 'gpt-4',
    'max_tokens': 150,
    'temperature': 0.7
})

print(response['response'])
print(f"Model used: {response['model_used']}")
print(f"Tokens: {response['tokens_used']}")
print(f"Cost: ${response['cost']}")
```

### Checking Credits

```javascript
// Node.js
const credits = await client.getCredits();
console.log(`Remaining credits: ${credits.remaining_credits}`);
```

```python
# Python
credits = client.get_credits()
print(f"Remaining credits: {credits['remaining_credits']}")
```

## Advanced Features

### Model Preferences

You can specify model preferences to influence routing decisions:

```javascript
const response = await client.query('Hello', {
  model_preference: 'claude-3-opus', // Prefer Anthropic Claude
  fallback_models: ['gpt-4', 'gpt-3.5-turbo'] // Fallback options
});
```

### Custom Metadata

Add custom metadata to track your requests:

```javascript
const response = await client.query('Hello', {
  metadata: {
    user_id: 'user123',
    session_id: 'session456',
    application: 'chatbot'
  }
});
```

## Error Handling

```javascript
// Node.js
try {
  const response = await client.query('Hello');
} catch (error) {
  if (error.code === 'INSUFFICIENT_CREDITS') {
    console.log('Not enough credits');
  } else if (error.code === 'RATE_LIMITED') {
    console.log('Rate limit exceeded');
  } else {
    console.log('Unexpected error:', error.message);
  }
}
```

```python
# Python
try:
    response = client.query('Hello')
except InsufficientCreditsError:
    print('Not enough credits')
except RateLimitError:
    print('Rate limit exceeded')
except Exception as e:
    print(f'Unexpected error: {e}')
```

## Configuration

### Custom Base URL

```javascript
const client = new AIRouterClient('api-key', 'https://your-instance.com');
```

### Timeout Settings

```javascript
const client = new AIRouterClient('api-key', {
  baseUrl: 'https://api.example.com',
  timeout: 30000 // 30 seconds
});
```

## Best Practices

1. **Cache API Keys**: Store API keys securely and avoid hardcoding them
2. **Handle Errors**: Always implement proper error handling
3. **Monitor Usage**: Regularly check your credit usage and costs
4. **Use Metadata**: Add metadata to track and analyze your usage patterns
5. **Set Timeouts**: Configure appropriate timeout values for your use case
