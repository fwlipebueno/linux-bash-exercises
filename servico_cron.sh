#!/bin/bash

sudo systemctl status cron --no-pager
sudo systemctl restart cron
sudo systemctl status cron --no-pager
