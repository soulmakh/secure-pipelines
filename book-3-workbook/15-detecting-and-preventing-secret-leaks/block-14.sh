git add config.env
printf '%s\n' 'reviewed=true' >> app.conf
git add app.conf
git commit -m 'Record clean staged content'
