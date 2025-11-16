
variable "project_name" {
    type = string
    default = "expense"
}
variable "environment" {
    type = string
    default = "Dev"
}
variable "common_tag" {
    default = {
        Project = "Expense"
        Terraform = true
        Environment = "Development"
    }
}
variable "public_subnets_cidrs" {
    default = ["10.0.1.0/24", "10.0.11.0/24"]
}
variable "private_subnets_cidrs" {
    default = ["10.0.2.0/24", "10.0.22.0/24"]
}
variable "database_subnets_cidrs" {
    default = ["10.0.3.0/24", "10.0.33.0/24"]
}