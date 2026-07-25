resource "aws_instance" "catalogue" {
    ami = local.ami_id
    instance_type = local.itype
    subnet_id = local.subnet_id
    vpc_security_group_ids = [ local.sg_id ]
    tags = {
        Name = "${local.common_name}_catalogue"
    }
}

resource "terraform_data" "catalogue" {
    triggers_replace = {
        instance_id = aws_instance.catalogue.id
    }

    connection {
        type = "ssh"
        user = "ec2-user"
        password = "DevOps321"
        host = aws_instance.catalogue.private_ip
    }

    provisioner "file" {
        source = "catalogue-bootstrap.sh"
        destination = "/home/ec2-user/catalogue-bootstrap.sh"
    }

    provisioner "remote-exec" {
        inline = [
            "sudo chmod +x /home/ec2-user/catalogue-bootstrap.sh",
            "sudo /home/ec2-user/catalogue-bootstrap.sh"
        ]
    }
}

resource "aws_ec2_instance_state" "catalogue" {
    instance_id = aws_instance.catalogue.id
    state = "stopped"
    depends_on = [ terraform_data.catalogue ]
}

resource "aws_ami_from_instance" "catalogue" {
    source_instance_id = aws_instance.catalogue.id
    name = "${local.common_name}_ami"
    depends_on = [ aws_ec2_instance_state.catalogue ]
}



resource "aws_alb_target_group" "catalogue" {
    name        = "${var.project}-${var.environment}-catalogue-tg"
    port        = 8080
    protocol    = "HTTP"
    target_type = "instance"
    vpc_id      = local.vpc_id

    health_check {
        path                = "/health"
        protocol            = "HTTP"
        port                = "traffic-port"
        healthy_threshold   = 2
        unhealthy_threshold = 3
        timeout             = 5
        interval            = 30
        matcher             = "200"
    }

    tags = {
        Name = "${var.project}-${var.environment}-catalogue-tg"
    }
}



resource "aws_launch_template" "catalogue" {
  name = "${local.common_name}_catalogue_launch_template"

  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  image_id = aws_ami_from_instance.catalogue.id

  instance_type = "t3.micro"

  monitoring {
    enabled = true
  }

  vpc_security_group_ids = [ local.sg_id ]

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${local.common_name}_catalogue"
    }
  }
}


resource "aws_autoscaling_group" "catalogue" {
    name                = "${local.common_name}_catalogue_asg"
    desired_capacity    = 2
    min_size            = 1
    max_size            = 4
    
    vpc_zone_identifier = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
    # ^ THIS is where subnet/VPC placement happens — private subnets, matching your architecture

    target_group_arns = [ aws_alb_target_group.catalogue.arn ]

    launch_template {
        id      = aws_launch_template.catalogue.id
        version = "$Latest"
    }

    tag {
        key                 = "Name"
        value               = "${local.common_name}_catalogue_asg"
        propagate_at_launch = true
    }
}

resource "aws_autoscaling_policy" "catalogue_cpu" {
    name                   = "${local.common_name}_catalogue_cpu_policy"
    autoscaling_group_name = aws_autoscaling_group.catalogue.name
    policy_type            = "TargetTrackingScaling"

    target_tracking_configuration {
        predefined_metric_specification {
            predefined_metric_type = "ASGAverageCPUUtilization"
        }
        target_value = 70.0
    }
}


resource "aws_lb_listener_rule" "catalogue" {
    listener_arn = local.backend_alb_listener_arn
    priority     = 100

    action {
        type             = "forward"
        target_group_arn = aws_alb_target_group.catalogue.arn
    }

    condition {
        host_header {
            values = ["catalogue.${var.domain_name}"]
        }
    }

    tags = {
        Name = "${local.common_name}_catalogue_listener_rule"
    }
}


resource "terraform_data" "delete_catalogue_instance" {
    triggers_replace = {
        instance_id = aws_instance.catalogue.id
    }

    provisioner "local-exec" {
        command = "aws ec2 terminate-instances --instance-ids ${aws_instance.catalogue.id}"
    }

    depends_on = [aws_ami_from_instance.catalogue]
}