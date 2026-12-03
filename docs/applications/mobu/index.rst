.. px-app:: mobu

##########################
mobu — Integration testing
##########################

mobu is the continuous integration testing framework for the Rubin Science Platform.
It runs some number of "monkeys" that simulate a random user of the Science Platform.
Those monkeys are organized into "flocks" that share a single configuration across all of the monkeys.
Failures are reported to Slack using a Slack incoming webhook.

Slack configuration
===================

The mobu Phalanx configuration takes two webhooks as secrets:

- ``ALERT_HOOK`` is the Slack web hook to which mobu should report failures and daily status.
- ``app-alert-webhook`` is the  Slack web hook for *other* Phalanx applications to  post internal application alerts.
  This secret is not used directly by mobu, but is copied from here to all of the applications that report internal problems to Slack.
  It should normally be separate from mobu's own web hook, since the separate identities attached to the messages helps make the type of mesasge clearer, but the same web hook as mobu's own alerts can be used in a pinch.

Each of these webhooks should be configured in a different Slack application.

#. Create new Slack applications at https://api.slack.com/apps with the ``incoming-webhook`` scope.
#. In the ``Incoming Webhooks`` section of the app configurations, add a webhook for each channel that mobu and any other Phalanx app will post slack messages to.
   For each of these webhooks, Rubin has a single Slack app, with a different incoming webhook for each environment.
   This config UI currently lives here: https://api.slack.com/apps/your-app-id/incoming-webhooks
#. Copy the webhook into wherever your secrets are stored, ideally your configured 1Password vault.

.. jinja:: mobu
   :file: applications/_summary.rst.jinja

Guides
======

.. toctree::
   :maxdepth: 2

   values
