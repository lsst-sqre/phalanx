.. px-app:: verify-discovery

##########################################################################################
verify-discovery — Checks linkages against Rubin's SARC guidance and signs those that pass
##########################################################################################

verify-discovery lets anyone with a GitHub account upload an ADES PSV file of linkages. It checks them with
``rubin-sarc-check`` against Rubin's SARC guidance and, if every linkage passes, returns the files to submit to the
MPC signed with the service's ``ades-sign`` key. Users can also verify that a file was signed by the service and not
changed since. Each check runs as a Kubernetes Job of its own; the signing key is held by a signer container that only
the worker can reach.

.. jinja:: verify-discovery
   :file: applications/_summary.rst.jinja

Guides
======

.. toctree::
   :maxdepth: 1

   values
