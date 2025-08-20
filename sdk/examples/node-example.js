// AI Router SDK - Node.js Example
const { AIRouterClient } = require('../node');

async function main() {
  // Initialize the client
  const client = new AIRouterClient('your-api-key-here');
  
  try {
    console.log('AI Router SDK Example - Node.js\n');
    
    // Example 1: Basic query
    console.log('1. Basic Query:');
    const response1 = await client.query('What is artificial intelligence?');
    console.log('Response:', response1.response);
    console.log('Model used:', response1.model_used);
    console.log('Tokens:', response1.tokens_used);
    console.log('Cost: $' + response1.cost);
    console.log();
    
    // Example 2: Query with options
    console.log('2. Query with Options:');
    const response2 = await client.query('Explain quantum computing in simple terms', {
      model_preference: 'gpt-4',
      max_tokens: 150,
      temperature: 0.7,
      metadata: {
        user_id: 'user123',
        session_id: 'session456'
      }
    });
    console.log('Response:', response2.response);
    console.log('Model used:', response2.model_used);
    console.log();
    
    // Example 3: Check credits
    console.log('3. Check Credits:');
    const credits = await client.getCredits();
    console.log('Remaining credits:', credits.remaining_credits);
    console.log('Total credits:', credits.total_credits);
    console.log();
    
  } catch (error) {
    console.error('Error:', error.message);
  }
}

// Run the example
if (require.main === module) {
  main();
}
