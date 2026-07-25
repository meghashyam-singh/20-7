resource "aws_instance" "bastion" {
    ami = local.ami_id
    instance_type = local.itype
    subnet_id = local.subnet_id
    vpc_security_group_ids = [ local.sg_id ]
    
    tags = {
        Name = "${local.common_name}_bastion"
    }
}