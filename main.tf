

module "s3_module" {
  source         = "./modules/s3_publish_static_page"
  bucket_name    = "www.delsameday.com"
  index_document = "./index.html"
  access_key     = var.access_key
  secret_key     = var.secret_key
}