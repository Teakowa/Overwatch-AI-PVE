// 临时补丁：OverPy 9.7.21 尚未收录 Hudson（哈德逊）。
// OverPy 在解析阶段就要解析英雄关键字，缺条目会直接中止编译，
// 所以不能靠 post-compile hook 修产物，只能补数据。
// 上游收录 hudson 后，删除本文件与 package.json 中 build 脚本里的调用即可。

import { existsSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const target = resolve(root, 'node_modules/overpy/overpy.js');

if (!existsSync(target)) {
  console.log('[overpy-hudson] node_modules/overpy 不存在，跳过');
  process.exit(0);
}

const source = readFileSync(target, 'utf8');
if (source.includes('"hudson": {')) {
  console.log('[overpy-hudson] 已存在 hudson 条目，跳过');
  process.exit(0);
}

const LOCALES = [
  'en-US', 'de-DE', 'es-ES', 'es-MX', 'fr-FR', 'it-IT', 'ja-JP', 'ko-KR',
  'pl-PL', 'pt-BR', 'ru-RU', 'th-TH', 'tr-TR', 'zh-CN', 'zh-TW',
];

// OverPy 要求每个技能在全部语言下都有值，未翻译的语种回退英文。
const names = (en, cn, tw) => ({
  ...Object.fromEntries(LOCALES.map((locale) => [locale, en])),
  'zh-CN': cn,
  'zh-TW': tw,
});

const SLOTS = {
  primaryFire: ['Interrogator', '审讯者', '審問官'],
  secondaryFire: ['Weatherproof', '挡雨伞', '風雨無阻'],
  ability1: ['Roughhouse', '大摆拳', '大打出手'],
  ability2: ['High Line', '飞檐索', '高空繩索'],
  ultimate: ['Lights Out', '关灯开揍', '天昏地暗'],
};

const hudson = {};
for (const [slot, [en, cn, tw]] of Object.entries(SLOTS)) {
  hudson[slot] = names(en, cn, tw);
}
Object.assign(hudson, names('Hudson', '哈德逊', '哈德遜'));

const value = JSON.stringify(hudson, null, 2);
JSON.parse(value);

const lines = value.split('\n');
const block = ['    "hudson": ' + lines[0], ...lines.slice(1).map((line) => '    ' + line)].join('\n');

const anchor = '    "mizuki": {';
const at = source.indexOf(anchor);
if (at < 0) {
  throw new Error('[overpy-hudson] 未找到锚点，overpy 数据布局已变，请更新本脚本');
}

writeFileSync(target, source.slice(0, at) + block + ',\n' + source.slice(at));
console.log('[overpy-hudson] 已写入 hudson 英雄数据');
