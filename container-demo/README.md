{{ $region := .nuon.cloud_account.aws.region }}

<center>
<h1>Container Demo</h1>

{{ if .nuon.install_stack.outputs }} AWS | {{ dig "account_id" "000000000000" .nuon.install_stack.outputs }} |
{{ $region }} | {{ dig "vpc_id" "vpc-000000" .nuon.install_stack.outputs }} {{ else }} AWS | 000000000000 | xx-vvvv-00 |
vpc-000000 {{ end }}

</center>

## Demo
