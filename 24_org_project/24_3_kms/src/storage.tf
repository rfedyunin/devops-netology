resource "yandex_iam_service_account" "storage_sa" {
  name = "storage-service-account"
}

resource "yandex_resourcemanager_folder_iam_member" "storage_sa_editor" {
  folder_id = var.folder_id
  role      = "storage.admin"
  member    = "serviceAccount:${yandex_iam_service_account.storage_sa.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "storage_sa_configurer" {
  folder_id = var.folder_id
  role      = "storage.configurer"
  member    = "serviceAccount:${yandex_iam_service_account.storage_sa.id}"
}

resource "yandex_storage_bucket" "bucket" {
  bucket = var.bucket_name
  folder_id = var.folder_id

  anonymous_access_flags {
    read = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        kms_master_key_id = yandex_kms_symmetric_key.bucket_key.id
        sse_algorithm     = "aws:kms"
      }
    }
  }

}

resource "yandex_iam_service_account_static_access_key" "storage_key" {
  service_account_id = yandex_iam_service_account.storage_sa.id
  description        = "static key for object storage"
}

resource "yandex_kms_symmetric_key_iam_member" "storage_sa_kms" {
  symmetric_key_id = yandex_kms_symmetric_key.bucket_key.id
  role             = "kms.keys.encrypterDecrypter"
  member           = "serviceAccount:${yandex_iam_service_account.storage_sa.id}"
}

resource "yandex_storage_object" "picture" {
  bucket     = yandex_storage_bucket.bucket.bucket
  key        = "cat_hack.jpg"
  source     = "${path.module}/cat_hack.jpg"
  access_key = yandex_iam_service_account_static_access_key.storage_key.access_key
  secret_key = yandex_iam_service_account_static_access_key.storage_key.secret_key
  acl        = "public-read"
  content_type = "image/jpeg"
}
