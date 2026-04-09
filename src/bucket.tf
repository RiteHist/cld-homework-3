resource "yandex_storage_bucket" "bucket" {
    bucket_prefix = var.bucket_params[0].prefix
    access_key = yandex_iam_service_account_static_access_key.lamp-static-key.access_key
    secret_key = yandex_iam_service_account_static_access_key.lamp-static-key.secret_key
    anonymous_access_flags {
        config_read = var.bucket_params[0].access_config
        list = var.bucket_params[0].access_list
        read = var.bucket_params[0].access_read
    }
    server_side_encryption_configuration{
        rule {
            apply_server_side_encryption_by_default {
                kms_master_key_id = yandex_kms_symmetric_key.key.id
                sse_algorithm = "aws:kms"
            }
        }
    }
    depends_on = [
        yandex_resourcemanager_folder_iam_member.storage-viewer,
        yandex_resourcemanager_folder_iam_member.kms-decrypter
    ]
}

resource "yandex_storage_object" "picture" {
    bucket = yandex_storage_bucket.bucket.id
    key = var.static_image_params["key"]
    source = "${path.module}/../${var.static_image_params["path"]}"
}

resource "yandex_kms_symmetric_key" "key" {
    name = var.kms_params.name
    default_algorithm = var.kms_params.default_algorithm
    rotation_period = var.kms_params.rotation_period
}

resource "yandex_resourcemanager_folder_iam_member" "storage-viewer" {
    folder_id = var.folder_id
    role = "storage.viewer"
    member = "serviceAccount:${yandex_iam_service_account.lamp-sa.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "kms-decrypter" {
    folder_id = var.folder_id
    role = "kms.keys.decrypter"
    member = "serviceAccount:${yandex_iam_service_account.lamp-sa.id}"
}

resource "yandex_iam_service_account_static_access_key" "lamp-static-key" {
  service_account_id = yandex_iam_service_account.lamp-sa.id
}