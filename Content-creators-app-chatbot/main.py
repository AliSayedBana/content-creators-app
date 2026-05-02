import re
import long_responses as long
conversation_history = []
last_response = ""


def message_probability(user_message, recognised_words, single_response=False, required_words=[]):
    message_certainty = 0
    has_required_words = True

    # Counts how many words are present in each predefined message
    for word in user_message:
        if word in recognised_words:
            message_certainty += 1

    # Calculates the percent of recognised words in a user message
    percentage = float(message_certainty) / float(len(recognised_words))

    # Checks that the required words are in the string
    for word in required_words:
        if word not in user_message:
            has_required_words = False
            break

    # Must either have the required words, or be a single response
    if has_required_words or single_response:
        return int(percentage * 100)
    else:
        return 0


def check_all_messages(message):
    global last_response
    highest_prob_list = {}

    # Simplifies response creation / adds it to the dict
    def response(bot_response, list_of_words, single_response=False, required_words=[]):
        nonlocal highest_prob_list
        highest_prob_list[bot_response] = message_probability(message, list_of_words, single_response, required_words)

    # Responses -------------------------------------------------------------------------------------------------------
    response('Hello!', ['hello', 'hi', 'hey', 'sup', 'heyo'], single_response=True)
    response('See you!', ['bye', 'goodbye'], single_response=True)
    response('I\'m doing fine, and you?', ['how', 'are', 'you', 'doing'], required_words=['how','are'])
    response('You\'re welcome!', ['thank', 'thanks'], single_response=True)
    response('Thank you!', ['i', 'love', 'you'], required_words=['love','you'])
    response(long.R_POSITIVE_RESPONSE, ['good'], single_response=True)
    response('How can I help you?', ['help', 'assist', 'support'], required_words=['help'])
    response('I am a bot, and I dont have a name, but you can call me Bot :)', ['what', 'is', 'your', 'name'], required_words=['your','name'])
    response("Nice to meet you too!", ['nice', 'to', 'meet', 'you', 'bot'],required_words=["nice",'meet'])
    response("How can  i help you?", ["okay","bot"])
    
    user_name = None
    if message_probability(message, ['my', 'name', 'is'], required_words=['my', 'name']):
       name_index = message.index('is') + 1
       if name_index < len(message):
          user_name = message[name_index]
    if user_name:
        return f"Hi {user_name}! What can I help you with in content creation?"

    if message_probability(message, ['give', 'advice'], required_words=['advice']):
       last_response = long.R_ADVICE
       return long.R_ADVICE

    if message_probability(message, ['what', 'you', 'eat'], required_words=['you', 'eat']):
       last_response = long.R_EATING
       return long.R_EATING


     # Additional responses
    if message_probability(message, ['what', 'is', 'content', 'creator'], required_words=['creators']):
       last_response = long.R_CONTENT_CREATOR
       return long.R_CONTENT_CREATOR
    if message_probability(message, ['what', 'is', 'content', 'creator'], required_words=['creator']):
       last_response = long.R_CONTENT_CREATOR
       return long.R_CONTENT_CREATOR

    if message_probability(message, ['what', 'is', 'content', 'creation'], required_words=['creation']):
       last_response = long.R_CONTENT_CREATION
       return long.R_CONTENT_CREATION
    if message_probability(message, ['give', 'idea'], required_words=['give', 'idea']):
        idea = long.generate_random_idea()
        last_response = idea
        return idea
    if message_probability(message, ['give', 'ideas']):
        idea = long.generate_random_idea()
        last_response = idea
        return idea
    if message_probability(message, ['what', 'is', 'answer', 'last'],required_words=['last','answer']):
        if last_response:
           return last_response
        else:
           return "I don't have a previous response."

 
    best_match = max(highest_prob_list, key=highest_prob_list.get)
    # print(highest_prob_list)
    # print(f'Best match = {best_match} | Score: {highest_prob_list[best_match]}')

    return long.unknown() if highest_prob_list[best_match] < 1 else best_match


# Used to get the response
def get_response(user_input):
    split_message = re.split(r'\s+|[,;?!.-]\s*', user_input.lower())
    response = check_all_messages(split_message)
    return response


# Testing the response system
while True:
    print('Bot: ' + get_response(input('You: ')))
