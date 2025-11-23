#!/usr/bin/env python3
"""
将 tasks.md 从标题格式转换为 Dashboard 需要的列表格式
"""

import re

def convert_tasks_format(input_file, output_file):
    with open(input_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 提取任务信息
    tasks = []
    current_task = None
    
    lines = content.split('\n')
    i = 0
    while i < len(lines):
        line = lines[i]
        
        # 匹配任务标题: ### 任务 1.1：...
        task_match = re.match(r'^### 任务 (\d+\.\d+)：(.+)$', line)
        if task_match:
            if current_task:
                tasks.append(current_task)
            
            task_num = task_match.group(1)
            task_title = task_match.group(2)
            current_task = {
                'num': task_num,
                'title': task_title,
                'status': '[ ]',
                'description': '',
                'files': [],
                'requirements': '',
                'prompt': ''
            }
            i += 1
            continue
        
        if current_task:
            # 匹配状态: **状态：** `[x]`
            status_match = re.match(r'\*\*状态：\*\* `(\[[x\s-]+\])`', line)
            if status_match:
                current_task['status'] = status_match.group(1)
                i += 1
                continue
            
            # 匹配描述: **描述：** ...
            if line.startswith('**描述：**'):
                current_task['description'] = line.replace('**描述：**', '').strip()
                i += 1
                continue
            
            # 匹配相关文件
            if line.startswith('- `') and '**相关文件：**' in content[max(0, i-2):i]:
                file_match = re.match(r'- `(.+?)`', line)
                if file_match:
                    current_task['files'].append(file_match.group(1))
                i += 1
                continue
            
            # 匹配需求引用
            if line.startswith('**需求引用：**'):
                current_task['requirements'] = line.replace('**需求引用：**', '').strip()
                i += 1
                continue
        
        i += 1
    
    # 添加最后一个任务
    if current_task:
        tasks.append(current_task)
    
    # 生成新格式
    output_lines = [
        '# Referee App - 任务列表',
        '',
        '## 任务说明',
        '',
        '本文档将项目拆分为可执行的原子任务，每个任务包含明确的文件路径、需求引用和实现提示。',
        '',
        '**任务状态：**',
        '- `[ ]` - 待开始',
        '- `[-]` - 进行中',
        '- `[x]` - 已完成',
        '',
        '---',
        '',
        '## 迭代 1（MVP 核心功能）',
        ''
    ]
    
    for task in tasks:
        # 生成任务列表项
        status = task['status']
        title = f"{task['num']}. {task['title']}"
        
        output_lines.append(f"- {status} {title}")
        
        if task['description']:
            output_lines.append(f"  - 描述: {task['description']}")
        
        if task['files']:
            for file in task['files']:
                output_lines.append(f"  - 文件: {file}")
        
        if task['requirements']:
            output_lines.append(f"  - _需求: {task['requirements']}_")
        
        output_lines.append('')
    
    # 写入输出文件
    with open(output_file, 'w', encoding='utf-8') as f:
        f.write('\n'.join(output_lines))
    
    print(f"转换完成: {len(tasks)} 个任务")
    print(f"输出文件: {output_file}")

if __name__ == '__main__':
    input_file = '.spec-workflow/specs/referee-app/tasks.md'
    output_file = '.spec-workflow/specs/referee-app/tasks.md.new'
    convert_tasks_format(input_file, output_file)

