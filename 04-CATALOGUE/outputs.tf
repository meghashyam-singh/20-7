output "catalogue_instance_id" {
    value = aws_instance.catalogue.id
}

output "catalogue_ami_id" {
    value = aws_instance.catalogue.ami
}

output "catalogue_public_ip" {
    value = aws_instance.catalogue.public_ip
}

output "catalogue_private_ip" {
    value = aws_instance.catalogue.private_ip
}