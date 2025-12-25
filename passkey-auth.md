<!--
Copilot Instruction:
Generate a CALM-compliant JSON architecture file named `passkey-auth.calm.json` based on this specification.
Follow the structure, controls, and validation hints from `calm-sample.json`.
Ensure the JSON includes `$schema` pointing to `https://finos.org/calm/schema.json` and validates against CALM schema.
Include:
- Metadata
- Nodes with interfaces
- Relationships with protocols
- Controls with CALM control URLs
- ADRs (Architecture Decision Records)
- Flows
-->

# CALM Architecture Specification for Passkey Authentication

## Metadata
- name: Passkey-WebAuthN-Architecture
- description: Passwordless authentication using Passkeys and WebAuthn
- owner: Identity Team
- environment: production
- costCenter: CC-1234
- compliance: PCI-DSS

## Nodes
- Web Client (application)
- API Gateway (gateway)
- Authentication Service (service) with WebAuthn interface
- Passkey Manager (component)
- Identity Provider (service) with OIDC interface

## Relationships
- Web Client → API Gateway (HTTPS)
- API Gateway → Authentication Service (HTTPS)
- Authentication Service → Passkey Manager (SecureChannel)
- Authentication Service → Identity Provider (OIDC)

## Controls
- MFA
- TLS
- ZeroTrust
- PhishingResistance

## ADRs
- ADR-001: Use Passkeys for Passwordless Authentication (accepted)
- ADR-002: Enforce TLS for all external communication (accepted)

## Flows
### Authentication Flow
Steps:
Web Client → API Gateway → Authentication Service → Passkey Manager → Identity Provider
