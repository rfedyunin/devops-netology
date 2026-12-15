resource "yandex_iam_service_account" "storage_sa" {
  name = "storage-service-account"
}

resource "yandex_resourcemanager_folder_iam_member" "storage_sa_editor" {
  folder_id = var.folder_id
  role      = "storage.editor"
  member    = "serviceAccount:${yandex_iam_service_account.storage_sa.id}"
}

resource "yandex_storage_bucket" "bucket" {
  bucket = "rfedyunin-2026"
  folder_id = var.folder_id
  anonymous_access_flags {
    read = true
  }
}

resource "yandex_iam_service_account_static_access_key" "storage_key" {
  service_account_id = yandex_iam_service_account.storage_sa.id
  description        = "static key for object storage"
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
