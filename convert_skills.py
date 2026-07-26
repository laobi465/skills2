import json
import os
import re

def convert_text_to_markdown(text):
    lines = text.split('\n')
    result = []
    in_list = False
    
    for line in lines:
        stripped = line.strip()
        
        if not stripped:
            if in_list:
                result.append('')
                in_list = False
            else:
                result.append('')
            continue
        
        if re.match(r'^[一二三四五六七八九十]+、', stripped):
            if in_list:
                result.append('')
                in_list = False
            result.append(f'## {stripped}')
            continue
        
        if re.match(r'^[0-9]+\.\s', stripped):
            match = re.match(r'^([0-9]+)\.\s(.*)', stripped)
            if match:
                num = match.group(1)
                content = match.group(2)
                if '.' in content and content.index('.') < 30:
                    pass
                result.append(f'{num}. {content}')
                in_list = True
            continue
        
        if re.match(r'^[①-⑳]', stripped):
            result.append(f'- {stripped}')
            in_list = True
            continue
        
        if re.match(r'^[-—]\s', stripped):
            result.append(stripped)
            in_list = True
            continue
        
        if re.match(r'^[（(][一二三四五六七八九十]+[）)]', stripped):
            result.append(f'### {stripped}')
            continue
        
        if re.match(r'^第[一二三四五六七八九十]+步[：:]', stripped):
            result.append(f'### {stripped}')
            continue
        
        if re.match(r'^第[0-9]+步[：:]', stripped):
            result.append(f'### {stripped}')
            continue
        
        if stripped.endswith('：') and len(stripped) < 50:
            result.append(f'### {stripped}')
            continue
        
        result.append(stripped)
    
    return '\n'.join(result)

def get_chinese_name(original_file):
    name_map = {
        'bug调试.txt': 'Bug调试',
        'github.txt': 'GitHub工作流',
        'prd.txt': 'PRD生成',
        '交互式学习文档.txt': '交互式学习',
        '代码review.txt': '代码评审',
        '智能体交接.txt': '智能体交接',
        '生成代码后自检.txt': '代码自检',
        '进入开发流程.txt': '开发流程',
        '防止ai幻觉.txt': '防AI幻觉',
        '需求访谈.txt': '需求访谈',
        '页面原型设计.txt': '页面原型设计',
        '项目初始化.txt': '项目初始化',
        '🈲硬编码.txt': '禁止硬编码'
    }
    return name_map.get(original_file, original_file.replace('.txt', ''))

def generate_skill_md(skill_info, content):
    chinese_name = get_chinese_name(skill_info['original_file'])
    
    yaml_front = f"""---
name: {skill_info['name']}
version: {skill_info['version']}
description: {skill_info['description']}
triggers: {json.dumps(skill_info['shortcuts'], ensure_ascii=False)}
---
"""
    
    title = f"# {chinese_name}技能说明"
    
    quick_start = f"""
## 快速开始

使用快捷方式 `{skill_info['shortcuts'][0]}` 或直接描述相关需求来触发本技能。本技能{skill_info['description']}
"""
    
    skill_content_title = "## 技能内容"
    
    formatted_content = convert_text_to_markdown(content)
    
    full_content = yaml_front + '\n' + title + '\n' + quick_start + '\n' + skill_content_title + '\n\n' + formatted_content + '\n'
    
    return full_content

def main():
    base_dir = '/workspace/skills2-skills'
    extracted_dir = '/workspace/skills2/extracted'
    skills_dir = os.path.join(base_dir, 'skills')
    
    os.makedirs(skills_dir, exist_ok=True)
    
    with open(os.path.join(base_dir, 'mapping.json'), 'r', encoding='utf-8') as f:
        skills_mapping = json.load(f)
    
    for skill_info in skills_mapping:
        original_file = skill_info['original_file']
        skill_name = skill_info['name']
        
        skill_dir = os.path.join(skills_dir, skill_name)
        os.makedirs(skill_dir, exist_ok=True)
        
        txt_path = os.path.join(extracted_dir, original_file)
        with open(txt_path, 'r', encoding='utf-8') as f:
            content = f.read()
        
        skill_md = generate_skill_md(skill_info, content)
        
        md_path = os.path.join(skill_dir, 'SKILL.md')
        with open(md_path, 'w', encoding='utf-8') as f:
            f.write(skill_md)
        
        print(f'已生成: {skill_name}/SKILL.md')
    
    print(f'\n共转换 {len(skills_mapping)} 个技能')

if __name__ == '__main__':
    main()
