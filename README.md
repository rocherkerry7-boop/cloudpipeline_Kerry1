# CloudTopia CI/CD Pipeline – Azure Bicep Edition

Welcome to your CloudTopia CI/CD Challenge project!  
This project uses **Azure Bicep** and **GitHub Actions** to automatically validate and (optionally) deploy your Infrastructure as Code (IaC).

---

## 📁 Project Structure

```
.github/workflows/   → GitHub Actions CI/CD configuration  
iac/                 → Your Infrastructure-as-Code (Bicep) files  
scripts/             → Optional helper scripts (like install webserver)  
README.md            → This documentation file  
```

---

## 🚀 What This Pipeline Does

- **Creates Azure Resources:**
  - 1 Virtual Network (VNet)
  - 1 Subnet
  - 1 NSG (allows HTTP & SSH)
  - 1 Linux VM (Ubuntu) with NGINX auto-installed via cloud-init

- **Runs Continuous Integration (CI):**
  - Automatically validates the Bicep file using GitHub Actions when you push code

- **(Optional Stretch Goal – Continuous Deployment):**
  - Deploys the resources to Azure using secrets configured in your GitHub repository

---

## ⚙️ How To Use

### Step 1 – Clone Your Repo
```bash
git clone https://github.com/<your-username>/cloudpipeline-<yourname>.git
cd cloudpipeline-<yourname>/iac
```

### Step 2 – Validate Bicep Locally (Cloud Shell)
```bash
az bicep build --file main.bicep
```

### Step 3 – Push a Change to Trigger CI
1. Edit `README.md`
2. Commit and push → GitHub Actions will automatically run `az bicep build`

### Step 4 – View Results
Go to the **Actions** tab on GitHub → Check the “Bicep CI” workflow → ✅ Green = Success!

---

## 🧠 Reflection Prompts

Use these to write your reflection PDF:

1. Which cloud did you choose and why?  
2. What does your pipeline do step-by-step?  
3. What was the hardest part of this challenge?  
4. How does this pipeline make you more useful as a future cloud engineer?  
5. (Optional) What would you automate next?

---

Made with ❤️ for your CloudTopia CI/CD Challenge