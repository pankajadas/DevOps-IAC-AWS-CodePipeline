#Create a Null Resource and Provisioners
##Connection Block for provisioners to connect to ec2 instance
resource "null_resource" "name" {
  depends_on = [module.ec2_public]
  #Connection Block for provisioners to connect to ec2 instance
  connection {
    type        = "ssh"
    host        = aws_eip.bastion_eip.public_ip
    user        = "ec2-user"
    password    = ""
    private_key = file("/home/pankaj/aws-terraform/EC2/private-key/terraform-key.pem")
  }

##File Provisioner: copies the terraform-key.pem file to the /tmp/terraform-key.pem for sshing into ec2 instance
  provisioner "file" {
    source      = "/home/pankaj/aws-terraform/EC2/private-key/terraform-key.pem"
    destination = "/tmp/terraform-key.pem"
  }

##Remote Exec Provisioner: Using remote-exec provisioner we can run commands on the ec2 instance after creating instance
  provisioner "remote-exec" {
    inline = [
      "sudo chmod 400 /tmp/terraform-key.pem"
    ]
  }

##Local Exec Provisioner: local-exec provisioner (Creation-Time Provisioner - Triggered during resource creation)
#  provisioner "local-exec" {
#    command     = "echo VPC created on `date` and VPC ID: ${module.vpc.vpc_id} >> creation-time-vpc-id.txt"
#    working_dir = "local-exec-output-files/"
    #on_failure = continue
#  }

  ##Local Exec Provisioner: local-exec provisioner (Destry-Time Provisioner - Triggered during resource deletion)
/*  provisioner "local-exec" {
    command     = "echo Destroy time prov `date` >> destroy-time-prov.txt"
    working_dir = "local-exec-output-files/"
    when = destroy
    #on_failure = continue
  }
  */
}