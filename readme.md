Learning AWS & TerraformThis repository is for my personal learning journey with AWS and Terraform. It contains configuration files to provision and manage AWS resources.Getting StartedFollow these steps to set up and initialize the project with a robust backend configuration.1. Initial Setup & Git ConfigurationTo begin, you'll need to configure your Git environment and manage files to ignore.# Set your Git user email (replace with your own)
git config --global user.email "svyankteshprasad@gmail.com"

# Set your Git username (replace with your own)
git config --global user.name "vyanktesh"

# Create or edit the .gitignore file to exclude unnecessary files
# This is a critical step to avoid committing sensitive or temporary files.
vim .gitignore
2. Bootstrap the State BackendThe bootstrap directory is responsible for creating the S3 bucket and DynamoDB table used for state management and locking. This is a crucial first step.# Navigate to the bootstrap directory
cd bootstrap/

# Initialize the Terraform working directory
# This command bootstraps the remote backend.
terraform init

# After the backend is created, you will move to the next step
3. Initialize the Project EnvironmentOnce the backend is in place, you can initialize the main project and point it to the remote state configured in the previous step.# Go back to the root directory
cd ..

# Initialize Terraform using a specific backend configuration file
# This command points Terraform to the backend configuration for the `dev` environment.
terraform init -backend-config=envs/dev/backend.hcl
4. Planning & Applying ChangesNow that your project is initialized and connected to the remote state, you can generate an execution plan and apply your infrastructure changes.# Generate and show an execution plan
# This command helps you see what actions Terraform will take without actually making any changes.
terraform plan
By using the -backend-config flag, you can easily switch between different environments without changing your main Terraform files.

