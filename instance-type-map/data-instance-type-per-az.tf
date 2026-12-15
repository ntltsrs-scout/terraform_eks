
data "aws_availability_zones" "azones_in_region" {
    state = "available"
    filter {
        name   = "region-name"
        values = [var.aws_region]
    }
}

data "aws_ec2_instance_type_offerings" "ec2_available_types" {
  location_type = "availability-zone"
  for_each = toset(data.aws_availability_zones.azones_in_region.names)
  filter {
    name   = "instance-type"
    values = [var.instance_type_map["dev"]]
  }

  filter {
    name   = "location"
    values = [each.value]
  }
}

