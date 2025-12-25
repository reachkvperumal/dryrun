---
id: index
title: Welcome to CALM Documentation
sidebar_position: 1
slug: /
---

# Welcome to CALM Documentation

This documentation is generated from the **CALM Architecture-as-Code** model.

## High Level Architecture
```mermaid
C4Deployment

    Deployment_Node(deployment, "Architecture", ""){
        Container(web-client, "Web Client", "", "Browser client that initiates WebAuthn ceremonies for passkey-based authentication.")
        Container(api-gateway, "API Gateway", "", "Edge gateway that terminates HTTPS and routes authentication requests to internal services.")
        Container(auth-service, "Authentication Service", "", "Validates WebAuthn assertions, interacts with passkey storage, and performs OIDC token exchanges.")
        Container(passkey-manager, "Passkey Manager", "", "Manages passkey public keys and related metadata used for WebAuthn verification.")
        Container(identity-provider, "Identity Provider", "", "OIDC provider that issues tokens after successful authentication.")
    }

    Rel(web-client,api-gateway,"Connects To")
    Rel(api-gateway,auth-service,"Connects To")
    Rel(auth-service,passkey-manager,"Connects To")
    Rel(auth-service,identity-provider,"Connects To")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="2")
```
## Nodes
    - [Web Client](nodes/web-client)
    - [API Gateway](nodes/api-gateway)
    - [Authentication Service](nodes/auth-service)
    - [Passkey Manager](nodes/passkey-manager)
    - [Identity Provider](nodes/identity-provider)

## Relationships
    - [Web To Gateway](relationships/web-to-gateway)
    - [Gateway To Auth](relationships/gateway-to-auth)
    - [Auth To Passkey](relationships/auth-to-passkey)
    - [Auth To Idp](relationships/auth-to-idp)


## Flows
    - [Authentication Flow](flows/auth-flow-001)

## Controls
  _No Controls defined._

## Metadata
  <div className="table-container">
      <table>
          <thead>
          <tr>
              <th>Key</th>
              <th>Value</th>
          </tr>
          </thead>
          <tbody>
          <tr>
              <td>
                  <b>Owner</b>
              </td>
              <td>
                  Identity Team
                      </td>
          </tr>
          <tr>
              <td>
                  <b>Environment</b>
              </td>
              <td>
                  production
                      </td>
          </tr>
          <tr>
              <td>
                  <b>CostCenter</b>
              </td>
              <td>
                  CC-1234
                      </td>
          </tr>
          <tr>
              <td>
                  <b>Compliance</b>
              </td>
              <td>
                  PCI-DSS
                      </td>
          </tr>
          <tr>
              <td>
                  <b>Adr Files</b>
              </td>
              <td>
                  <ul>
                      <li>adrs/ADR-001-use-passkeys.md</li>
                      <li>adrs/ADR-002-enforce-tls.md</li>
                  </ul>
              </td>
          </tr>
          </tbody>
      </table>
  </div>

## Adrs
- [adrs/ADR-001-use-passkeys](adrs/ADR-001-use-passkeys)
- [adrs/ADR-002-enforce-tls](adrs/ADR-002-enforce-tls)
