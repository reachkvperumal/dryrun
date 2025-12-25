module.exports = {
    docs: [
        {
            type: 'doc',
            id: 'index',
            label: 'Home',
        },
        {
            type: 'category',
            label: 'Nodes',
            items: [
                'nodes/web-client',
                'nodes/api-gateway',
                'nodes/auth-service',
                'nodes/passkey-manager',
                'nodes/identity-provider'
            ],
        },
        {
            type: 'category',
            label: 'Relationships',
            items: [
                'relationships/web-to-gateway',
                'relationships/gateway-to-auth',
                'relationships/auth-to-passkey',
                'relationships/auth-to-idp'
            ],
        },
        {
            type: 'category',
            label: 'ADRs',
            items: [
                'adrs/index',
                'adrs/ADR-001-use-passkeys',
                'adrs/ADR-002-enforce-tls',
            ],
        },
        {
            type: 'category',
            label: 'Flows',
            items: [
                'flows/auth-flow-001'
            ],
        }
    ]
};
