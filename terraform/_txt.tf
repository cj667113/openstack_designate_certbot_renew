resource "openstack_dns_recordset_v2" "acme_challenge_txt" {
  zone_id = var.zone_id

  # Example: _acme-challenge.example.com.
  name = "${var.record_name}.${var.base_domain}."

  ttl     = var.record_ttl
  type    = "TXT"
  records = [var.challenge]
}
