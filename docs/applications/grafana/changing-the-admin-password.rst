.. _changing-the-admin-password:

###########################
Changing the Admin Password
###########################

If you need to change the Grafana admin user's password, follow this procedure:

#. Update the ``grafana-admin-password`` Phalanx secret.
#. Restart the Grafana deployment Pod to pick up the new secret.
#. Shell into the running Grafana pod:

   .. code-block:: shell

      kubectl --context <some phalanx env> --namespace grafana exec -it <grafana pod name> --container grafana -- /bin/bash

#. Verify that the environment variable ``GF_SECURITY_ADMIN_PASSWORD`` is set to the new password.
#. Run this command to change the admin password in the Grafana database:

   .. code-block:: shell

      grafana cli --config /etc/grafana/grafana.ini admin reset-admin-password "$GF_SECURITY_ADMIN_PASSWORD"

Note that the ``--config /etc/grafana/grafana.ini`` option is necessary to ensure the CLI tool connects to the correct grafana database, rather than assuming ``sqlite3`` for example.
