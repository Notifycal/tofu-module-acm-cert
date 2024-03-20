# template-tofu-module

This is a template repo to help set up OpenTofu modules.

## Upgrading this from the template repository.

Run the following commands in the [templated repo](https://github.com/Notifycal/template-tofu-module):

1. Add the template repo as the `template` remote: 
```
git remote add template git@github.com:Notifycal/template-tofu-module.git
```

2. Fetch changes from all remotes
```
git fetch --all
```

3. Merge branch from `template` remote into existing remote
```
git merge template/[branch to merge] --allow-unrelated-histories
```

<!-- BEGIN_TF_DOCS -->

<!-- END_TF_DOCS -->
