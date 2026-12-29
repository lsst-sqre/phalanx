##################
Vault token policy
##################

The Vault deployed from Phalanx is designed to be maintained through the :command:`phalanx vault` and :command:`phalanx secrets` commands and store only secrets that can be regenerated or that are copied from an external secrets source.
See :ref:`admin-static-secrets` for more details.

The Vault token creation and authorization policy is therefore very simple.
Privilege separation is done at the granularity of a Phalanx environment.
For each Phalanx environment, there is a write token used by administrators to run :command:`phalanx secrets sync` and an AppRole used by :px-app:`vault-secrets-operator` to sync Vault secrets into Kubernetes ``Secret`` resources.

Initial Vault setup
===================

When initializing a new Vault, enable AppRole authentication and mount the kv (version 2) secrets store on ``/secret``:

.. code-block:: bash

   vault secrets enable -path=secret -version=2 kv
   vault auth enable approle

Also extend the maximum TTL for tokens to 50 years with:

.. code-block:: bash

   vault auth tune -max-lease-ttl=18250d token/

Admin token
-----------

It is poor practice to use the Vault ``root`` token for any operation other than emergency recovery.
Creation of new tokens and AppRoles is done through a separate ``admin`` token.

Contrary to regular Vault practice, this token is configured with a multi-year lifespan and does not need to be renewed.
That is because, in this use of Vault, it is not meaningfully distinct from the other Vault recovery credentials, and the response to any compromise of the admin credentials will be to delete the vault entirely, change all static secrets, and create a new vault.

The ``admin`` token uses the following policy::

  path "sys/auth"           { capabilities = ["read"] }
  path "sys/auth/*"         { capabilities = ["create","read","update","delete","sudo"] }
  path "sys/mounts"         { capabilities = ["read"] }
  path "sys/mounts/*"       { capabilities = ["create","read","update","delete"] }
  path "sys/policy"         { capabilities = ["read","list"] }
  path "sys/policy/*"       { capabilities = ["create","read","update","delete","list"] }
  path "sys/policies/acl/*" { capabilities = ["create","read","update","delete","list"] }
  path "auth/*"             { capabilities = ["create","read","update","delete","list","sudo"] }

This allows it to configure Vault and create new tokens and AppRoles.

Create that policy with:

.. code-block:: bash

   vault policy write admin <filename>

Create the ``admin`` token with:

.. code-block:: bash

   vault token create -orphan -policy=admin -display-name=admin \
       -explicit-max-ttl=18250d -ttl=18250d -display-name=admin

Then store that token and its accessor in some appropriate location.
For the SQuaRE-run Vault server, this is in 1Password in the Phalanx Vault admin credentials secret.

Creating further tokens
=======================

The above is all that's needed for basic Vault operations.
All further tokens and AppRoles can be created via the Phalanx tooling.

See :ref:`admin-vault-credentials` for details on how to manage the per-environment credentials.
