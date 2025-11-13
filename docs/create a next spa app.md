# Building a Single-Page Application (SPA) using Next.js

Building a Single-Page Application (SPA) using Next.js involves leveraging its features for client-side rendering and routing.

## Project Setup

Create a new Next.js project using the following command:

```bash
npx create-next-app my-spa-app
```

During the setup, choose options suitable for a SPA, such as enabling TypeScript, ESLint, and the App Router.

## Pages and Routing

Next.js uses file-system routing. Create your application's pages within the `app` directory. For example, `app/page.tsx` for the home page and `app/about/page.tsx` for an about page.

### Layout

Create a root layout file, `app/layout.tsx`, to define the common structure for your application, including `<html>` and `<body>` tags. This layout can also include shared components like a navigation bar or footer.

## Client-Side Navigation

Use the `next/link` component for client-side navigation between pages, ensuring fast transitions without full page reloads.

```ts
import Link from 'next/link';

function Navigation() {
  return (
    <nav>
      <Link href="/">Home</Link>
      <Link href="/about">About</Link>
    </nav>
  );
}
```

## 5. Client Components

By default, components in Next.js App Router are Server Components. To use browser APIs or integrate client-side libraries, mark components as Client Components by adding `'use client'` at the top of the file.

TypeScript

```ts
'use client'; // This marks the component as a Client Component

import { useState } from 'react';

function Counter() {
  const [count, setCount] = useState(0);
  return (
    <div>
      <p>Count: {count}</p>
      <button onClick={() => setCount(count + 1)}>Increment</button>
    </div>
  );
}
```

## 6. Data Fetching

For client-side data fetching in SPAs, use React hooks like `useEffect` with `fetch` or a data fetching library like SWR or React Query within Client Components.

7\. Building and Deployment:

To build your SPA for production, use:

Code

```bash
npm run build
```

This will generate a static export in the `out/` folder, which can be deployed to any static web server. Note that features requiring a server will not be available in a static export.
