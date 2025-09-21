# CloudAcc Deployment Guide

This guide covers deploying CloudAcc to Digital Ocean using GitHub integration.

## Prerequisites

1. **GitHub Account**: Your project should be in a GitHub repository
2. **Digital Ocean Account**: Sign up at https://digitalocean.com
3. **Digital Ocean CLI**: Install `doctl` tool
4. **Environment Variables**: Prepare all required secrets

## Environment Variables

Copy `.env.example` to `.env` and configure the following:

### Required for Production:
- `DATABASE_URL`: PostgreSQL connection string
- `JWT_SECRET`: Secure random string for JWT tokens
- `NODE_ENV`: Set to "production"

### Payment Integration:
- `CRYPTOMUS_MERCHANT_ID`: Your Cryptomus merchant ID
- `CRYPTOMUS_API_KEY`: Your Cryptomus API key

### Email Service:
- `SENDGRID_API_KEY`: SendGrid API key for emails
- `SENDGRID_FROM_EMAIL`: Sender email address

### Admin Setup:
- `ADMIN_EMAIL`: Default admin user email
- `ADMIN_PASSWORD`: Default admin password

### GitHub Integration:
- `GITHUB_TOKEN`: GitHub Personal Access Token (for production)

### Digital Ocean:
- `DIGITALOCEAN_ACCESS_TOKEN`: Your DO API token

## GitHub Token Setup

For production deployment, you'll need a GitHub Personal Access Token:

1. **Create GitHub Token:**
   - Go to GitHub > Settings > Developer settings > Personal access tokens
   - Generate new token (classic)
   - Select scopes: `repo`, `read:user`, `read:org`, `user:email`
   - Copy the token

2. **Add to Digital Ocean:**
   - In your app settings, add `GITHUB_TOKEN` as an encrypted environment variable
   - Paste your GitHub token as the value

## Deployment Methods

### Method 1: Automated Script (Recommended)

1. **Install Digital Ocean CLI:**
   ```bash
   # macOS
   brew install doctl
   
   # Linux
   wget https://github.com/digitalocean/doctl/releases/download/v1.98.0/doctl-1.98.0-linux-amd64.tar.gz
   tar xf doctl-1.98.0-linux-amd64.tar.gz
   sudo mv doctl /usr/local/bin
   ```

2. **Authenticate with Digital Ocean:**
   ```bash
   doctl auth init
   ```

3. **Run deployment script:**
   ```bash
   ./scripts/deploy.sh
   ```

### Method 2: Manual Digital Ocean App Platform

1. **Create App on Digital Ocean:**
   - Go to Digital Ocean > Apps
   - Click "Create App"
   - Connect your GitHub repository
   - Use the `.do/app.yaml` specification

2. **Configure Environment Variables:**
   - In the app settings, add all required environment variables
   - Use the "Encrypted" option for sensitive values

3. **Deploy:**
   - Push changes to your main branch
   - Digital Ocean will automatically deploy

### Method 3: GitHub Actions CI/CD

The project includes GitHub Actions workflow (`.github/workflows/deploy.yml`) that:
- Runs tests and type checking
- Automatically deploys on push to main branch
- Requires `DIGITALOCEAN_ACCESS_TOKEN` secret in GitHub

To set up:
1. Go to GitHub repository > Settings > Secrets
2. Add `DIGITALOCEAN_ACCESS_TOKEN` with your DO token
3. Push to main branch to trigger deployment

## Database Setup

The Digital Ocean app configuration automatically creates a PostgreSQL database. The connection string is available as `DATABASE_URL` environment variable.

### Database Migration

After deployment, the database schema is automatically applied through Drizzle ORM during the build process.

## Health Check

The application includes a health check endpoint at `/api/health` for monitoring:

```bash
curl https://your-app.ondigitalocean.app/api/health
```

Response:
```json
{
  "status": "healthy",
  "timestamp": "2025-01-XX...",
  "environment": "production",
  "version": "1.0.0"
}
```

## Monitoring and Logs

### View Application Logs:
```bash
doctl apps logs <APP_ID>
```

### Get App Status:
```bash
doctl apps get <APP_ID>
```

### List All Apps:
```bash
doctl apps list
```

## Custom Domain (Optional)

1. **Add Domain in Digital Ocean:**
   ```bash
   doctl apps update <APP_ID> --spec .do/app.yaml
   ```

2. **Configure DNS:**
   - Point your domain to the app URL
   - Digital Ocean will handle SSL certificates automatically

## Scaling

Digital Ocean App Platform provides automatic scaling. To adjust:

1. **Update instance count in `.do/app.yaml`:**
   ```yaml
   instance_count: 3  # Scale to 3 instances
   instance_size_slug: basic-xs  # Upgrade instance size
   ```

2. **Apply changes:**
   ```bash
   doctl apps update <APP_ID> --spec .do/app.yaml
   ```

## Troubleshooting

### Common Issues:

1. **Build Failures:**
   - Check that all dependencies are in `package.json`
   - Verify Node.js version compatibility
   - Check build logs: `doctl apps logs <APP_ID>`

2. **Environment Variable Issues:**
   - Verify all required variables are set
   - Check for typos in variable names
   - Ensure sensitive values are marked as "SECRET"

3. **Database Connection:**
   - Verify `DATABASE_URL` is correctly formatted
   - Check database is running: `doctl databases list`

4. **Payment Integration:**
   - Test Cryptomus credentials in staging
   - Verify webhook URLs are accessible

### Debug Commands:

```bash
# View app details
doctl apps get <APP_ID>

# View recent logs
doctl apps logs <APP_ID> --tail

# List app deployments
doctl apps list-deployments <APP_ID>

# View specific deployment
doctl apps get-deployment <APP_ID> <DEPLOYMENT_ID>
```

## Security Considerations

1. **Environment Variables:** Never commit secrets to git
2. **JWT Secret:** Use a strong random string
3. **Database:** Enable SSL in production
4. **HTTPS:** Digital Ocean provides automatic SSL
5. **CORS:** Configure for your domain only

## Costs

Digital Ocean App Platform pricing (estimated):
- **Basic Plan:** $5/month per app
- **Database:** $15/month for managed PostgreSQL
- **Bandwidth:** Included in app pricing
- **Total:** ~$20/month for small to medium usage

For detailed pricing, visit: https://www.digitalocean.com/pricing/app-platform

## GitHub Integration Features

The project includes GitHub integration for:
- Repository management through admin dashboard
- Webhook support for deployment triggers
- Automated CI/CD with GitHub Actions

Access GitHub features through the admin panel at `/admin/settings`.