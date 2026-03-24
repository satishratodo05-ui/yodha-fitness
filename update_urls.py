import re

file_path = 'lib/utils/mock_data.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

urls = {
    'ex1': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/SQUAT.gif',
    'ex2': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Knee-Push-Up.gif',
    'ex3': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Plank.gif',
    'ex4': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Jumping-Jacks.gif',
    'ex5': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Bicycle-Crunch.gif',
    'ex6': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Mountain-Climber.gif',
    'ex7': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Lunge.gif',
    'ex8': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Glute-Bridge.gif',
    'ex9': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Calf-Raises.gif',
    'ex10': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Bench-Press.gif',
    'ex11': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Incline-Dumbbell-Press.gif',
    'ex12': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Cable-Crossover.gif',
    'ex13': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Push-Up.gif',
    'ex14': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Deadlift.gif',
    'ex15': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Pull-up.gif',
    'ex16': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Row.gif',
    'ex17': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Squat.gif',
    'ex18': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Leg-Press.gif',
    'ex19': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Romanian-Deadlift.gif',
    'ex20': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Curl.gif',
    'ex21': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Triceps-Dips.gif',
    'ex22': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Hammer-Curl.gif',
    'ex23': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Bench-Press.gif',
    'ex24': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Overhead-Press.gif',
    'ex25': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Incline-Dumbbell-Press.gif',
    'ex26': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Dumbbell-Lateral-Raise.gif',
    'ex27': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Cable-Triceps-Pushdown.gif',
    'ex28': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Deadlift.gif',
    'ex29': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Pull-up.gif',
    'ex30': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Row.gif',
    'ex31': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Face-pull.gif',
    'ex32': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Curl.gif',
    'ex33': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Squat.gif',
    'ex34': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Romanian-Deadlift.gif',
    'ex35': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Leg-Press.gif',
    'ex36': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Dumbbell-Lunge.gif',
    'ex37': 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Calf-Raises.gif'
}

# clean up existing imageUrl:
content = re.sub(r"imageUrl:\s*'.*?',\n", '', content)

# insert new imageUrl after difficulty
for ex_id, url in urls.items():
    pattern = r"(id:\s*'" + ex_id + r"'.*?difficulty:\s*'.*?')"
    replacement = r"\1,\n            imageUrl: '" + url + r"'"
    content = re.sub(pattern, replacement, content, flags=re.DOTALL)

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)
print('Done updating mock_data.dart')
