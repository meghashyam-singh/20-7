resource "aws_security_group_rule" "catalogue_ingress_rule" {
    type = "ingress"
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    security_group_id = local.catalogue_sg_id
    source_security_group_id = local.backend_alb_sg_id
}

resource "aws_security_group_rule" "user_ingress_rule" {
    type = "ingress"
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    security_group_id = local.user_sg_id
    source_security_group_id = local.backend_alb_sg_id
}

resource "aws_security_group_rule" "cart_ingress_rule" {
    type = "ingress"
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    security_group_id = local.cart_sg_id
    source_security_group_id = local.backend_alb_sg_id
}

resource "aws_security_group_rule" "shipping_ingress_rule" {
    type = "ingress"
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    security_group_id = local.shipping_sg_id
    source_security_group_id = local.backend_alb_sg_id
}

resource "aws_security_group_rule" "payment_ingress_rule" {
    type = "ingress"
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    security_group_id = local.payment_sg_id
    source_security_group_id = local.backend_alb_sg_id
}

resource "aws_security_group_rule" "frontend_ingress_rule" {
    type = "ingress"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    security_group_id = local.frontend_sg_id
    source_security_group_id = local.frontend_alb_sg_id
}

resource "aws_security_group_rule" "backend_alb_ingress_rule" {
    type = "ingress"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    security_group_id = local.backend_alb_sg_id
    source_security_group_id = local.frontend_sg_id
}

resource "aws_security_group_rule" "frontend_alb_ingress_rule" {
    type = "ingress"
    from_port = 443
    to_port = 443
    protocol = "tcp"
    security_group_id = local.frontend_alb_sg_id
    cidr_blocks = [ "0.0.0.0/0" ]
}

resource "aws_security_group_rule" "bastion_ingress_rule" {
    type = "ingress"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_group_id = local.bastion_sg_id
    cidr_blocks = [ "0.0.0.0/0" ]
}

resource "aws_security_group_rule" "catalogue_ingress_rule_bastion" {
    type = "ingress"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_group_id = local.catalogue_sg_id
    source_security_group_id = local.bastion_sg_id
}

resource "aws_security_group_rule" "user_ingress_rule_bastion" {
    type = "ingress"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_group_id = local.user_sg_id
    source_security_group_id = local.bastion_sg_id
}

resource "aws_security_group_rule" "cart_ingress_rule_bastion" {
    type = "ingress"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_group_id = local.cart_sg_id
    source_security_group_id = local.bastion_sg_id
}

resource "aws_security_group_rule" "shipping_ingress_rule_bastion" {
    type = "ingress"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_group_id = local.shipping_sg_id
    source_security_group_id = local.bastion_sg_id
}

resource "aws_security_group_rule" "payment_ingress_rule_bastion" {
    type = "ingress"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_group_id = local.payment_sg_id
    source_security_group_id = local.bastion_sg_id
}

resource "aws_security_group_rule" "frontend_ingress_rule_bastion" {
    type = "ingress"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_group_id = local.frontend_sg_id
    source_security_group_id = local.bastion_sg_id
}