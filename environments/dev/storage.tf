resource "kubernetes_persistent_volume" "task_tracker_pv_dev" {
  metadata {
    name = "task-tracker-pv-dev"
    
    
  }
  lifecycle {
    create_before_destroy = true
   
        }

  spec {
    capacity = {
      storage = "2Gi"
    }
    access_modes = ["ReadWriteOnce"]
    persistent_volume_reclaim_policy = "Retain"
    storage_class_name               = "linode-block-storage-retain"
    volume_mode                      = "Filesystem"
    persistent_volume_source {
      host_path {
        path = "/data/task-tracker"
        type = "DirectoryOrCreate"
      }
    }
  }
}

resource "kubernetes_persistent_volume_claim" "task_tracker_pvc_dev" {
  metadata {
    name      = "task-tracker-pvc-dev"
    namespace = var.namespace 
  }
  lifecycle {
    create_before_destroy = true

        }


  spec {
    access_modes = ["ReadWriteOnce"]

    resources {
      requests = {
        storage = "1Gi"
      }
    }
    storage_class_name = "linode-block-storage-retain"
  }
}