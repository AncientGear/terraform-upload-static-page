# Portfolio Website - Terraform Deployment

Module to deploy to AWS S3 using Terraform infrastructure as code.

## 🚀 Features

- **Modern Design**: Clean, professional layout with smooth animations
- **Responsive**: Mobile-first design that works on all devices
- **Interactive**: Dynamic contact form with validation
- **Fast Loading**: Optimized assets and performance
- **SEO Friendly**: Semantic HTML and meta tags

## 📂 Project Structure

```
my_portfolio/
├── main.tf                 # Main Terraform configuration
├── providers.tf           # Provider configurations
├── variables.tf           # Variable definitions
├── modules/               # Terraform modules
│   └── s3_publish_static_page/
├── uploads/               # Website assets
│   ├── index.html        # Main HTML file
│   └── styles.css        # Stylesheet
├── terraform.tfstate     # Terraform state file (auto-generated)
├── tfplan               # Terraform plan file
└── README.md            # This file
```

## 📋 Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials
- AWS account with necessary permissions

## 🚀 Deployment

### 1. Clone and Navigate
```bash
cd my_portfolio
```

### 2. Initialize Terraform
```bash
terraform init
```

### 3. Review Configuration
Edit `variables.tf` and `terraform.tfvars` (if exists) to customize your deployment:
- Bucket name
- AWS region
- Domain configuration (if using custom domain)

### 4. Plan Deployment
```bash
terraform plan -out=tfplan
```

### 5. Deploy Infrastructure
```bash
terraform apply tfplan
```

### 6. Access Website
After deployment, Terraform will output the S3 bucket website URL where you can access your portfolio.

## 🎨 Customization

### Content Updates
- Edit `uploads/index.html` to update personal information, projects, and contact details
- Modify `uploads/styles.css` to change styling and colors
- Add new images to the uploads directory and reference them in HTML

### Infrastructure Changes
- Update `main.tf` to modify AWS resources
- Add new modules in the `modules/` directory for additional functionality
- Configure custom domain and SSL certificate for production use

## 🔧 Development

### Local Development
To test changes locally:
1. Open `uploads/index.html` in a web browser
2. Use a local server like `python -m http.server` for better testing
3. Make changes to HTML/CSS/JS files
4. Re-deploy with `terraform apply` when ready

### File Structure for Assets
```
uploads/
├── index.html          # Main page
├── styles.css          # Styles
├── images/            # Image assets (create as needed)
└── js/               # Additional JS files (if needed)
```

## 📝 Notes

- The `.gitignore` file excludes Terraform state files and temporary files
- Always review the Terraform plan before applying changes
- Keep your AWS credentials secure and never commit them to version control
- Consider using Terraform workspaces for multiple environments

## 🚨 Important Security Notes

- Terraform state files may contain sensitive information
- Use remote state storage (S3 + DynamoDB) for production
- Enable versioning on S3 buckets
- Configure appropriate IAM policies with least privilege

