# learn-lab-deploy passes these -var flags to every playbook (declare the ones you use).
variable "instance_id" {
  type    = string
  default = "user01_1111" # = userMaterialId
}

variable "tp_name" {
  type    = string
  default = "smpl_lab" # = materialId
}

variable "tp_learn_env" {
  type    = string
  default = "local-dev"
}

variable "tp_learn_user" {
  type    = string
  default = ""
}

# Assigned content variant's params flow in as -var flags (lab-compute-and-variants).
variable "variant_seed" {
  type    = string
  default = "0" # single implicit variant
}

# The container's hard limits (#34), the same defaults as the stands' (learn-infra#467: the
# largest course labs idle at about 51 MiB). Memory in MB, with no swap on top; CPUs as a
# decimal string ("1.0" is one core); the number of processes.
variable "memory_mb" {
  type    = number
  default = 512
}

variable "cpus" {
  type    = string
  default = "1.0"
}

variable "pids_limit" {
  type    = number
  default = 256
}
