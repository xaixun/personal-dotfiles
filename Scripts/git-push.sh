#!/usr/bin/bash

echo "Updating Github Repo"
sleep 1 &&
  git add . &&
  git commit -m "new commit" &&
  git push -u origin main &&
  echo "done"
