variable "project" {
  type        = string
  description = "Prefiks i ressursnavnene, for eksempel fad93-iac."

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.project))
    error_message = "Prosjektnavnet må ha 3–20 tegn og kan bare inneholde små bokstaver, tall og bindestrek."
  }
}

variable "location" {
  type = string

}

variable "resource_group_name" {
  type = string
}
variable "ssh_source_prefix" {
  type        = string
  description = "Tillatt kilde for SSH-trafikk."
  default     = "VirtualNetwork"
}
