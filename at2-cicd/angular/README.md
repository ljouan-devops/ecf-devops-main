# AT2 - Frontend Angular (Hello World)

Pour rester léger dans le dépôt (sans node_modules), le projet Angular est généré via Angular CLI.

## Génération
```bash
cd at2-cicd/angular
npx -y @angular/cli@17 new hello-angular --skip-git --style=css --routing=false
cd hello-angular
npm ci
npm test -- --watch=false
npm run build
```

## Script build/test
Un exemple de script est fourni dans `../scripts/frontend_build_test.sh`.

## CircleCI (option acceptée)
Un exemple de config CircleCI est fourni dans `../.circleci/config.yml`.
