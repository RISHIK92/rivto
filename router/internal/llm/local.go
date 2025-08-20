package llm

import (
	"context"
	"fmt"
)

// LocalProvider implements the LLM provider interface for local models
type LocalProvider struct {
	endpoint string
	models   []string
}

// NewLocalProvider creates a new local provider instance
func NewLocalProvider(endpoint string) *LocalProvider {
	return &LocalProvider{
		endpoint: endpoint,
		models: []string{
			"llama2-7b",
			"llama2-13b",
			"mistral-7b",
		},
	}
}

// Query sends a request to local LLM endpoint
func (p *LocalProvider) Query(ctx context.Context, prompt string, options QueryOptions) (*QueryResponse, error) {
	// TODO: Implement local LLM integration (Ollama, vLLM, etc.)
	return nil, fmt.Errorf("Local provider not implemented yet")
}

// GetModels returns available local models
func (p *LocalProvider) GetModels() []string {
	return p.models
}

// GetCost calculates the cost for a query (usually free for local)
func (p *LocalProvider) GetCost(model string, tokens int) float64 {
	return 0.0 // Local models are typically free
}

// Common types for all providers
type QueryOptions struct {
	Model       string
	MaxTokens   int
	Temperature float64
	Metadata    map[string]string
}

type QueryResponse struct {
	Response  string
	Model     string
	Tokens    int
	Cost      float64
	RequestID string
}
