# Welcome to Cloud Functions for Firebase for Python!
# To get started, simply uncomment the below code or create your own.
# Deploy with `firebase deploy`

from firebase_functions.options import set_global_options

# The Cloud Functions for Firebase SDK to create Cloud Functions and set up triggers.
from firebase_functions import firestore_fn, https_fn

# The Firebase Admin SDK to access Cloud Firestore.
from firebase_admin import initialize_app, firestore
import google.cloud.firestore

import logging

logger = logging.getLogger(__name__)

# For cost control, you can set the maximum number of containers that can be
# running at the same time. This helps mitigate the impact of unexpected
# traffic spikes by instead downgrading performance. This limit is a per-function
# limit. You can override the limit for each function using the max_instances
# parameter in the decorator, e.g. @https_fn.on_request(max_instances=5).
set_global_options(max_instances=10)


app = initialize_app()

import debugpy

# 5678 is the default attach port in the VS Code debug configurations. Unless a host and port are specified, host defaults to 127.0.0.1
debugpy.listen(5678)
print("Waiting for debugger attaach")


@https_fn.on_call()
def get_profiles(req: https_fn.CallableRequest) -> list[str]:

    debugpy.wait_for_client()
    debugpy.breakpoint()
    print("break on this line")

    return ["dflkgjdflkjgl"]

    # firestore_client: google.cloud.firestore.Client = firestore.client()

    # users_profiles = firestore_client.collection("users_profiles").stream()

    # logger.info(f"AAAAAAAAAAAAAAAAAAAAAAAA: {users_profiles}")

    # return [p.to_dict() for p in users_profiles]
