#!/usr/bin/env node
/** Rebuild index.json from manifests/*.json (sorted by id). */
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
import path from 'node:path';

const dir = 'manifests';
const packages = readdirSync(dir)
  .filter((file) => file.endsWith('.json'))
  .map((file) => {
    const manifest = JSON.parse(readFileSync(path.join(dir, file), 'utf8'));
    return { id: manifest.id, name: manifest.name, version: manifest.version, manifest: 'manifests/' + file };
  })
  .sort((a, b) => a.id.localeCompare(b.id));
writeFileSync('index.json', JSON.stringify({ schemaVersion: 1, packages }, null, 2) + '\n');
console.log('index.json: ' + packages.length + ' package(s)');