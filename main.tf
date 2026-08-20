provider "cloudfoundry" {
  api_url              = var.cf_api_url
  user                 = var.cf_user
  password             = var.cf_password
  cf_client_id         = var.cf_client_id
  cf_client_secret     = var.cf_client_secret
  access_token         = var.cf_access_token
  refresh_token        = var.cf_refresh_token
  origin              = var.cf_origin
  skip_ssl_validation = var.cf_skip_ssl_validation
}

provider "zipper" {}

locals {
  org_name         = "test-sng"
  space_name       = "test-sng"
  app_binary_url   = "https://github.com/gmllt-samples/go-app/releases/download/v0.1.1/go-app-v0.1.1-binary-linux-amd64.zip"
  bundle_zip       = "${path.module}/.generated/go-app-release.zip"
  binary_buildpack = "binary_buildpack_v2_0_0"
  cnb_buildpack    = "procfile_cnb_buildpack_v5_13_6"
}

resource "zipper_file" "app_bundle" {
  type        = "http"
  source      = local.app_binary_url
  output_path = local.bundle_zip
}

resource "cloudfoundry_app" "binary_app_standard" {
  name             = "binary-app-standard"
  org_name         = local.org_name
  space_name       = local.space_name
  path             = zipper_file.app_bundle.output_path
  source_code_hash = zipper_file.app_bundle.output_sha

  random_route = true
  buildpacks   = [local.binary_buildpack]
}

resource "cloudfoundry_app" "binary_app_classic" {
  name             = "binary-app-classic"
  org_name         = local.org_name
  space_name       = local.space_name
  path             = zipper_file.app_bundle.output_path
  source_code_hash = zipper_file.app_bundle.output_sha

  random_route  = true
  lifecycle_type = "buildpack"
  buildpacks     = [local.binary_buildpack]
}

resource "cloudfoundry_app" "binary_app_cnb" {
  name             = "binary-app-cnb"
  org_name         = local.org_name
  space_name       = local.space_name
  path             = zipper_file.app_bundle.output_path
  source_code_hash = zipper_file.app_bundle.output_sha

  random_route  = true
  lifecycle_type = "cnb"
  buildpacks     = [local.cnb_buildpack]
}

data "cloudfoundry_app" "binary_app_standard" {
  name       = cloudfoundry_app.binary_app_standard.name
  org_name   = local.org_name
  space_name = local.space_name

  depends_on = [cloudfoundry_app.binary_app_standard]
}

data "cloudfoundry_app" "binary_app_classic" {
  name       = cloudfoundry_app.binary_app_classic.name
  org_name   = local.org_name
  space_name = local.space_name

  depends_on = [cloudfoundry_app.binary_app_classic]
}

data "cloudfoundry_app" "binary_app_cnb" {
  name       = cloudfoundry_app.binary_app_cnb.name
  org_name   = local.org_name
  space_name = local.space_name

  depends_on = [cloudfoundry_app.binary_app_cnb]
}

output "binary_app_standard_lifecycle_type" {
  value = data.cloudfoundry_app.binary_app_standard.lifecycle_type
}

output "binary_app_classic_lifecycle_type" {
  value = data.cloudfoundry_app.binary_app_classic.lifecycle_type
}

output "binary_app_cnb_lifecycle_type" {
  value = data.cloudfoundry_app.binary_app_cnb.lifecycle_type
}
