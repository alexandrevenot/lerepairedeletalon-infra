resource "google_storage_bucket" "public" {
  name          = "lerepairedeletalon-public"
  location      = "US"
  storage_class = "STANDARD"

  uniform_bucket_level_access = true
  public_access_prevention    = "inherited"
  force_destroy               = false

  versioning {
    enabled = false
  }

  soft_delete_policy {
    retention_duration_seconds = 604800
  }

  lifecycle {
    prevent_destroy = true
  }

  labels = {
    project     = "lrde"
    environment = "production"
    managed_by  = "terraform"
  }
}

resource "google_storage_bucket_iam_member" "public_read" {
  bucket = google_storage_bucket.public.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

resource "google_service_account" "backend" {
  account_id   = "lrde-backend-access"
  display_name = "lrde-backend-access"
  description  = "Allows lrde backend to write on public bucket"

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_storage_bucket_iam_member" "backend_access" {
  bucket = google_storage_bucket.public.name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.backend.email}"
}
