// 修正骇灾技能字符串展示
content = content.replace(/尖刺护体资源恢复倍率/g, "尖刺护体资源恢复");
content = content.replace(/尖刺护体资源消耗倍率/g, "尖刺护体资源消耗");
content = content.replace(/尖刺墙生命值倍率/g, "尖刺墙生命值");
content = content.replace(/Charged Shot/g, "充能射击");
// OverPy 尚无血律的中文名，zh-CN 产物里只替换英雄枚举 token
content = content.replace(/英雄\(Doctrine\)/g, "英雄(血律)");
content = content.replace(/^(\s*)Doctrine;$/gm, "$1血律;");
// OverPy 尚无哈德逊的中文名，zh-CN 产物里只替换英雄枚举 token
content = content.replace(/英雄\(Hudson\)/g, "英雄(哈德逊)");
content = content.replace(/^(\s*)Hudson;$/gm, "$1哈德逊;");
content;
