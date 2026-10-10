# Tool Setup

1. Install Freelens.
2. Install Google Cloud SDK.
3. Open the terminal and run:
   ```bash
   gcloud auth login
   ```
4. Copy the generated link and open it in Chrome to verify the Google account.
5. Set the project:
   ```bash
   gcloud config set project <project-id>
   ```
6. Install kubectl for Windows.
7. Copy the cluster connect command and run it in the gcloud CLI.
8. Verify the connection:
   ```bash
   kubectl get nodes
   ```

If the command shows nodes, the cluster is connected successfully.