import * as tar from 'tar';
import { readdirSync } from 'fs';

const sourceDir = 'onomastica-vertex-ai-fresh';
const outputFile = 'onomastica-vertex-ai-fresh.tar.gz';

const files = readdirSync(sourceDir);

tar.create(
  {
    gzip: true,
    file: outputFile,
    cwd: sourceDir
  },
  files
).then(() => {
  console.log('Done');
}).catch(err => {
  console.error(err);
  process.exit(1);
});
