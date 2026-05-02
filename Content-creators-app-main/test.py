import json
from sklearn.model_selection import train_test_split
import torch
# Load your model
from model import NeuralNet
from nltk_utils import preprocess_input, make_prediction

# Load intents from the intents.json file
with open('intents.json', 'r') as f:
    intents = json.load(f)

# Extract patterns and tags
patterns = []
tags = []
for intent in intents['intents']:
    tag = intent['tag']
    tags.append(tag)
    for pattern in intent['patterns']:
        patterns.append((pattern, tag))

# Split the data into training and testing sets
train_patterns, test_patterns = train_test_split(patterns, test_size=0.2, random_state=42)

# Load the trained model
checkpoint = torch.load('data.pth')
model_state = checkpoint['model_state']
all_words = checkpoint['all_words']
tags = checkpoint['tags']

model = NeuralNet(len(all_words), 8, len(tags))
model.load_state_dict(model_state)
model.eval()

# Evaluate accuracy
correct_predictions = 0

for pattern, actual_tag in test_patterns:
    # Tokenize and preprocess the input
    input_tensor = preprocess_input(pattern, all_words)

    # Make prediction
    predicted_tag = make_prediction(model, input_tensor, tags)

    # Check if the prediction is correct
    if predicted_tag == actual_tag:
        correct_predictions += 1

accuracy = correct_predictions / len(test_patterns)
print(f"Accuracy: {accuracy * 100:.2f}%")
