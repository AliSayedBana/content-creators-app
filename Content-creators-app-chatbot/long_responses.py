import random

R_EATING = "I don't like eating anything because I'm a bot obviously!"
R_ADVICE = "If I were you, I would go to the internet and type exactly what you wrote there!"
R_CONTENT_CREATOR = "A content creator is someone who produces and publishes various forms of content, such as articles, videos, images, or other media. They often share their work on platforms like YouTube, Instagram, blogs, or podcasts. Content creators aim to engage and entertain their audience, building a community around their creative output. Whether it's educational, informative, or purely for entertainment, content creators play a significant role in the digital landscape."
R_POSITIVE_RESPONSE = "Happy to hear that! If you have any questions about content creators, feel free to ask."
R_CONTENT_CREATION ="Content creation refers to the process of producing and sharing creative material for a specific audience. This material, often referred to as 'content' ,can take various forms and is typically designed to inform, entertain, or engage the intended audience. Content creation spans a wide range of mediums and platforms"
def unknown():
    response = ["Could you please re-phrase that? ",
                "...",
                "i am a simple content creator chatbot just ask me about content creation",
                "What does that mean?",
                "I'm not sure what you're asking.",
                "I'm just a simple bot helping the content creators to provide them some ideas,Please clarify what you want?"]  
    return random.choice(response)
#content creation ideas

IDEAS = [
    "Start a blog about your favorite hobby.",


    "'Virtual Travel Experience Series:'  Create a virtual travel experience series where you take your audience on virtual journeys to different places around the world. Utilize a combination of high-quality videos, engaging narration, and interactive elements to make viewers feel like they're exploring new destinations. Share interesting facts, local cuisines, and cultural insights to make the experience immersive. You can create themed episodes, such as 'A Day in Tokyo' or 'Exploring the Mediterranean Coast', and encourage your audience to suggest destinations for future episodes.",
  #____________________________________________________________________________________________________________________________________________________________________________________
  #____________________________________________________________________________________________________________________________________________________________________________________
    "'Create an Online Course:' Develop a comprehensive online course about a topic you are passionate about. Share your knowledge with others through platforms like Udemy or Teachable.",
  #____________________________________________________________________________________________________________________________________________________________________________________
  #____________________________________________________________________________________________________________________________________________________________________________________
    "365 Days of Creativity Challenge:Embark on a '365 Days of Creativity' challenge where you commit to creating and sharing something new every day for a year. This can include various forms of content such as short videos, blog posts, photography, illustrations, or any other medium you're passionate about. Each day, focus on a different theme, topic, or style to keep your content diverse and engaging.This challenge not only provides a consistent stream of content but also pushes you to explore and refine your creative skills. It's a great way to build a portfolio, connect with a community interested in your creative journey, and showcase your growth over time.Remember to use relevant hashtags, create a dedicated social media account or blog for your challenge, and invite your audience to participate by sharing their own daily creative endeavors.",
    "'Digital Art Showcase:' Explore digital art creation. Design and showcase your artwork on platforms like DeviantArt or Instagram. Experiment with various styles and techniques.",
  #____________________________________________________________________________________________________________________________________________________________________________________
  #____________________________________________________________________________________________________________________________________________________________________________________
    "Interactive Storytelling: Start an interactive storytelling project where your audience contributes to the plot. You can use platforms like Instagram or Twitter for audience participation.",
  #____________________________________________________________________________________________________________________________________________________________________________________
    "'Collaborative Music Production:' Collaborate with other musicians or artists to create unique music tracks. Use online collaboration tools to contribute to the production process.",
  #____________________________________________________________________________________________________________________________________________________________________________________
    "'Artistic Photography Series:' Create a photography series with a specific theme or concept. Share your work on platforms like Flickr or Instagram to engage with a broader audience.",
    #____________________________________________________________________________________________________________________________________________________________________________________
    "'Interactive Coding Challenges:' Launch coding challenges on platforms like GitHub or social media. Encourage collaboration and problem-solving within the coding community."
]
def generate_random_idea():
    return random.choice(IDEAS)