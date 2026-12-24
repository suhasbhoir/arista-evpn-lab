terraform {
  required_version = ">= 1.0"
}

resource "terraform_data" "arista_fabric" {

  triggers_replace = [
    filesha256("${path.module}/../containerlab/fabric.clab.yml")
  ]

  provisioner "local-exec" {
    command = "containerlab deploy --topo ${path.module}/../containerlab/fabric.clab.yml"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "containerlab destroy --topo ${self.input.topology_file}"
  }

  input = {
    topology_file = "${path.module}/../containerlab/fabric.clab.yml"
  }
}
