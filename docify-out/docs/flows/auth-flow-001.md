---
id: auth-flow-001
title: Authentication Flow
---

## Details
<div className="table-container">
| Field               | Value                    |
|---------------------|--------------------------|
| **Unique ID**       | auth-flow-001                   |
| **Name**            | Authentication Flow                 |
| **Description**     | Sequence of steps for passwordless authentication using Passkeys and WebAuthn.          |
</div>

## Sequence Diagram
```mermaid
sequenceDiagram
            Web Client ->> API Gateway: Send authentication request
            API Gateway ->> Authentication Service: Forward request
            Authentication Service ->> Passkey Manager: Validate passkey
            Authentication Service ->> Identity Provider: OIDC token exchange
            Identity Provider -->> Authentication Service: Return token
            Authentication Service -->> API Gateway: Return response
            API Gateway -->> Web Client: Deliver authentication result
```
## Controls
    _No controls defined._

## Metadata
  _No Metadata defined._
