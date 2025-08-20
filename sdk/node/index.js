// AI Router SDK - Node.js Client
class AIRouterClient {
  constructor(apiKey, baseUrl = 'http://localhost:8080') {
    this.apiKey = apiKey;
    this.baseUrl = baseUrl;
  }

  async query(prompt, options = {}) {
    // Implementation for AI query
    throw new Error('Not implemented yet');
  }

  async getCredits() {
    // Implementation for getting user credits
    throw new Error('Not implemented yet');
  }
}

module.exports = { AIRouterClient };
