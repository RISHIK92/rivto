package llm

import (
	"context"
	"fmt"
)

// OpenAIProvider implements the LLM provider interface for OpenAI
type OpenAIProvider struct {
	apiKey  string
	baseURL string
}

// NewOpenAIProvider creates a new OpenAI provider instance
func NewOpenAIProvider(apiKey string) *OpenAIProvider {
	return &OpenAIProvider{
		apiKey:  apiKey,
		baseURL: "https://api.openai.com/v1",
	}
}

// Query sends a request to OpenAI API
func (p *OpenAIProvider) Query(ctx context.Context, prompt string, options QueryOptions) (*QueryResponse, error) {
	// TODO: Implement OpenAI API integration
	return nil, fmt.Errorf("OpenAI provider not implemented yet")
}

// GetModels returns available OpenAI models
func (p *OpenAIProvider) GetModels() []string {
	return []string{
		"gpt-4",
		"gpt-4-turbo",
		"gpt-3.5-turbo",
	}
}

// GetCost calculates the cost for a query
func (p *OpenAIProvider) GetCost(model string, tokens int) float64 {
	// TODO: Implement cost calculation based on OpenAI pricing
	return 0.0
}
