# Deploying PrivacyRisk.io to the Web

Since this is a full-stack application (React Frontend + Java Spring Boot Backend), the easiest way to turn it into a live website is to **package them together** and deploy to a cloud provider like **Render** or **Railway**.

## Option 1: The Easy Way (Monolith Deployment)

We will bundle the React frontend *inside* the Java backend. This means you only deploy one application.

### Step 1: Prepare the Build
I have created a script for you. Run this in your terminal:
```powershell
./prepare_for_deploy.ps1
```
*This script will:*
1. Build your React frontend into optimized HTML/CSS/JS files.
2. Copy those files into the Spring Boot `static` folder.
3. Now, your Java app hosts the website!

### Step 2: Test Locally
1. Stop your current backend (Ctrl+C).
2. Run `./mvnw spring-boot:run` again.
3. Open `http://localhost:8091`. You should see your React app running *from the Java server*.

### Step 3: Publish to Cloud (Render.com)
1. **Push your code to GitHub**.
2. Create an account on [Render.com](https://render.com).
3. Click **New +** -> **Web Service**.
4. Connect your GitHub repository.
5. **Runtime**: Select `Docker`.
6. **Region**: Choose closest to you.
7. Click **Create Web Service**.

Render will automatically detect the `Dockerfile` (which I am creating for you next), build your app, and give you a live URL like `https://privacyrisk-io.onrender.com`.

---

## Option 2: Professional Way (Separate Services)

If you want to scale them separately (e.g. AWS S3 for Frontend, EC2 for Backend), you would deploy them apart. This is more complex and involves configuring CORS and API URLs strictly. For now, **Option 1 is highly recommended**.
