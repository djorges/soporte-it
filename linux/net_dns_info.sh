# ./dns_info.sh google.com
domain=$1

echo "IP:"
nslookup +short $domain

echo ""
echo "MX:"
nslookup MX $domain +short

echo ""
echo "NS:"
nslookup NS $domain +short