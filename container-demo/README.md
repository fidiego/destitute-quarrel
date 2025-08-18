{{ $region := .nuon.cloud_account.aws.region }}

<center>

<h1>Container Demo</h1>

{{ if .nuon.install_stack.outputs }} AWS | {{ dig "account_id" "000000000000" .nuon.install_stack.outputs }} |
{{ $region }} | {{ dig "vpc_id" "vpc-000000" .nuon.install_stack.outputs }} {{ else }} AWS | 000000000000 | xx-vvvv-00 |
vpc-000000 {{ end }}

</center>

## Demo

### Components

**1 A GitHub Reposotory**

For this demo, we're using [`fidiego/destitute-quarrel`](https://github.com/fidiego/destitute-quarrel). This repo holds
the container definitions in the `containers/` dir and this application definition in `containers-demo/`.
`./script/build.sh` builds and pushes the docker images to ghcr.io on a well-defined path.

**ghcr.io**

Packages published at `gchr.io/fidiego/{repo_name}/package.etc`. We use two Personal Access Tokens (classic). One for
publishing and would be used in GitHub Actions to build and push images. The other is provided to this installation as a
secret. It is then used in an
[action](https://github.com/fidiego/destitute-quarrel/blob/main/container-demo/actions/ecr_pullthroughcache_secret.toml)
to generate credentials which will allow ECR to pull images.

**ECR Pull Through Cache Rule**

This is a configuration on AWS that allows ECR to pull images from an upsstream container registry; ghcr.io, in this
case. We use a personal access token (classic) in an secretsmanager secret to provide auth.

**Personal Access Token**

A personal access token (classic) is required as a secret input (provided during stack provision). this will be used to
allow ECR access.

### Actual `nuon` components.

1. `ecr_pullthroughcache_secret` action: runs after the sandbox, or manually, and creates a secret w/ the required
   naming convention and structure.
1. `ecr_pullthroughcache` component: terraform module that creates the ECR rule

## Tying it all together

1. login to the install ECR registry (you may need to use a profile, if testing locally)
2. pull an image from ghcr

```bash
aws --region {{$region}} ecr get-login-password | docker login --username AWS --password-stdin {{ .nuon.install_stack.outputs.account_id }}.dkr.ecr.{{$region}}.amazonaws.com
docker pull {{ .nuon.install_stack.outputs.account_id }}.dkr.ecr.{{$region}}.amazonaws.com/ghcr/{{.nuon.inputs.inputs.username}}/destitute-quarrel/add:db68c05b2084a90476c15eb54164ae4a85fe3b27
```

## TODO

1. make this app accept an arbitrary repo.

## Arch

```txt
┌───────────────────────────────────────┐                              ┌───────────────────────────────┐
│                                       │                              │                               │
│                                       │                              │                               │
│       github.com/username/repo        │   ────docker push────────▶   │             GHCR              │
│                                       │                              │                               │
│                                       │                              │                               │
└───────────────────────────────────────┘                              └───────────────────────────────┘
                                                                                       │
                                                                                       │
                                                                                       │
                                                     ┌─────────────────────────────────▼──────────────────┐
                                                     │                  ┌───────────────────────────────┐ │
                                                     │                  │                               │ │
                                                     │      .───.       │ ECR: pull through cache rule  │ │   ◀────Nuon Component
                                                     │     ╱     ╲      │                               │ │
     once the images are on ECR, any and all         │    ╱       ╲     └───────────────────────────────┘ │
    infrastructure inside of AWS can make use        │   ;         :    ┌───────────────────────────────┐ │
     of it. this means it can be used in k8s         │   │         │    │                               │ │
    deployments and ECS service definitions.         │   │arbitrary│    │                               │ │
                                                     │   │  infra  │    │              ECR              │ │
                                                     │   │         │    │                               │ │
                                                     │   :         ;    │                               │ │
                                                     │    ╲       ╱     └───────────────────────────────┘ │
                                                     │     ╲     ╱                                        │
                                                     │      ╲   ╱                                         │
                                                     │       `─'                                          │
                                                     └──────────────────────────────────────────────AWS───┘
```

## Inputs

<table>
<thead>
<td>Name</td>
<td>Value</td>
</thead>

<tbody>
{{range $k, $v := .nuon.inputs.inputs }}
<tr>
<td>{{ $k }}</td>
<td>`{{ $v }}`</td>
</tr>
{{ end }}
</tbody>
</table>
