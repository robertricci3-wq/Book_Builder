import Foundation

// MARK: - Mock Stories for All Lessons
// These are complete, age-appropriate stories ready for the MVP

struct MockStories {
    
    // MARK: - Ages 4-6 Stories
    static let age4to6: [String: StoryContent] = [
        "A1": StoryContent(
            id: "A1_story",
            lessonId: "A1",
            duration: .medium,
            title: "The Day Feelings Got Names",
            paragraphs: [
                "Puffin the little penguin woke up one morning feeling... something. It was big and bubbly, like a balloon in his tummy.",
                "\"What's this feeling?\" Puffin wondered. He waddled to find Mama.",
                "\"Mama, my tummy feels like sunshine inside!\" Puffin said.",
                "Mama smiled warmly. \"That's called HAPPY, little one. When good things happen, we feel happy inside.\"",
                "Later, Puffin's ice cream fell on the ground. Now his tummy felt heavy and his eyes got wet.",
                "\"This feeling is SAD,\" Mama explained gently. \"It's okay to feel sad when we lose something we like.\"",
                "At playtime, another penguin took Puffin's favorite toy without asking. Puffin's face got hot!",
                "\"That hot, stompy feeling is called MAD,\" said Mama. \"It happens when something feels unfair.\"",
                "That night, Puffin snuggled into bed. \"Mama, feelings have names! Happy, sad, mad...\"",
                "\"Yes, my love. And naming them helps us understand them. Goodnight, my little feelings finder.\""
            ],
            reflectionPrompt: "How did Puffin feel when his ice cream fell?",
            affirmation: "You named a feeling. That's brave."
        ),
        
        "A2": StoryContent(
            id: "A2_story",
            lessonId: "A2",
            duration: .medium,
            title: "The Turn-Taking Game",
            paragraphs: [
                "Bunny and Bear found the best swing in the whole forest.",
                "\"I want to swing!\" said Bunny, hopping up first.",
                "\"But I want to swing too!\" said Bear, feeling his tummy get tight.",
                "They both grabbed the swing. It didn't move at all!",
                "\"Hmm,\" said wise old Owl from the tree. \"What if you take turns?\"",
                "\"What's a turn?\" asked Bunny.",
                "\"You swing while Bear counts to ten. Then Bear swings while you count. Back and forth!\"",
                "Bunny swung high while Bear counted: \"One... two... three...\" all the way to ten!",
                "Then Bear swung while Bunny counted. \"This is actually fun!\" Bear laughed.",
                "\"Taking turns means everyone gets a chance,\" Bunny realized. \"And waiting isn't so bad when you know your turn is coming!\""
            ],
            reflectionPrompt: "What helped Bunny and Bear share the swing?",
            affirmation: "You learned about taking turns. That's important."
        ),
        
        "A3": StoryContent(
            id: "A3_story",
            lessonId: "A3",
            duration: .short,
            title: "The Pause Button",
            paragraphs: [
                "Little Fox was building the TALLEST tower ever! Block by block, higher and higher...",
                "Then—CRASH! The whole tower fell down.",
                "Fox felt hot and stompy. He wanted to throw all the blocks!",
                "\"Wait,\" he remembered. \"I have a pause button.\"",
                "Fox pressed his hand to his heart. He took a big breath in... and a slow breath out.",
                "\"One... two... three...\" he counted, feeling the hot feeling get smaller.",
                "\"I'm still a little sad,\" Fox said. \"But I don't feel so stompy now.\"",
                "He looked at the blocks. \"Maybe I can build it again. Even taller this time!\""
            ],
            reflectionPrompt: "What did Fox do when his tower fell?",
            affirmation: "You pressed the pause button."
        ),
        
        "A4": StoryContent(
            id: "A4_story",
            lessonId: "A4",
            duration: .medium,
            title: "Small Acts, Big Kindness",
            paragraphs: [
                "Mouse saw Squirrel sitting alone on a log, looking down at the ground.",
                "\"Are you okay?\" Mouse asked softly.",
                "\"I lost my favorite acorn,\" Squirrel sniffled. \"The shiny one.\"",
                "Mouse sat down next to Squirrel. Just sitting there, being together.",
                "\"I could help you look for it,\" Mouse offered.",
                "They searched under leaves and behind rocks. They didn't find the shiny acorn...",
                "But they found something else. \"Look! A pretty stone!\" said Mouse.",
                "Squirrel held the smooth stone. \"It's not my acorn... but it's special because you helped me find it.\"",
                "\"Small things can mean a lot,\" Mouse realized. \"Like sitting with someone. Or helping them search.\"",
                "Squirrel hugged Mouse. \"Your kindness made my sad day better.\""
            ],
            reflectionPrompt: "How did Mouse show kindness to Squirrel?",
            affirmation: "Kindness counts."
        ),
        
        "A5": StoryContent(
            id: "A5_story",
            lessonId: "A5",
            duration: .long,
            title: "The Power of Pretend",
            paragraphs: [
                "Kitten stared at a cardboard box. It was just a regular, brown box.",
                "\"What do you see?\" asked Puppy.",
                "\"I see...\" Kitten's eyes sparkled. \"A ROCKET SHIP!\"",
                "Suddenly the box wasn't a box anymore. It was a silver rocket with blinking lights!",
                "\"Let's go to the moon!\" Kitten climbed in. Puppy scrambled in too.",
                "\"10... 9... 8...\" they counted together. \"BLAST OFF!\"",
                "The living room became outer space. Cushions were asteroids. The lamp was a distant star.",
                "\"I see moon rocks!\" Puppy pointed at pillows.",
                "They floated (crawled) around their moon, collecting treasures (toys) for science (fun).",
                "\"That was amazing,\" said Puppy when they returned. \"But... it's still just a box?\"",
                "Kitten smiled. \"Our imagination made it more. Pretending is like magic we carry inside us.\"",
                "\"What should it be next? A submarine? A castle?\"",
                "The box waited, ready to become anything at all."
            ],
            reflectionPrompt: "What did the box become in the story?",
            affirmation: "Imagination is a superpower."
        ),
        
        "A6": StoryContent(
            id: "A6_story",
            lessonId: "A6",
            duration: .medium,
            title: "Why Rules Make Games Fun",
            paragraphs: [
                "The forest animals wanted to play hide and seek.",
                "\"I'll count to ten!\" said Deer. \"Everyone hide!\"",
                "But Raccoon had other ideas. \"I don't want to hide. I'll just run around!\"",
                "Deer counted. Rabbit hid behind a tree. Frog hid under a leaf. Raccoon... ran in circles.",
                "\"Found you, Rabbit!\" said Deer. \"Found you, Frog!\"",
                "\"What about me?\" said Raccoon. \"Why didn't you find me?\"",
                "\"You weren't hiding,\" Rabbit explained. \"That's not how the game works.\"",
                "Raccoon felt left out. \"I don't understand...\"",
                "\"The RULES help everyone play the SAME game together,\" said wise old Owl. \"Without rules, it's not really hide and seek.\"",
                "\"Oh!\" Raccoon understood now. \"Can we play again? I'll hide this time, I promise.\"",
                "This time, everyone followed the rules. And everyone had fun. Even Raccoon."
            ],
            reflectionPrompt: "Why was it more fun when everyone followed the rules?",
            affirmation: "Rules help us play together."
        ),
        
        "A7": StoryContent(
            id: "A7_story",
            lessonId: "A7",
            duration: .medium,
            title: "How Friends Play Together",
            paragraphs: [
                "Elephant and Ladybug wanted to play, but they were so different!",
                "\"Let's play catch!\" said Elephant, throwing a big ball.",
                "The ball was bigger than Ladybug's whole body! \"That's too big for me...\"",
                "\"Let's fly around!\" said Ladybug, zooming through the air.",
                "\"But I can't fly,\" Elephant sighed. His ears weren't wings.",
                "They sat down, feeling stuck. How could such different friends play together?",
                "\"What if...\" Ladybug had an idea. \"What if you blow bubbles and I fly through them?\"",
                "Elephant blew the biggest bubbles ever! Ladybug flew through each one—POP! POP! POP!",
                "They were both laughing. \"We found something we can BOTH do!\" Elephant cheered.",
                "\"Being different doesn't mean we can't play,\" said Ladybug. \"It means we get to invent new games!\""
            ],
            reflectionPrompt: "How did Elephant and Ladybug learn to play together?",
            affirmation: "Friends find ways to play together."
        ),
        
        "A8": StoryContent(
            id: "A8_story",
            lessonId: "A8",
            duration: .short,
            title: "Words Are Better Than Hitting",
            paragraphs: [
                "Turtle and Duck were playing with blocks when something happened.",
                "Duck knocked down Turtle's tower—CRASH!",
                "Turtle felt hot inside. His hands wanted to push Duck!",
                "He took a breath. He remembered: use words, not hands.",
                "\"I'm MAD,\" Turtle said in a big voice. \"You knocked my tower down!\"",
                "Duck looked surprised. \"Oh no! I didn't mean to. I was reaching for the red block.\"",
                "\"It was an accident?\" Turtle asked.",
                "\"Yes! I'm sorry. Can I help you rebuild it?\"",
                "Turtle's hot feeling got smaller. \"Okay. Let's make it even taller.\"",
                "Using words helped Duck understand. And Turtle felt proud he didn't push."
            ],
            reflectionPrompt: "What did Turtle say instead of pushing?",
            affirmation: "You used words to help."
        ),
        
        "A9": StoryContent(
            id: "A9_story",
            lessonId: "A9",
            duration: .medium,
            title: "Waiting Is Hard — But Worth It",
            paragraphs: [
                "Caterpillar planted a tiny seed. \"When will it grow?\" she asked.",
                "\"It takes time,\" said Butterfly. \"You have to wait.\"",
                "The next day: nothing. \"Where's my flower?\"",
                "The next week: nothing. \"This is SO hard!\"",
                "The next month: still waiting. Caterpillar almost gave up.",
                "But she kept watering. Kept watching. Kept hoping.",
                "Then one morning—a tiny green sprout poked through the soil!",
                "\"IT'S GROWING!\" Caterpillar danced with joy.",
                "Weeks later, a beautiful flower bloomed. The most beautiful one in the whole garden.",
                "\"Was the wait worth it?\" asked Butterfly.",
                "Caterpillar smiled at her flower. \"The wait made it even more special.\""
            ],
            reflectionPrompt: "What did Caterpillar have to do while waiting?",
            affirmation: "Waiting is hard — and you can do hard things."
        ),
        
        "A10": StoryContent(
            id: "A10_story",
            lessonId: "A10",
            duration: .medium,
            title: "Trying Something New",
            paragraphs: [
                "Baby Bird sat on the edge of the nest, looking down. Down was very, very far.",
                "\"Come fly!\" called Mama Bird. \"You can do it!\"",
                "\"But what if I fall?\" Baby Bird's heart beat fast.",
                "\"You might wobble at first. That's okay. Wobbling is part of learning.\"",
                "Baby Bird stretched one tiny wing. Then the other. They felt so small!",
                "\"What if I'm not good at it?\" Baby Bird asked.",
                "\"No one is good at new things right away,\" Mama said gently. \"Even me.\"",
                "Baby Bird took a deep breath. One hop... and—",
                "FLUTTER! WOBBLE! FLAP FLAP FLAP!",
                "Baby Bird was FLYING! A little wobbly, a little scared, but flying!",
                "\"I did something new!\" Baby Bird chirped. \"It was scary AND exciting!\"",
                "\"That's called being brave,\" Mama smiled. \"And I'm so proud of you.\""
            ],
            reflectionPrompt: "How did Baby Bird feel about trying something new?",
            affirmation: "Being brave means trying new things."
        )
    ]
    
    // MARK: - Ages 6-8 Stories
    static let age6to8: [String: StoryContent] = [
        "B1": StoryContent(
            id: "B1_story",
            lessonId: "B1",
            duration: .medium,
            title: "That's Not Fair! (Or Is It?)",
            paragraphs: [
                "At soccer practice, Coach gave out water bottles. Max got a big one. Leo got a smaller one.",
                "\"That's not FAIR!\" Leo said right away. \"His is bigger!\"",
                "Coach smiled. \"Is it? Let's think about this.\"",
                "\"Max just ran five extra laps because he wanted to practice more. He's very thirsty.\"",
                "Leo thought about it. He had rested during those laps.",
                "\"So... he needs more water because he worked harder?\"",
                "\"Exactly,\" said Coach. \"Fair doesn't always mean everyone gets exactly the same thing.\"",
                "\"Sometimes fair means everyone gets what they need.\"",
                "Leo nodded slowly. \"I guess if I ran more, I'd want more water too.\"",
                "\"And,\" Coach added, \"if something feels unfair, it's good to ask questions first instead of just getting upset.\"",
                "Leo tried his water. It was just the right amount for him."
            ],
            reflectionPrompt: "Why did Max and Leo get different amounts of water?",
            affirmation: "You thought it through."
        ),
        
        "B2": StoryContent(
            id: "B2_story",
            lessonId: "B2",
            duration: .medium,
            title: "Being Counted On",
            paragraphs: [
                "Zara promised to bring supplies for the class project—glue, scissors, and paper.",
                "But on project day, Zara woke up and thought: 'I'd rather just stay in bed.'",
                "She almost said she was sick. Almost left the supplies at home.",
                "But then she imagined her group. Waiting. With no glue. No scissors. No paper.",
                "\"They're counting on me,\" Zara whispered.",
                "She got up. Gathered everything. Made it to school right on time.",
                "\"You came!\" her friend Mia cheered. \"We couldn't have done this without you!\"",
                "The project turned out amazing—everyone contributed their part.",
                "\"That felt good,\" Zara admitted later. \"Being someone people can count on.\"",
                "Her teacher nodded. \"That's called being reliable. It's one of the best things you can be.\""
            ],
            reflectionPrompt: "Why was it important that Zara brought the supplies?",
            affirmation: "People can count on you."
        ),
        
        "B3": StoryContent(
            id: "B3_story",
            lessonId: "B3",
            duration: .medium,
            title: "Walking in Someone Else's Shoes",
            paragraphs: [
                "Kai was annoyed. His little sister Emma kept following him everywhere.",
                "\"Go away! You're so annoying!\" Kai snapped.",
                "Emma's face crumpled. She ran to her room. Kai felt a twist in his stomach.",
                "Mom sat next to him. \"What do you think Emma was feeling?\"",
                "\"I don't know... probably sad?\" Kai mumbled.",
                "\"Why do you think she keeps following you?\"",
                "Kai thought about it. Emma was new at school. She didn't have many friends yet. Kai was the person she knew best.",
                "\"Maybe... she's lonely? And she just wants to be with me?\"",
                "\"That's called seeing things from her perspective,\" Mom said. \"Imagining how someone else feels.\"",
                "Kai found Emma in her room. \"Hey. Want to build a pillow fort with me?\"",
                "Emma's whole face lit up. \"REALLY?\"",
                "\"Really. But just for a little while. Then I need some Kai time. Deal?\"",
                "\"Deal!\" Emma hugged him. And somehow, Kai didn't mind."
            ],
            reflectionPrompt: "What did Kai learn about Emma's feelings?",
            affirmation: "You saw things from someone else's view."
        ),
        
        "B4": StoryContent(
            id: "B4_story",
            lessonId: "B4",
            duration: .short,
            title: "The Power of Focus",
            paragraphs: [
                "Maya had homework. But also: a buzzing phone, a loud TV, and a wiggly puppy.",
                "Every time she tried to read, something pulled her attention away.",
                "Buzz! She checked her phone. Bark! She petted the puppy. Laugh track! She looked at the TV.",
                "Thirty minutes later: zero homework done.",
                "\"I need focus mode,\" Maya decided.",
                "She put the phone in another room. Asked Dad to turn down the TV. Gave the puppy a chew toy.",
                "Then she set a timer: fifteen minutes of JUST homework.",
                "It felt hard at first. Her brain wanted to wander. But she kept bringing it back.",
                "DING! Timer done. And—her homework was finished!",
                "\"Whoa. That was fast,\" Maya realized. Focus was like a superpower she didn't know she had."
            ],
            reflectionPrompt: "What did Maya do to help herself focus?",
            affirmation: "Focus helps you finish."
        ),
        
        "B5": StoryContent(
            id: "B5_story",
            lessonId: "B5",
            duration: .medium,
            title: "Thinking It Through",
            paragraphs: [
                "Finn's robot wouldn't work. He tried the power button—nothing. He shook it—nothing.",
                "\"ARGH! It's broken!\" He almost threw it in the trash.",
                "\"Wait,\" said Grandpa. \"Have you thought it through?\"",
                "\"What do you mean?\"",
                "\"Before deciding it's broken, let's think step by step.\"",
                "Grandpa asked: \"Does it have batteries?\" Finn checked. Yes.",
                "\"Are the batteries in correctly?\" Finn looked closer. The plus and minus signs... they were wrong!",
                "He switched them around. Pressed the button. WHIRRRR! The robot came to life!",
                "\"I almost threw away a perfectly good robot!\" Finn laughed.",
                "\"Thinking it through takes a bit longer,\" Grandpa said. \"But it helps you solve problems instead of giving up.\""
            ],
            reflectionPrompt: "What was actually wrong with the robot?",
            affirmation: "You thought it through step by step."
        ),
        
        "B6": StoryContent(
            id: "B6_story",
            lessonId: "B6",
            duration: .medium,
            title: "Trying Again",
            paragraphs: [
                "Jade wanted to do a cartwheel SO badly. She watched the other kids flip across the grass like it was easy.",
                "She tried. Wobble, crash, fall. Her hands went the wrong way, her legs went— everywhere.",
                "\"I can't do it. I'll never do it.\" Jade sat in the grass, defeated.",
                "Her friend Noah sat beside her. \"You know I couldn't ride a bike for ages, right?\"",
                "\"Really?\" Jade couldn't imagine Noah NOT riding a bike.",
                "\"Fell off a hundred times. Scraped both knees. But I kept trying. Tiny bit better each time.\"",
                "Jade looked at the grass. \"What if I fall again?\"",
                "\"You probably will,\" Noah said honestly. \"But each fall teaches you something.\"",
                "Jade took a breath. Tried again. Fell again. But this time she noticed—her legs were straighter.",
                "\"Better!\" Noah cheered. \"Keep going!\"",
                "She didn't land a perfect cartwheel that day. But she got closer. And the next day, closer still."
            ],
            reflectionPrompt: "What did Noah tell Jade about learning new things?",
            affirmation: "Every try teaches you something."
        ),
        
        "B7": StoryContent(
            id: "B7_story",
            lessonId: "B7",
            duration: .medium,
            title: "What Makes a Real Friend",
            paragraphs: [
                "Alex had two friends: Jordan and Tyler.",
                "Jordan always agreed with Alex. \"Great idea!\" \"You're totally right!\" Never any different opinion.",
                "Tyler sometimes said, \"Actually, I think differently,\" or \"I'm not sure that's a good idea.\"",
                "One day, Alex had a plan to copy homework from the internet.",
                "Jordan said, \"Great idea!\" like always.",
                "Tyler said, \"I don't think you should do that. It's cheating.\"",
                "Alex got mad at Tyler. \"You're supposed to be on my side!\"",
                "But later, Alex got caught copying. Big trouble. Jordan just shrugged: \"Wasn't my idea.\"",
                "Tyler sat with Alex during detention. \"I tried to warn you because I care about you.\"",
                "Alex realized something. A real friend isn't someone who just agrees with everything.",
                "A real friend tells you the truth—even when it's hard to hear."
            ],
            reflectionPrompt: "What made Tyler a real friend?",
            affirmation: "Real friends are honest with each other."
        ),
        
        "B8": StoryContent(
            id: "B8_story",
            lessonId: "B8",
            duration: .long,
            title: "Choosing Right — And Knowing Why",
            paragraphs: [
                "Priya found a wallet on the playground. Inside was money—a lot of money.",
                "\"Finders keepers!\" said someone behind her. \"Lucky you!\"",
                "Priya looked at the wallet. There was also a library card with a name: Maria Santos.",
                "She imagined Maria. Looking everywhere. Worried. Maybe that money was for something important.",
                "\"I should bring it to the office,\" Priya said.",
                "\"Why?\" her friend asked. \"No one saw you find it.\"",
                "Priya thought about it. \"Just because no one sees doesn't mean it's right.\"",
                "She brought the wallet to the principal. An hour later, Maria came to thank her.",
                "\"That money was to buy medicine for my grandma,\" Maria said, eyes watering. \"Thank you so much.\"",
                "Priya's friend found her later. \"I guess... you did the right thing.\"",
                "\"Yeah,\" said Priya. \"And I feel good about it. That's how you know.\""
            ],
            reflectionPrompt: "How did Priya know she made the right choice?",
            affirmation: "Doing right feels right."
        ),
        
        "B9": StoryContent(
            id: "B9_story",
            lessonId: "B9",
            duration: .medium,
            title: "Making Something New",
            paragraphs: [
                "Eli's assignment: make something that represents you. Everyone else seemed to know exactly what to do.",
                "\"I'll paint a soccer ball,\" said one kid. \"I'll draw my dog,\" said another.",
                "Eli stared at blank paper. \"I don't know what represents ME.\"",
                "He thought about his life. He liked a lot of things, but none felt special enough.",
                "Then he had an idea. What if he created something that had never existed before?",
                "He grabbed different materials: paper, wood, string, old buttons. He started combining them without a plan.",
                "It became a... thing. A hanging mobile with different objects at different levels.",
                "\"Each piece is something I like a little,\" Eli explained. \"But together, they show all of me.\"",
                "The teacher smiled. \"You didn't copy anyone else. You made something totally original.\"",
                "Eli felt proud. Creating something new—something only he could make—was the best feeling."
            ],
            reflectionPrompt: "What did Eli learn about creating something?",
            affirmation: "Creating something new is amazing."
        ),
        
        "B10": StoryContent(
            id: "B10_story",
            lessonId: "B10",
            duration: .short,
            title: "Practice Makes Progress",
            paragraphs: [
                "Sam was learning piano. His fingers felt clumsy. The notes sounded wrong.",
                "\"Why can't I just be good at this already?\" he groaned after a rough practice.",
                "His teacher smiled. \"Let me tell you a secret: 'good' isn't a place you arrive at.\"",
                "\"What do you mean?\"",
                "\"Watch.\" She showed him a video of a famous pianist. \"Now watch this.\"",
                "It was the same pianist—as a kid. Fumbling through the same beginner songs Sam was learning.",
                "\"She wasn't born good. She became good. Through thousands of hours of practice.\"",
                "Sam looked at his piano. \"So if I practice...\"",
                "\"You get a tiny bit better each time. So tiny you might not notice. But it adds up.\"",
                "Sam played the song again. It wasn't perfect. But it was better than yesterday.",
                "And that was enough."
            ],
            reflectionPrompt: "What did Sam learn about getting better at something?",
            affirmation: "Practice makes progress."
        )
    ]
    
    // MARK: - Ages 8-10 Stories
    static let age8to10: [String: StoryContent] = [
        "C1": StoryContent(
            id: "C1_story",
            lessonId: "C1",
            duration: .medium,
            title: "Finding Your Team",
            paragraphs: [
                "Nadia was new at school. Everyone already had their groups. Their inside jokes. Their lunch tables.",
                "She tried the sporty kids—too competitive. The art kids—nice, but she couldn't draw. She felt like a puzzle piece that didn't fit.",
                "Then she found the robotics club. Kids hunched over laptops, wires everywhere, robots beeping.",
                "\"Want to help?\" asked a girl named Ruby. \"We need someone to test the obstacle course.\"",
                "Nadia wasn't an expert. But she had ideas. \"What if we added a sensor here?\"",
                "\"That's... actually genius,\" said Marcus, another team member.",
                "Week by week, Nadia became part of the team. Not because she was the best—but because she showed up and contributed.",
                "At the competition, their robot finished third. They cheered like they'd won first.",
                "\"You know what I like about this team?\" Nadia said. \"We're not just a group. We're like... a belonging.\"",
                "Ruby grinned. \"Welcome to your people, Nadia.\""
            ],
            reflectionPrompt: "How did Nadia find where she belonged?",
            affirmation: "Finding your team takes time—and it's worth it."
        ),
        
        "C2": StoryContent(
            id: "C2_story",
            lessonId: "C2",
            duration: .long,
            title: "When People Are Mean",
            paragraphs: [
                "Someone wrote something mean about Marcus online. He didn't even know who did it.",
                "\"Just ignore it,\" his friend said. But the words echoed in his head. They stung.",
                "At school, he wondered: Who wrote it? Does everyone think that?",
                "He talked to his mom. \"Why do people say mean things?\"",
                "\"Sometimes because they're hurting too,\" she said. \"Sometimes to feel powerful. Often, it's not really about you.\"",
                "\"But it FEELS like it's about me.\"",
                "\"It does. And it's okay to feel hurt. What matters is what you do next.\"",
                "Marcus thought about it. He could be mean back—but that would just spread more pain.",
                "He could let it destroy him—but that would let the mean person win.",
                "Or... he could focus on the people who actually knew him. Who actually cared.",
                "He texted Ruby and Nadia. 'Bad day. Robotics after school?'",
                "'We'll be there,' they replied instantly.",
                "The mean words didn't disappear. But surrounded by real friends, they got quieter."
            ],
            reflectionPrompt: "What helped Marcus deal with the mean words?",
            affirmation: "You don't face hard moments alone."
        ),
        
        "C3": StoryContent(
            id: "C3_story",
            lessonId: "C3",
            duration: .medium,
            title: "Speaking Up",
            paragraphs: [
                "Leila saw something wrong. A kid was making fun of Amir's accent—every single day.",
                "Amir laughed along, pretending it didn't hurt. But Leila noticed he was eating lunch alone more often.",
                "She wanted to say something. But what if people thought she was annoying? What if they turned on her?",
                "Her stomach churned every time it happened. Saying nothing was starting to feel worse than saying something.",
                "One day, she found her voice: \"That's not funny. Leave him alone.\"",
                "The room got quiet. She felt everyone's eyes. Her face burned.",
                "But then: \"Yeah, it's not funny,\" said another kid. And another.",
                "The teasing kid looked around, outnumbered, and walked away.",
                "After class, Amir found Leila. \"Thank you. I didn't know anyone noticed.\"",
                "\"I noticed,\" she said. \"And I should have said something sooner.\"",
                "Speaking up was scary. But staying silent started to feel scarier."
            ],
            reflectionPrompt: "What made Leila finally speak up?",
            affirmation: "Your voice matters."
        ),
        
        "C4": StoryContent(
            id: "C4_story",
            lessonId: "C4",
            duration: .short,
            title: "Handling Big Emotions",
            paragraphs: [
                "Dante's heart was racing. His thoughts were loud. Everything felt too much.",
                "He'd failed a test. His best friend was moving away. And his parents kept arguing.",
                "The feelings piled up like a tower about to crash.",
                "He went to his room. Closed the door. Put on headphones. Music. Just music.",
                "Slowly, the tower stopped swaying. The thoughts got quieter.",
                "He took out his journal. Wrote down everything, messy and raw. Not fixing anything—just getting it out.",
                "\"I'm overwhelmed,\" he wrote. \"Too many things at once.\"",
                "Seeing it on paper helped. The feelings weren't any smaller. But they were organized now.",
                "He could deal with one thing at a time. Not all of it at once.",
                "Big emotions didn't have to take over. He had tools. And he knew how to use them."
            ],
            reflectionPrompt: "What did Dante do when everything felt like too much?",
            affirmation: "You can handle big emotions."
        ),
        
        "C5": StoryContent(
            id: "C5_story",
            lessonId: "C5",
            duration: .medium,
            title: "Getting to Know Yourself",
            paragraphs: [
                "Quinn had a question: Who am I?",
                "Not their name or age. But like—who are they really? What do they actually think, like, believe?",
                "It started with small noticings. 'I laugh loudest at puns. I feel calm near water. I get angry when people litter.'",
                "They started a list called 'Things About Me' in their notebook.",
                "\"I'm someone who thinks a lot about fairness.\"",
                "\"I'd rather have two close friends than twenty surface ones.\"",
                "\"I actually like learning? Just not always the school way.\"",
                "Some things were confusing. They liked sports AND books. They were shy AND liked performing.",
                "\"Can I be more than one thing?\" Quinn asked their aunt.",
                "\"You SHOULD be more than one thing,\" Aunt Maya said. \"Humans are complicated. That's what makes us interesting.\"",
                "Quinn kept adding to the list. Not to finish it—but to keep learning who they were becoming."
            ],
            reflectionPrompt: "Why did Quinn make a list about themselves?",
            affirmation: "Knowing yourself is a journey."
        ),
        
        "C6": StoryContent(
            id: "C6_story",
            lessonId: "C6",
            duration: .long,
            title: "Doing the Right Thing",
            paragraphs: [
                "Harper found out their friend was cheating—not on a small quiz, but on the big final exam.",
                "\"Don't tell anyone,\" the friend begged. \"I'll get in so much trouble.\"",
                "Harper didn't want to get their friend in trouble. But this didn't feel right either.",
                "They thought about it for days. If they said nothing, was that the same as helping them cheat?",
                "They talked to their dad without naming names. \"What do you do when doing right feels wrong?\"",
                "\"It's hard,\" Dad said. \"But ask yourself: a year from now, which choice will you respect?\"",
                "Harper thought about it. Having a friend who cheats. Helping them get away with it. Then what?",
                "They went to their friend. \"I can't tell on you. But I want you to tell the truth yourself.\"",
                "\"Are you serious?\"",
                "\"I'm serious. And I'll go with you. I'll support you through the consequences.\"",
                "It wasn't easy. There was trouble. But also relief. And a friendship rebuilt on honesty."
            ],
            reflectionPrompt: "What did Harper decide to do about the cheating?",
            affirmation: "Hard choices shape who you become."
        ),
        
        "C7": StoryContent(
            id: "C7_story",
            lessonId: "C7",
            duration: .medium,
            title: "Asking Better Questions",
            paragraphs: [
                "In class, Mira always had answers. She was the 'smart one.' It felt good... until it didn't.",
                "One day, a visiting scientist came to talk. Mira knew some answers before the questions were done.",
                "But the scientist wasn't impressed by answers. She was fascinated by QUESTIONS.",
                "\"The best scientists don't have all the answers,\" she said. \"They have the most interesting questions.\"",
                "Mira felt something shift. \"But... if I ask questions, doesn't that mean I don't know?\"",
                "\"It means you're curious. And curiosity is more powerful than knowing.\"",
                "Mira tried something new. Instead of racing to answer, she asked: \"Why does that work? What would happen if...?\"",
                "The questions led to more questions. Bigger, more fascinating ones.",
                "Being the one with questions felt different. More alive. Like her brain was opening doors instead of closing them."
            ],
            reflectionPrompt: "What did the scientist teach Mira?",
            affirmation: "Asking questions is a superpower."
        ),
        
        "C8": StoryContent(
            id: "C8_story",
            lessonId: "C8",
            duration: .medium,
            title: "Planning for Tomorrow",
            paragraphs: [
                "Jordan wanted to learn guitar. Like, REALLY wanted to.",
                "But a year passed, and the guitar sat in the corner. Still dusty. Still untouched.",
                "\"Why haven't I learned?\" Jordan asked themselves.",
                "The truth: they wanted the result (playing awesome songs) but hadn't thought about the path.",
                "So they made a plan. A real one. Written down.",
                "Week 1: Learn three chords.",
                "Week 2-4: Practice those chords 10 minutes a day.",
                "Month 2: Learn one simple song.",
                "Suddenly 'learn guitar' wasn't a vague dream. It was steps. Manageable steps.",
                "Some days, they didn't feel like practicing. But the plan reminded them: just 10 minutes. You can do 10 minutes.",
                "Six months later, Jordan played a song at the family dinner. Imperfect, but complete.",
                "\"How did you learn so fast?\" someone asked.",
                "Jordan smiled. \"I didn't learn fast. I learned steady.\""
            ],
            reflectionPrompt: "What helped Jordan finally learn guitar?",
            affirmation: "A plan turns dreams into steps."
        ),
        
        "C9": StoryContent(
            id: "C9_story",
            lessonId: "C9",
            duration: .medium,
            title: "Bouncing Back Stronger",
            paragraphs: [
                "Avery didn't make the team. The list was posted, and their name wasn't there.",
                "It hurt. Really hurt. They'd practiced all summer. It wasn't supposed to go this way.",
                "The first few days were hard. Every time they saw someone in team jersey, the hurt came back.",
                "But Avery noticed something. The pain didn't stay at the same level. Day by day, it got a little lighter.",
                "They started thinking: Okay, I didn't make it. What now?",
                "Option 1: Quit forever. Option 2: Give up on growth. Option 3: Try a different angle.",
                "They asked the coach for feedback. \"You've got skill. But your endurance needs work.\"",
                "Avery started running every morning. Not for the team—for themselves. To get stronger.",
                "The next tryouts were a year away. But Avery wasn't waiting. They were building.",
                "\"I might not make it next time either,\" they thought. \"But I'll be better than I was. And that matters.\""
            ],
            reflectionPrompt: "What did Avery do after they didn't make the team?",
            affirmation: "Setbacks can be setups for comebacks."
        ),
        
        "C10": StoryContent(
            id: "C10_story",
            lessonId: "C10",
            duration: .long,
            title: "Becoming You",
            paragraphs: [
                "Sage used to think that someday they would finally become 'themself.' Like a finish line.",
                "But lately, they realized something: they were already becoming. Every day.",
                "They made a list of Sage facts:",
                "- Loves the smell of rain",
                "- Cares deeply about animals",
                "- Gets nervous before speaking but does it anyway",
                "- Is learning to be okay with not being perfect",
                "Some things about them had stayed the same since they were little. Some things had changed completely.",
                "And some things were still... forming.",
                "\"Who will I be in ten years?\" Sage wondered.",
                "They couldn't know for sure. But they knew one thing: they would be built from all their choices, small and big.",
                "The books they read. The people they treated kindly. The hard things they tried anyway.",
                "\"Becoming me isn't a destination,\" Sage wrote in their journal. \"It's the whole journey.\"",
                "And that felt right. They weren't rushing to be someone. They were discovering who they were becoming."
            ],
            reflectionPrompt: "What did Sage realize about becoming who they are?",
            affirmation: "You are becoming—every day."
        )
    ]
    
    // MARK: - Get Story
    static func getStory(for lessonId: String, duration: StoryDuration = .medium) -> StoryContent? {
        // Find the story in the appropriate age band
        if let story = age4to6[lessonId] {
            return story
        }
        if let story = age6to8[lessonId] {
            return story
        }
        if let story = age8to10[lessonId] {
            return story
        }
        return nil
    }
    
    // MARK: - Get All Stories for Lesson
    static func getAllStories(for lessonId: String) -> StoryContent? {
        return getStory(for: lessonId)
    }
}
