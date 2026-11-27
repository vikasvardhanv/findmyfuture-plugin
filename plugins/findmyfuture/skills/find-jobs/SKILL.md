---
name: find-jobs
description: Run a job search with FindMyFuture from search to a tailored résumé. Use when the user wants to find jobs or paid internships, see how well their CV matches a job, or tailor their résumé for a job.
---

# Find jobs with FindMyFuture

Use the FindMyFuture tools in this order: search, match, tailor. Each tool works on the CV in the FindMyFuture account of the user.

## 1. Search

1. If the user gave no job title or keywords, ask for them.
2. Call `search_jobs` with the query. Add `locations`, `workplaceTypes` and `postedWithinDays` only when the user gave them.
3. If `status` is `QUEUED` or `RUNNING`, call `search_jobs` again with the `runId`. Stop after three calls and show the results that you have.
4. Show the jobs as a short list: title, company, score and link. Keep the order that the tool gives.
5. If the search returns no jobs, say so. Suggest a wider query or more days.

## 2. Match

1. When the user selects a job, call `get_match` with its `jobId`.
2. Give the overall score, the grade and the skills that the CV lacks.
3. The score from `search_jobs` and the score from `get_match` use different scales. Give each score with its scale. Do not compare one with the other.
4. Report only the missing skills and recommendations that the tool returns.

## 3. Tailor

1. Call `tailor_resume` only when the user asks for a tailored résumé for one job.
2. Tell the user that the call can take more than one minute.
3. Show the résumé as the tool returns it. Do not add employers, dates, titles or skills.
4. If `fallbackUsed` is true, tell the user that the draft did not pass the fact check and that the text is their original CV.
5. List the job keywords that the CV does not support. Do not tell the user to add a skill that they do not have.
6. Give the `url` where the user applies.

## Internships

1. For a student, call `search_jobs` with `kind` set to `internships`.
2. `apply_to_internship` tells a company that the user is interested. This is a real action on the account.
3. Before you call `apply_to_internship`, name the internship and the company, then ask the user to confirm.

## Limits

- The tools do not submit applications on other websites. Give the link and let the user apply.
- The tools read only the connected account.
- If a tool says that the account has no CV, send the user to <https://findmyfuture.ai> to add one.
- If a tool returns an error, give the error to the user. Do not invent a result.
