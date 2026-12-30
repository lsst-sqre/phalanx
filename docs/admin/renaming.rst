########################
Renaming an RSP instance
########################

At times it may be necessary to rename an instance.
Perhaps the instance was installed with a name that no longer fits a site's naming conventions, or maybe the name should become more descriptive.

Preparation
===========

Treat this as you would a new instance in terms of provisioning DNS: :doc:`hostnames`.

You may or may not choose to rename your 1Password Vault, and change the path within the Hashicorp Vault that contains your secrets.
If you do change those, then you will need to correct the appropriate global settings.
This is the same setup as :doc:`create-environment`.
However, the secrets are already set up, so most of :doc:`secrets-setup` does not apply.

Since the URL by which you're addressing the RSP instance will change, you will need a new OIDC client ID and secret.
The exact form of that differs depending on the underlying authentication mechanism.
For example, if you're using Keycloak, you need to provision a new client ID and secret, and also attach ``groups`` to the client scope, so that Argo CD can determine (group-based) authorization.

Branch Maintenance
------------------

Presumably you have a git branch tracking the rename process.

Use ``git mv`` to rename all the values files from the old name to the new name.
You must also move the directory in ``docs/environments/``.

Next, go through the values files (and the documentation for the environment) and update any content that needs refreshing.
This will be mostly, but not entirely, changing the old name to the new name, and the former URL to the new URL.

After that, in Argo CD, for the ``science-platform`` app, first go to parameters, and remove ``values-<oldname>.yaml``.
Go to the summary and change the branch from ``main`` to the new branch; then add ``values-<newname>`` on the parameters page again.

Make sure that ``targetRevision`` is pointing to your branch rather than to ``main``; you will change this back when ready to merge.

Execution
=========

Next you have a choice to make that depends on whether the Phalanx workload is the only set of applications in the cluster, or whether the cluster is shared between Phalanx and non-Phalanx work.
The first case is easier.

RSP Only
--------

If the only workload running in the cluster is Phalanx, the simplest thing to do is just tear down the cluster and redeploy it under the new name.
You don't need to go to the trouble of invalidating your old ``OP_CONNECT_TOKEN`` or regenerating a lot of random secrets, although it won't hurt anything if you do.
In this case, you are fundamentally just installing a Phalanx instance per :doc:`installation`.

Mixed Workload
--------------

If you need to preserve some of the applications in the cluster then your job becomes trickier, because you cannot do a complete cluster teardown.

The tricky part comes in with swapping in the new OIDC clients for both
Argo CD and Gafaelfawr, because you will (necessarily) break Argo CD
while changing clients, and thus you must use ``kubectl`` to recover it.

After updating the relevant value files, run ``phalanx application template argocd <newname>``.
You will then extract the ``configmap/argocd-cm`` from it, and manually apply that yaml with ``kubectl``.
Having done that, ``kubectl rollout restart deployment argocd-dex-server -n argocd``; if all went well, Argo CD should once again be accessible but with the new RSP URL.

Then do the same thing for Gafaelfawr: template the application, extract the configmap, apply it to the live configuration, and restart the deployment.

Once those things have been done, your new RSP environment should be live and Argo CD should be working again.

Sync the other applications (in Argo CD) to pick up the new instance name and whatever changed content you require.

Cleanup
=======

At this point there's very little left to do.

Change the ``targetRevision`` back to ``main``, and open a PR from the branch against ``main``.
After review, merge the PR; then go back through and resynchronize everything.
That resync should not have any functional changes (the branch name will change back to ``main`` but you already should have been running with all the new content).
