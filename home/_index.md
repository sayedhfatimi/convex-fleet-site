---
title: "convex-objects: Objects for Convex, any store"
description: "Store files for your Convex app in any S3-compatible bucket or in Convex's own file storage, behind one register. Links are signed only for registered objects, and objects move between providers without changing their ids."
layout: hextra-home
toc: false
---

<div class="co-home">

<div class="co-hero">

{{< hextra/hero-badge link="/providers/" >}}
Presets for S3, R2, B2, MinIO, Convex storage and more&nbsp;→
{{< /hextra/hero-badge >}}

{{< hextra/hero-headline >}}
Objects for Convex, any store.
{{< /hextra/hero-headline >}}

<div class="co-hero-lead">

{{< hextra/hero-subtitle >}}
Store files for your Convex app in **any S3-compatible bucket** or in Convex's own file storage, behind one register. Every object has an owner, a status and a size, links are signed only for registered objects, and objects move between providers without changing their ids.
{{< /hextra/hero-subtitle >}}

</div>

<div class="co-install">

```sh
bun add @sayedhfatimi/convex-objects
```

</div>

<div class="co-ctas">

{{< hextra/hero-button text="Get started" link="/get-started/" >}}
{{< hextra/hero-button text="API reference" link="/reference/" >}}

</div>

</div>

<div class="co-section">

{{< hextra/hero-section >}}
What it does
{{< /hextra/hero-section >}}

<p class="co-section-lead">One client, <code>Objects</code>, built from the stores you declare in code. Your functions decide who may do what; the component registers every object, signs its links and verifies what arrives. Browser uploads to a bucket go straight to the provider: the bytes never pass through Convex.</p>

{{< hextra/feature-grid >}}
  {{< hextra/feature-card
    title="Verified uploads"
    subtitle="A signed `PUT`, or signed parts for large files, straight from the browser. An object is `ready` only once the provider holds it within the store's `maxSize` and with the declared type; anything else is deleted."
    link="/uploads/"
  >}}
  {{< hextra/feature-card
    title="Signed downloads"
    subtitle="`downloadUrl` signs a link only for a registered object that is `ready`, and returns `null` for anything else: an unknown id, a key nobody registered, or a pending, replacing, failed or deleted object. File names where the provider honours them, batches of links, and public URLs behind a CDN."
    link="/downloads/"
  >}}
  {{< hextra/feature-card
    title="Copy and move"
    subtitle="Copies between stores and providers run as jobs. A move keeps each object's id: it is repointed once its bytes are verified, then its source is deleted. Transfers to and from URLs other systems signed, too."
    link="/copy-and-move/"
  >}}
  {{< hextra/feature-card
    title="Adopt what is there"
    subtitle="`adopt` registers the objects already in a bucket as they are: nothing is copied or renamed. `reconcile` reports the drift both ways without writing a row."
    link="/adoption/"
  >}}
  {{< hextra/feature-card
    title="Bucket check"
    subtitle="A test of a store's set-up: credentials, bucket, write, read, delete, clock and, where the provider lets it be read, CORS. Each step that fails says what to change in the provider's dashboard."
    link="/bucket-check/"
  >}}
  {{< hextra/feature-card
    title="Tenants and quotas"
    subtitle="Serve several customers from one deployment with `tenant`. Limit what each owner or tenant holds in bytes, objects or both; pending uploads count at their declared size until they are verified."
    link="/tenants-and-quotas/"
  >}}
{{< /hextra/feature-grid >}}

</div>

<div class="co-section">

{{< hextra/hero-section >}}
What you can build
{{< /hextra/hero-section >}}

<p class="co-section-lead">Each page shows the code. The three guides' samples are type-checked, and each guide's flow runs as a test.</p>

{{< hextra/feature-grid >}}
  {{< use-case title="Profile pictures" link="/guides/profile-pictures/" >}}
People upload a picture from the browser and everyone signed in sees it. It becomes the profile's only in your `onUploaded` hook, once its bytes are verified, and the store's `accept` and `maxSize` refuse the wrong file before any bytes move.
  {{< /use-case >}}
  {{< use-case title="Video uploads with progress" link="/guides/video-uploads/" >}}
Videos of many gigabytes go up as multipart uploads, the parts in parallel, with a progress bar and a cancel button. A finished video appears in the library once it has been checked.
  {{< /use-case >}}
  {{< use-case title="Worker outputs" link="/guides/worker-outputs/" >}}
A worker outside Convex writes a run's files straight to the bucket under keys of its own. One call returns a link for each file, one call reports them all sent, and the sweep completes any it never reports whose bytes arrived.
  {{< /use-case >}}
  {{< use-case title="Changing provider, ids unchanged" link="/providers/changing-provider/" >}}
Moving a store's objects to another provider is a data job, not a code change. Each object keeps its id, so every reference your tables hold stays valid, and links signed afterwards point at the new provider.
  {{< /use-case >}}
  {{< use-case title="Files that expire" link="/housekeeping/" >}}
Give a store an `expireAfter`, and each new object is deleted that long after it is verified, as `delete` would: its bytes go, a tombstone stays and your `onDeleted` hook runs. Each object schedules its own next check, so there is no cron of yours.
  {{< /use-case >}}
  {{< use-case title="Start with no bucket" link="/get-started/convex-storage/" >}}
A store on Convex's own file storage needs no bucket and no key, the quickest way to start. It has no listing and no stored headers; the page lists everything such a store can't do.
  {{< /use-case >}}
{{< /hextra/feature-grid >}}

</div>

<div class="co-docs-cta">

{{< hextra/hero-section heading="h3" >}}
Read the docs
{{< /hextra/hero-section >}}

<p>Start with <a href="/get-started/">Get started</a>: install and mount the component, declare one store, and upload and download a first file. Then <a href="/what-your-app-writes/">What your app writes</a>, <a href="/security/">Credentials and the security model</a> and the <a href="/reference/">API reference</a>.</p>

</div>

</div>
