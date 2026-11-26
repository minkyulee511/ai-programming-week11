#!/bin/bash
# 사용법: GitHub에서 ai-programming-week11 저장소를 만들고(README·.gitignore: Python·MIT 선택) clone한 뒤,
#        이 폴더의 파일을 clone한 폴더에 복사하고 그 폴더 안에서 실행합니다.
#        (GitHub가 만든 README.md·LICENSE·.gitignore는 내 것으로 덮어씁니다)
set -e

# 1회차 — 프로그램
git status
git add load_scores.py scores.csv empty.csv weird.csv bug3_logic.py bug3_fixed.py prompts.txt .gitignore
git commit -m "feat: 성적 CSV를 읽는 load_scores와 실험용 파일 추가" -m "Assisted-by: Claude"
git push

# 2회차 — 테스트
git status
git add test_load_scores.py test_ai_A.py test_ai_B.py test_ai_bug.py test_fixed.py test_bug3_spec.py
git commit -m "test: 정상·예외·경계값과 실행 경로 테스트 추가, AI A/B 비교 테스트 포함" -m "Assisted-by: Claude"
git push

# 3회차 — 문서
git status
git add README.md WORKSHEET.md PAIR_REVIEW.md LICENSE
git commit -m "docs: README에 실행 방법과 테스트 방법 추가" -m "Assisted-by: Claude"
git push
