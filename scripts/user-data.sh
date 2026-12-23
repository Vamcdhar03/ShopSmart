#!/bin/bash
set -e

systemctl enable nginx
systemctl start nginx
curl --fail http://localhost/
