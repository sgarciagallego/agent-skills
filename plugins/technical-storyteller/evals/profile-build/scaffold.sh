#!/usr/bin/env bash
# Public domain: 18F blog posts, a work of the US government, dedicated worldwide
# under CC0 1.0 (https://github.com/18F/18f.gsa.gov/blob/main/LICENSE.md).
# Prose kept as published, with quotations of third parties, images and link
# targets removed.
# The writer in this case "is" Andrew Maier, whose two posts are first person.
# The third post (Melody Kramer) is written in 18F's collective "we" house style;
# the prompt says so, and the profile must not take it as the writer's voice.
set -euo pipefail
mkdir -p samples
cat > samples/stakeholder-interviews.md <<'EOF_SAMPLE'
# Build empathy with stakeholder interviews, part 2: Conversation

A few weeks ago, the State Department held its first conference dedicated to user experience design, UX Exponential. The conference organizers invited me to speak, and in this two-part series I hope to summarize (as best as possible) the presentation I gave, "Foster The People: Building Empathy with Stakeholder Interviews."

In the first post of this series, I covered what stakeholder interviews are, why they’re valuable, and how to prepare for them. In this second post, I’ll cover how to actually run the interviews as well as some tips for synthesizing and socializing what you learn.

Cool? Let’s dive right in.

## Running the interviews

On the day before your interviews, double check that you’ve got everything you’ll need to show up on time and collect information. This includes:

- The date, time, and location of your meetings, as well as transportation to and from them.
- How you’ll need to dress.
- A print out of your questions (for reference).
- An informed consent and recording release document that uses plain language to describe how you plan to use the information you’ll collect (and how the agency maintains the information).
- An audio recording setup like those that come standard on most laptops and phones.
- A video camera setup (I use my phone’s camera).
- A notepad and a pen.

Note that the list above calls for not only a notepad, but also a voice recorder and a camera. This might sound like wearing both a belt and suspenders, but it’s an intentional choice; stakeholder interviews present the opportunity to capture a bunch of information above and beyond direct responses. Capitalize on this opportunity. Any information you collect provides a more accurate representation of the people behind the interviews. (In the spirit of belts and suspenders, though, do test your recording setup before the interviews take place!)

Some researchers also like to share their documents — both their informed consent and their list of questions — with stakeholders a day or two before the interview. I personally don’t share the list of questions first so that I can get more spontaneous responses.

Finally, consider inviting a teammate or two along to the interviews. This not only helps demystify the research process, it also helps socialize what you’re learning in real time.

### Mind the gap

As you travel to your interviews, give yourself time to mentally prepare for them. Researcher Steve Portigal describes this as a “transition ritual:”

Transition rituals help clear your head and get you in a frame of mind where you can practice humble inquiry and active listening — both are essential skills for a successful interview.

### Off to the races

As I mentioned in part one, many interviews ebb and flow based on the questions you ask and the tasks you observe. That said, there are some things that should always happen:

1. Thank people for their time.
2. Explain the purpose of your research — to better understand the problem(s) you're trying to solve — and the scope of your work.
3. Obtain the participant’s signature on your informed consent and recording release, then turn on your recording device and ask for permission (on the record) to record.
4. Remind stakeholders that participation in this usability study is voluntary, and that they should feel free to raise any concerns or areas of discomfort during the session. Let them know that you can stop or pause the recording at any time. If you’re going to transcribe the interview — which I try do for every interview I conduct; more on this below — let your interviewee know that they’ll get a chance to review the transcript before you share it with the project team.
5. Ask stakeholders to talk about themselves. Ask your stakeholder how they got involved in the thing you’re studying.
6. Look people in the eye and give positive affirmations. Lean forward. Say things like "Wow," or "Oh, interesting!" (when those reactions genuinely occur to you, of course).
7. Take simple notes to show you're paying attention. Be sure to note the exact words and phrases people use. Maybe say their own words back to them with a slight lilt (for example, if they say "I run the TPS reports every Friday," you might respond “Run the TPS reports every Friday?” to see if they'll explain further).
8. Don’t reference your interview questions if you can help it. Instead, let the conversation flow naturally, and try and get people to tell stories — yes, stories — that relate to the thing you’re studying.
9. Remember to ask "how" and "why" multiple times, and to provide blank space to give them time to think. Anna Sale, who runs the Death, Sex, and Money podcast, has some advice on how to strategically deploy awkward pauses to dive deeper — and rather than trying to summarize it here I’ll just link to the video.
10. Finish up with "is there anything I forgot to ask?" Remind stakeholders that you’re going to talk to other people and it might be useful for you to ask a certain question as you go forward as a kind of informal poll. Also ask "do you have any questions for me?" Write these responses down.
11. Thank your participant, turn off the recorder, and provide them with your contact information (if they need it). Let them know if or when you might to follow up with them throughout the duration of the project.

## Synthesize and socialize

The hard part’s done! Yay! Now what?

Recall that the goals of this work are to raise important questions, surface constraints, build trust, and drive alignment. While the very act of conducting interviews gets you halfway there, interviews alone are not enough.

In order to really reap the benefits of stakeholder interviews, you’ll need to document your interviews and socialize what you’ve learned. This can happen a number of ways. Some designers, for example, use what they learn during stakeholder interviews to hold a kickoff meeting around a (now) more well-defined problem. Other designers use what they learn to run workshops or to inform their existing research or product design. I personally prefer to transcribe interviews.

In the world of user-centered design, transcribed interviews are one of the closest things you can get to "primary source" documents; they’re authentic accounts of the actual experiences you’re working to improve. Transcribed interviews are also really useful for sharing back with stakeholders. Everyone loves to read things that they said — they might regret it, or they might be proud of it, but they definitely want to read it. Further, sharing transcripts back with stakeholders builds trust by showing that you've actually listened to them, that you respect their ability to speak for themselves, and that their feedback will been taken into account and shared more broadly. What's more, stakeholders usually add information after the fact!

As each stakeholder edits and amends their respective transcript, share that transcript with your team. I personally prefer to do this in little chunks so as to prompt more focused conversations. After your team has had a chance to emotionally process the interviews, hold a meeting to derive each stakeholder’s goals, behaviors, and pain points (based on what they said and what you’ve observed). Finally, consider holding a team meeting to compare what stakeholders said vs. your original assumptions about them (the “what,” “how,” and “why,” identified in part 1).

### Next steps

Stakeholder interviews, their application as well as their synthesis, can vary wildly depending on the circumstances surrounding the projects to which they’re applied.

I’ve conducted stakeholder interviews on all of my projects over my past year at 18F, and each of them has resulted in a different kind of synthesis. On smaller projects I’ve gone straight to prototyping. On our recent onboarding sprint, Melody Kramer and I quickly realized that everyone had a slightly different understanding of the problem we were trying to solve — so we facilitated a collaborative journey mapping session. On 18F’s practice team, successive rounds of stakeholder interviews led to further research. After a lively internal debate, our team conducted a design studio.

Many teams are so anxious to get things started that they blow right past stakeholder interviews and rush to a kickoff meeting where everyone has a different understanding of the problem being solved. Don’t do this. Not only does this risk disenfranchising stakeholders, it also runs the risk of reinscribing the same patterns that led to the need for the project in the first place. Stakeholder interviews provide us with an opportunity to do things differently.

Products are only as successful as the markets they inhabit. Properly executed, stakeholder interviews help us inform our understanding and meet people where they’re at. That way everyone moves forward, together.

## Citations

These resources provided information for this series. This list does not represent an endorsement of these resources by 18F or the General Services Administration.

### Books
- Humble Inquiry: The Gentle Art of Asking Instead of Telling, by Edgar H. Schein
- Interviewing Users, by Steve Portigal
- Just Enough Research, by Erika Hall
- Well Designed: How to Use Empathy to Create Products People Love, by Jon Kolko

### Video
- Anna Sale’s advice to interviewers on YouTube
EOF_SAMPLE
cat > samples/reflective-practice.md <<'EOF_SAMPLE'
# Two exercises for improving design research through reflective practice

Maturing your design research practice is a bit like honing your skills at cooking. Experienced researchers rely on a refined set of sensibilities, or tastes, in their use and application of research methods; they create, curate, and refine informational recipes that turn raw data into palatable insights. And just like cooking, everyone can improve in their research abilities with a bit of reflective practice.

In this article, I’ll describe two exercises that I’ve recently encouraged at 18F to promote reflective practice around design research. I’ll address some of the challenges I’ve faced and the benefits I believe we might realize in encouraging routine reflection.

## Exercise 1: Moderated research critiques

A few months ago, I watched a video of someone moderating a usability test in a way that I considered to be non-ideal. While my initial inclination was to give this person direct feedback, I eventually decided against it for fear that my feedback might not be well received; this person did not claim expertise as a research moderator, and I did not want to discourage them. Instead, I started to wonder how I might normalize an environment in which a researcher might expect to receive constructive criticism. I decided to run a “moderated research critique” and submit my own work for review.

### What it is

A moderated research critique is one part asynchronous master class and one part fishbowl exercise. It’s performed with two goals in mind: The master class-inspired part effectively asks the question “how might I moderate research better?” The fishbowl exercise-inspired part helps build the team’s awareness of the skills and sensibilities that go into good research moderation.

### How it works

First, record a video of yourself or a teammate moderating a research session (for example, a user interview or a usability test). In this case, I chose a video of myself moderating a usability test from the same study as the aforementioned video I took issue with.

Second, ask another researcher, ideally someone more experienced than yourself, for feedback on your performance — specifically, time-stamped feedback. In this case, I sent the video of my session to my 18F colleague Victor Udoewa. I also shared with him the research plan for this study and the “interview prompts” I’d used to guide my moderation. Victor replied with the times where he thought I moderated well and times I might have done better (for example, when I suggested alternate UI designs after observing my participant struggle at completing a task).

Third, socialize the performance-related feedback you receive. In this case, I passed my recording and the time-stamped feedback I received along to other designers in my 18F critique group. 18F designers are divided into four-person critique groups that usually meet for 30 minutes a week. Discussing my moderated research performance was of interest to this group because 18F designers view research as a team sport — each designer will occasionally find ourselves in positions where we’ll need to moderate research!

Many critique groups critique *artifacts* rather than videos of researchers moderating interviews (making this more like an asynchronous fishbowl exercise). Time-stamped feedback is an especially useful starting point for scanning the video to specific parts and soliciting additional feedback and discussion.

## Exercise 2: Research review

More recently, I found myself four months into what ultimately turned out to be a five-month, research-led engagement. This engagement began with foundational research. Over a two-month period, my colleagues and I conducted over 25 hours of stakeholder and user interviews. At the end of this research, we prepared a veritable cornucopia of deliverables: a mental models diagram and personas as well as a vision, mission, and a set of values and design principles for the agency’s flagship product.

In the following months, this engagement transitioned to a “lean UX” approach of building, measuring, learning. My colleagues and I held internal bake-offs in which design studios gave way to dot voting sessions and prototyping. Once we’d built enough to put in front of users, we conducted validative research — usability testing — to determine whether our ideas were too hot, too cold, or just right.

As I approached the end of this engagement, I began to wonder how I might encourage the team to reflect on the pros and cons of how we’d scoped our various studies. With an in-house usability lab and full-time staff dedicated to research, our agency partners were well versed in moderating usability tests. I began to wonder *how I might help them reflect on how — and how often — they might conduct broader research going forward?* This led me to hold a research review.

### What it is

A research review is a research-focused facilitation exercise that encourages the team to reflect on its recent studies to inform its approach to future ones. The goal is better, more collaborative research.

### How it works

A research review proceeds in two parts. In the first, the product team reviews the design of and findings from recent studies (a natural prerequisite here is that you’ll need to have conducted a few studies beforehand). In the second, the team conducts a retrospective focused on research practices.

As I mentioned, this was a five-month engagement that began with two months of foundational research and concluded with three months of generative and validative research. My hunch was that while this approach was commonsensical for 18F, it was likely not as intuitive to our agency partners; if my own progression as a researcher says anything, people who are new to research are more likely to understand why and how they might do usability testing than why and how they’d do foundational or generative research.

For that reason, I framed our review with a tweet by Dave Malouf describing research across various levels:

I also shared this local-maxima diagram I learned about from Joshua Porter’s 52 Weeks of UX.

I explained that foundational research is useful for breaking out of “local maximas” and understanding the landscape in which the team is designing. Generative and validative research, on the other hand, is useful for making sure we’re moving in the right direction (i.e., up the mountain).

Next, I reviewed the design of the four studies we’d conducted. I described the problem statements that framed these studies, the methods we employed, the insights we gained, and the design decisions we made.

Summarizing our research to date put us in a great position to do a practice-related research retrospective. After inviting the team to a shared document, I asked everyone to spend two minutes each answering the following questions:

-   **Liked:** What have you liked about the research we’ve done so far?
-   **Learned:** What have you learned about research?
-   **Lacked:** What are we missing or forgetting?
-   **Long for:** What’s inhibiting your office from doing more research like this after 18F leaves?

To conclude the session, we did a quick dot vote (everyone got 4 dots to assign per question) to identify the team’s points of agreement. I ended the session by facilitating a conversation in which the team identified ways they might improve their research by incorporating more foundational and generative research.

## Yes, chef

While the primary benefit of these exercises is becoming a better researcher, their social nature promises additional benefits. Specifically, routinely performing these exercises can:

1.  Demonstrate humility
2.  Encourage awareness that listening is a foundational part of a designer’s toolkit
3.  Encourage awareness of the subtle decisions that shape research
4.  Move conversations past “should we research” to “how can we research better”
5.  Potentially prevent frustrating experiences for participants (see this example)
6.  Help reduce biased study design
7.  Encourage alignment around study design
8.  Reduce the risk of overly optimistic interpretation (nods to Erika Hall)
9.  Potentially make findings more actionable

If you decide to give them a try, let us know how these exercises work for you at 18f-research@gsa.gov.

*Note: Thanks to Dan Brown, Dave Hora, Anne Petersen, Steve Portigal, Jeff Maher, Brigette Metzler, Kate Towsey, and Victor Udoewa for providing feedback on an earlier version of this article.*
EOF_SAMPLE
cat > samples/how-we-write.md <<'EOF_SAMPLE'
# 18F: a great place to write

We collaborate on much of what we do at 18F, from the way we work on code to the way we write our blog. Though we have a small editorial team, the blog — and our writing process — extends ownership to the entire 18F team.

This collaboration begins during the generative stage of the drafting process. Anyone on the 18F team can suggest an idea for a blog post. We collect these ideas as issues in a private GitHub repository and open each issue up to feedback from the entire team. For example, Sarah Allen, a developer at 18F, suggested writing the post you are reading right now:

This isn’t the only way we come up with our post ideas. Sometimes, we’ll overhear a great conversation — or witness one in our chat program — and realize that it would make an equally great post. In these cases, one of us will reach out to the conversation participants and ask if they’d like to write a post based on their discussion. If they’re not free or willing to write it, a member of the editorial team will offer to create a GitHub issue and work up the first draft.

Once an idea is posted, members of our editorial team immediately jump in on the thread to help flesh out the idea and find out whether the person submitting the idea needs any support. We also add tags to the post — things like “how we work,” or “our culture” — so that we know how to categorize the blog post once we publish it to the 18F site.

We also ask our teammates if they have thoughts on a post date and who, in addition to GSA’s communications team, needs to approve the post before it goes live. (If we’re writing a post about our work with another agency, we want to make sure they aren’t surprised when it comes out, so we give them a heads up.)

Sometimes we hold posts to coincide with a product launch. In both of these cases, we ask the project leads for their thoughts and make sure that they’re added to the GitHub issue, as well. This ensures that all the relevant information is collected in one place, and makes it easy for	 anyone who needs to weigh in before publication to do so.

In addition to the editorial team, anyone from 18F is encouraged to enter the GitHub thread and offer feedback or suggest copy for the actual blog post itself. Even if someone may not have time to write an entire post, they can contribute and receive a byline for their efforts. This allows our teammates who are busy coding or designing projects to write about their process and work, without requiring them to sit down and write hundreds of words. (We also have a weekly blog “huddle” with the editorial team, where anyone from 18F can talk about works-in-progress, ask for help, or find collaborators.)

For the post you’re reading right now, we asked the 18F team what they thought we should share about our blogging process with an external audience. Eric Mill, a developer and frequent blog contributor, noted that we offer 18F members complete autonomy to pitch and flesh out a blog post, and that the blog supports syntax highlighting, which allows our devs to share code easily. He also noted:

You’ll notice emoji in the comments Eric wrote above. Our team has started using emoji like a :thumbsup: or +100 to posts as a way to agree and keep the conversation light and fun. Here's another example from the conversation that led to this post:

Kate:

Becky:

Melody:

Keep in mind, at this point, not a single sentence has been written in a word processing program. We’re still tossing ideas back and forth, hearing from all members of the team, and allowing everyone to share ideas.

Writing this way allows us to collectively revise our work. After everyone has had a chance to voice their opinion, someone volunteers — or is encouraged — to write a draft of the post, incorporating the thoughts from the GitHub issue.

The draft is also open to the entire 18F team. Feedback is once again shared, and the post is then deployed from GitHub. (We wrote a detailed tutorial on how we use GitHub and the terminal to write blog posts, if you’d like to know more.) We also often open up another issue on the GitHub repository for our blog, for feedback from readers.

## Read Our README

Our README in our private blog-drafts repo has the following instructions (link removed) to make our process clear to the whole team. We keep our blog-drafts repo private so that people feel comfortable sharing ideas and giving feedback. Once the blog post is published, all of the text and code lives in the same repo as our site.
EOF_SAMPLE
