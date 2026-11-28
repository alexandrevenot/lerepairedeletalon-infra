resource "ovh_domain_zone_record" "lrde" {
  zone      = "alexandrevenot.ovh"
  subdomain = "lerepairedeletalon"
  fieldtype = "A"
  target    = "5.135.131.206"
  ttl       = 0
}

resource "ovh_domain_zone_record" "test" {
  zone      = "alexandrevenot.ovh"
  subdomain = "terraform-test"
  fieldtype = "TXT"
  target    = "Hello from Terraform"
  ttl       = 60
}
