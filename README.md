# openshift-jekyll

Minimal Jekyll site, deployable on OpenShift via S2I (Ruby builder).

```bash
oc new-app ruby~https://github.com/<user>/openshift-jekyll.git#main --name=jekyll
oc create route edge jekyll --service=jekyll --insecure-policy=Redirect
```

- Build: `bundle install` then `jekyll build` (`.s2i/bin/assemble`)
- Run: puma serves `_site/` on port 8080 with gzip and cache headers (`config.ru`)

## Webhook (rebuild on git push)

`oc new-app` creates GitHub and generic webhook triggers with a random secret.
Get the URL to configure in your git repository:

```bash
SECRET=$(oc get bc jekyll -o jsonpath='{.spec.triggers[?(@.type=="GitHub")].github.secret}')
echo "$(oc whoami --show-server)/apis/build.openshift.io/v1/namespaces/$(oc project -q)/buildconfigs/jekyll/webhooks/${SECRET}/github"
```

Use content type `application/json`. For GitLab or others, use the generic
trigger: same command with `Generic` / `generic` instead of `GitHub` / `github`.
