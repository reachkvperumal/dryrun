import React from 'react';
import ComponentCreator from '@docusaurus/ComponentCreator';

export default [
  {
    path: '/__docusaurus/debug',
    component: ComponentCreator('/__docusaurus/debug', '5ff'),
    exact: true
  },
  {
    path: '/__docusaurus/debug/config',
    component: ComponentCreator('/__docusaurus/debug/config', '5ba'),
    exact: true
  },
  {
    path: '/__docusaurus/debug/content',
    component: ComponentCreator('/__docusaurus/debug/content', 'a2b'),
    exact: true
  },
  {
    path: '/__docusaurus/debug/globalData',
    component: ComponentCreator('/__docusaurus/debug/globalData', 'c3c'),
    exact: true
  },
  {
    path: '/__docusaurus/debug/metadata',
    component: ComponentCreator('/__docusaurus/debug/metadata', '156'),
    exact: true
  },
  {
    path: '/__docusaurus/debug/registry',
    component: ComponentCreator('/__docusaurus/debug/registry', '88c'),
    exact: true
  },
  {
    path: '/__docusaurus/debug/routes',
    component: ComponentCreator('/__docusaurus/debug/routes', '000'),
    exact: true
  },
  {
    path: '/search',
    component: ComponentCreator('/search', '044'),
    exact: true
  },
  {
    path: '/',
    component: ComponentCreator('/', '664'),
    routes: [
      {
        path: '/',
        component: ComponentCreator('/', '7c2'),
        routes: [
          {
            path: '/',
            component: ComponentCreator('/', 'f39'),
            routes: [
              {
                path: '/adrs/',
                component: ComponentCreator('/adrs/', '7fd'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/adrs/ADR-001-use-passkeys',
                component: ComponentCreator('/adrs/ADR-001-use-passkeys', 'f79'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/adrs/ADR-002-enforce-tls',
                component: ComponentCreator('/adrs/ADR-002-enforce-tls', '152'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/flows/auth-flow-001',
                component: ComponentCreator('/flows/auth-flow-001', 'a28'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/nodes/api-gateway',
                component: ComponentCreator('/nodes/api-gateway', '7ec'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/nodes/auth-service',
                component: ComponentCreator('/nodes/auth-service', 'bc8'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/nodes/identity-provider',
                component: ComponentCreator('/nodes/identity-provider', 'c7d'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/nodes/passkey-manager',
                component: ComponentCreator('/nodes/passkey-manager', 'c67'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/nodes/web-client',
                component: ComponentCreator('/nodes/web-client', '7b2'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/relationships/auth-to-idp',
                component: ComponentCreator('/relationships/auth-to-idp', '345'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/relationships/auth-to-passkey',
                component: ComponentCreator('/relationships/auth-to-passkey', '25d'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/relationships/gateway-to-auth',
                component: ComponentCreator('/relationships/gateway-to-auth', 'e60'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/relationships/web-to-gateway',
                component: ComponentCreator('/relationships/web-to-gateway', '098'),
                exact: true,
                sidebar: "docs"
              },
              {
                path: '/',
                component: ComponentCreator('/', 'bea'),
                exact: true,
                sidebar: "docs"
              }
            ]
          }
        ]
      }
    ]
  },
  {
    path: '*',
    component: ComponentCreator('*'),
  },
];
