This is a [Next.js](https://nextjs.org) project bootstrapped with [`create-next-app`](https://nextjs.org/docs/app/api-reference/cli/create-next-app).

## Getting Started

First, run the development server:

```bash
npm run dev
# or
yarn dev
# or
pnpm dev
# or
bun dev
```

Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.

You can start editing the page by modifying `app/page.tsx`. The page auto-updates as you edit the file.

This project uses [`next/font`](https://nextjs.org/docs/app/building-your-application/optimizing/fonts) to automatically optimize and load [Geist](https://vercel.com/font), a new font family for Vercel.

## Learn More

To learn more about Next.js, take a look at the following resources:

- [Next.js Documentation](https://nextjs.org/docs) - learn about Next.js features and API.
- [Learn Next.js](https://nextjs.org/learn) - an interactive Next.js tutorial.

You can check out [the Next.js GitHub repository](https://github.com/vercel/next.js) - your feedback and contributions are welcome!

## Deploy on Vercel

The easiest way to deploy your Next.js app is to use the [Vercel Platform](https://vercel.com/new?utm_medium=default-template&filter=next.js&utm_source=create-next-app&utm_campaign=create-next-app-readme) from the creators of Next.js.

Check out our [Next.js deployment documentation](https://nextjs.org/docs/app/building-your-application/deploying) for more details.

## Docker

- **Build image:**

```bash
docker build -t image-manipulation-app .
```

- **Run container (maps local 3000 to container):**

```bash
docker run --rm -p 3000:80 image-manipulation-app
```

Open <http://localhost:3000> in your browser.

Notes:

- The Dockerfile uses a multi-stage build with `node:20-slim`. It installs dependencies, builds the Next.js app, and then copies the build output into a fresh runtime image.
- If you want to run in development mode and mount your workspace, run with a volume and use `npm run dev` instead of `npm start`.

Docker (nginx) notes:

- The Dockerfile now uses `nginx` as the final image and serves a static export of the Next.js app. The build step runs `npm run build` and `npx next export` to produce an `out/` folder which is copied into nginx.
- The container serves on port `80` inside the container; we map it to `3000` on the host in the example above.

GitHub Actions:

- A workflow file was added at `.github/workflows/docker-image.yml` which builds and pushes the Docker image to the GitHub Container Registry (`ghcr.io`) on pushes to `main`/`master`.
- The workflow uses the automatically provided `GITHUB_TOKEN` to authenticate to GHCR. If you prefer Docker Hub, we can add an alternative workflow that uses Docker Hub credentials stored in repo secrets.

Warnings & compatibility:

- `next export` only supports fully static pages. If your app uses server-side features (API routes, server components that require runtime), `next export` will not work. In that case we can instead run a Node-based Next.js server behind nginx as a reverse proxy — tell me if you need that.
