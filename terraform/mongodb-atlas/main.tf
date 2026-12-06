resource "mongodbatlas_project" "lrde" {
  name   = "lrde-portfolio-project"
  org_id = var.atlas_org_id

  lifecycle {
    prevent_destroy = true
  }
}

resource "mongodbatlas_advanced_cluster" "lrde" {
  project_id   = mongodbatlas_project.lrde.id
  name         = "lrde"
  cluster_type = "REPLICASET"

  replication_specs = [
    {
      region_configs = [
        {
          provider_name         = "TENANT"
          backing_provider_name = "GCP"
          region_name           = "WESTERN_EUROPE"
          priority              = 7

          electable_specs = {
            instance_size = "M0"
          }
        }
      ]
    }
  ]

  lifecycle {
    prevent_destroy = true
  }
}

resource "mongodbatlas_project_ip_access_list" "backend" {
  project_id = mongodbatlas_project.lrde.id
  cidr_block = "5.135.131.206/32"
  comment    = "ovh server"
}

resource "mongodbatlas_database_user" "backend" {
  project_id         = mongodbatlas_project.lrde.id
  username           = "db_user"
  auth_database_name = "admin"

  roles {
    role_name     = "readWriteAnyDatabase"
    database_name = "admin"
  }

  lifecycle {
    prevent_destroy = true
  }
}
