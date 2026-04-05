### Name of the SG ###:

private_sg_name = "Main Private SG1"

### Ingress rules ###:

ingress_rules = [
  { from_port  = 3389,to_port  = 3389, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="ip" },
  { from_port  = 9502,to_port  = 9502, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="" },
  { from_port  = 5000,to_port  = 5050, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="GitLab" },
  { from_port  = 443, to_port  = 443,  protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="test" },
  { from_port  = 5003,to_port  = 5003, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="temporary access" },
  { from_port  = 3389,to_port  = 3389, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="" },
  { from_port  = 0,   to_port  = 65535,protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="" },
  { from_port  = 0,   to_port  = 0,    protocol = "-1",  cidr_blocks = ["0.0.0.0/0"],description="" },
  { from_port  = 0,   to_port  = 0,    protocol = "-1",  cidr_blocks = ["0.0.0.0/0"],description="" }

]

egress_rules = [
  { from_port  = 0,   to_port  = 65535, protocol = "udp", cidr_blocks = ["0.0.0.0/0"],description="" },
  { from_port  = 21,  to_port  = 22,    protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="" },
  { from_port  = 9100,to_port  = 9100,  protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="print" },
  { from_port  = 0,   to_port  = 0,     protocol = "-1",  cidr_blocks = ["0.0.0.0/0"],description="" },
  { from_port  = 0,   to_port  = 0,     protocol = "tcp", cidr_blocks = ["0.0.0.0/0"],description="zone" }
]