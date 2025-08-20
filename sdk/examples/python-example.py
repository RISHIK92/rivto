#!/usr/bin/env python3
"""AI Router SDK - Python Example"""

import sys
import os

# Add the parent directory to the path to import the SDK
sys.path.append(os.path.join(os.path.dirname(__file__), '..', 'python'))

from sdk import AIRouterClient


def main():
    """Main example function"""
    # Initialize the client
    client = AIRouterClient('your-api-key-here')
    
    try:
        print('AI Router SDK Example - Python\n')
        
        # Example 1: Basic query
        print('1. Basic Query:')
        response1 = client.query('What is artificial intelligence?')
        print(f'Response: {response1["response"]}')
        print(f'Model used: {response1["model_used"]}')
        print(f'Tokens: {response1["tokens_used"]}')
        print(f'Cost: ${response1["cost"]}')
        print()
        
        # Example 2: Query with options
        print('2. Query with Options:')
        response2 = client.query(
            'Explain quantum computing in simple terms',
            {
                'model_preference': 'gpt-4',
                'max_tokens': 150,
                'temperature': 0.7,
                'metadata': {
                    'user_id': 'user123',
                    'session_id': 'session456'
                }
            }
        )
        print(f'Response: {response2["response"]}')
        print(f'Model used: {response2["model_used"]}')
        print()
        
        # Example 3: Check credits
        print('3. Check Credits:')
        credits = client.get_credits()
        print(f'Remaining credits: {credits["remaining_credits"]}')
        print(f'Total credits: {credits["total_credits"]}')
        print()
        
    except Exception as error:
        print(f'Error: {error}')


if __name__ == '__main__':
    main()
