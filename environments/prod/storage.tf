resource "kubernetes_persistent_volume" "task_tracker_pv" {
  metadata {
    name = "task-tracker-pv"
    
    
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



resource "kubernetes_persistent_volume_claim" "task_tracker_pvc" {
  metadata {
    name      = "task-tracker-pvc"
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
    volume_name        = "task-tracker-pv"
    storage_class_name = "linode-block-storage-retain"
  }
}