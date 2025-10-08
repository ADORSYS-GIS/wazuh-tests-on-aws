machines = {
  windows-11 = {
    ami_id = "ami-0e2ee5d195754bb30",
    ingress_rules = {
      rdp = {
        cidr_ipv4   = "0.0.0.0/0"
        description = "Allow all IPv4 traffic"
        from_port   = 3389
        to_port     = 3389
      }
    }
  },
  ubuntu-24 = {
    ami_id = "ami-0a116fa7c861dd5f9",
    ingress_rules = {
      ssh = {
        cidr_ipv4   = "0.0.0.0/0"
        from_port   = 22
        to_port     = 22
      }
    }
  },
  centos-stream-9 = {
    ami_id = "ami-0d9aab1841e55338b", # https://aws.amazon.com/marketplace/procurement?productId=aba856bc-78bf-441c-b25c-980bec33a53f&offerId=a5unn61qlzqjym3huxbkpmptr
    ingress_rules = {
      ssh = {
        cidr_ipv4   = "0.0.0.0/0"
        from_port   = 22
        to_port     = 22
      }
    }
  }
}
