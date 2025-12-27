# Authorization-Governed Vault System

## Overview
This project implements a secure, authorization-governed vault for controlled asset withdrawals.
Funds are held in a vault contract and can only be withdrawn using off-chain generated permissions
validated by an on-chain AuthorizationManager.

## Architecture
- SecureVault: Holds ETH and executes withdrawals
- AuthorizationManager: Validates and consumes withdrawal authorizations

## Authorization Design
Each authorization is bound to:
- Vault address
- Chain ID
- Recipient address
- Withdrawal amount
- Unique nonce

Authorizations are signed off-chain and verified on-chain using ECDSA.
Replay protection is enforced by marking each authorization hash as consumed.

## Replay Protection
- Each authorization hash can be used exactly once
- Attempts to reuse an authorization revert

## Running Locally
```bash
docker-compose up
