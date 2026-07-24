variable "alb_name" {
  type = string
}

variable "tg_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "sg_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "instance1_id" {
  type = string
}

variable "instance2_id" {
  type = string
}
