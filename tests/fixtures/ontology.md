---
type: cornell
title: The Ontology
subtitle: Tables become things you can act on
date: 2026-12-27
locator: Foundry
series: Lessons
---

## 1. Rows become things

:::margin
What is it for?
:::

:::margin[Ontology]
A layer on top of your data, in the words people use at work.
:::

Nobody at a school talks about rows. They talk about students, lessons and marks. The Ontology puts those words on top of the data, so a row becomes a student you can look up, link and change.[^1]

| In the dataset | In the Ontology | At the school |
|---|---|---|
| Dataset | Object type | `Student` |
| Row | Object | Neo, roll 17 |
| Column | Property | Marks |
| Field | Property value | 82 |
| Join | Link type | A student attends lessons |

> An Ontology is a categorization of the world.
>
> *Palantir's documentation*

[^1]: Palantir, [Core concepts](https://www.palantir.com/docs/foundry/ontology/core-concepts).

## 2. Every object needs a key

:::margin
How do you tell two Neos apart?
:::

:::margin[Primary key]
Unique for every object, and the same after every build.
:::

:::margin[Title key]
The name people see. It may repeat.
:::

Two students are called Neo. The *title key* shows the name, and the ==primary key== tells them apart. Roll numbers start again in every school, so this key needs two columns.

```py title="students.py"
# The school and the roll number make one key
key = F.concat_ws("-", "school", "roll")
students = rows.withColumn("student_id", key)
```

| student_id | Name | Lessons | Marks |
|---|---|--:|--:|
| `north-17` | Neo | 8 | 82 |
| `north-23` | Neo | 6 | 91 |
| `south-17` | Meera | 7 | 78 |

> [!warning] Never number the rows
> A row number can change with the next build. Then edits can be lost and links may disappear.

## 3. Links connect them {.pagebreak}

:::margin
What does a link need?
:::

:::margin[Foreign key]
A property that holds the primary key of another object.
:::

:::margin[Join table]
One row for each pair.
:::

A lesson has one teacher, so the lesson holds the teacher's key. That link is **one to many**, and a foreign key is enough. Students and lessons are **many to many**. Neo attends eight lessons, and each lesson has many students. Only a join table can hold that.

```mermaid
---
title: Three object types and two link types.
---
flowchart LR
  T[Teacher] -- teaches --> L[Lesson]
  S[Student] -- attends --> L
```

A class of 40 with 8 lessons can fill 320 rows.

$$\text{links} \le \text{students} \times \text{lessons} = 40 \times 8 = 320$$

## 4. Actions change them

:::margin
How does a change get in?
:::

:::margin[Action type]
A set of changes that a user can make at once.
:::

Nobody edits the table. A teacher opens `Enrol student`, fills in a short form and presses <kbd>Submit</kbd>.

1. **Parameters.** The teacher picks a student and a lesson.
2. **Submission criteria.** The lesson must have a free seat.
3. **Rules.** One new link is created.
4. **Side effects.** The student gets a notification.

> [!tip] Start with the verbs
> Ask people what they do all day. Each verb could be an action type.

## 5. Try it on paper

:::margin
Are you ready to build?
:::

- [x] Name three things that people talk about
- [x] Find a key for each one that never repeats
- [ ] Draw the links between them, as in Fig. 1
- [ ] Write down one action for each thing

> [!question] Is an exam an object or a property?
> If it has its own date and its own marks, make it an object.

:::summary
Object types are the nouns, links are the lines between them, and actions are the verbs.
:::
