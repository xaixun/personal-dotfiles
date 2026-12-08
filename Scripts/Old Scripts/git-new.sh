#!/usr/bin/bash

echo "setting new Github Repo..."
sleep 1 &&
  git init -b main &&
  git add . &&
  git commit -m "new commit" &&
  sleep 1 &&
  read -p "Enter Github Repo Link: " a
git remote add origin $a &&
  git push -u origin main &&
  echo "done"
