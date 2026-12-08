.. px-app:: rapid-analysis-extras

########################################################
rapid-analysis-extras — Optional Rapid Analysis services
########################################################

Services built from the Rapid Analysis image that are not part of its core processing of the Science Pipelines and AOS pipelines.
They are kept out of :px-app:`rapid-analysis` so that they can be deployed and restarted without touching the core processing, and so that the core does not depend on them.

Nothing here writes to ConsDB or makes plots for the main RubinTV tables; those pods stay in :px-app:`rapid-analysis`.
This application holds services such as the all-sky camera and TMA telemetry channels, the daily cleanup, and the monitoring of Rapid Analysis' own performance.

Both applications deploy from the same shared chart, ``charts/rapid-analysis``, each with its own values.
Where :px-app:`rapid-analysis` is also deployed, the pods use its Redis and squid services.

.. jinja:: rapid-analysis-extras
   :file: applications/_summary.rst.jinja

Guides
======

.. toctree::
   :maxdepth: 1

   values
