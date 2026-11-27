# openshift-jekyll

Minimal Jekyll site, deployable on OpenShift via S2I (Ruby builder).

```bash
oc new-app ruby~https://github.com/<user>/openshift-jekyll.git --name=jekyll
oc expose service/jekyll
```

- Build: `bundle install` then `jekyll build` (`.s2i/bin/assemble`)
- Run: puma serves `_site/` on port 8080 (`config.ru`)
