# AI-200 LP1: Rebuild a container when its base image changes

These are the public build definitions for the LP1 Azure Container Registry
demo. Adapted from the [Microsoft Learn base-image update tutorial][tutorial],
this demo uses ASP.NET Core 10 and a real change between runtime patch versions.

- `Dockerfile.base` takes a .NET patch version and publishes it to the private
  LP1 registry as `baseimages/lp1-aspnet:10.0`.
- `Dockerfile.app` copies the prebuilt Task API payload from the private
  registry's `taskapi:v0.9.0` and uses that runtime tag in its final `FROM`.
  The ACR task needs access to both private images. This repository does not
  contain the Task API source or its binaries.

The LP1 setup seeds the base tag and runs the task once to register the
dependency. The presenter pushes a newer base image to that **same** tag.
ACR then builds `taskapi-base-demo:<run-id>` from the same Git source. Git
commit and pull request triggers are disabled; no GitHub token is needed.
This only builds an image. It does not update App Service or the LP1 release.

These patch versions are reproducible demo inputs, not production patch guidance.

[tutorial]: https://learn.microsoft.com/azure/container-registry/container-registry-tutorial-base-image-update
