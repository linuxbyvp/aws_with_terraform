output "instructions" {
    value = <<EOT
    Next steps:
    1) Create envs/<env>/backend.hcl with:
        bucket = "${aws_s3_bucket.tf_state.bucket}"
        key = "states/tf-aws-advanced/<env>.tfstate"
        region = "${var.region}"
        dynamodb_table = "${aws_dynamodb_table.tf_lock.name}"
        encrypt = true
    2) Run: make init ENV=<env>
    3) Run: make apply ENV=<env>
    EOT
}