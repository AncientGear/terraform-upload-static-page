locals {
  file_types = {
    "html" = "text/html"
    "jpeg" = "image/jpeg"
    "css"  = "text/css"
  }
  
  all_files = flatten([
    for ext, content_type in local.file_types : [
      for file in fileset(var.uploads_path, "*.${ext}") : {
        key          = file
        source       = "uploads/${file}"
        content_type = content_type
        etag         = filemd5("uploads/${file}")
      }
    ]
  ])
  
  files_map = {
    for file in local.all_files : file.key => file
  }
}

resource "aws_s3_object" "object-upload" {
  for_each     = local.files_map
  bucket       = data.aws_s3_bucket.selected-bucket.bucket
  key          = each.value.key
  source       = each.value.source
  content_type = each.value.content_type
  etag         = each.value.etag
  acl          = "public-read"
}