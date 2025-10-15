// Importer les modules nécessaires
const express = require('express');
const cors = require('cors');

// Initialiser l'application Express
const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Base de données simulée
const questions = [
  {
    id: 1,
    question: 'Quel pays est le plus grand en superficie ?',
    answers: ['USA', 'Chine', 'Russie', 'Canada'],
    correctAnswer: 'Russie',
  },
  {
    id: 2,
    question: 'Quel est le plus grand océan sur Terre ?',
    answers: ['Océan Atlantique', 'Océan Indien', 'Océan Arctique', 'Océan Pacifique'],
    correctAnswer: 'Océan Pacifique',
  },
  {
    id: 3,
    question: 'Quel est le symbole chimique de l\'eau ?',
    answers: ['O2', 'H2O', 'CO2', 'N2'],
    correctAnswer: 'H2O',
  },
];

// Route pour obtenir les questions
app.get('/questions', (req, res) => {
  res.json(questions.map(({ id, question, answers }) => ({ id, question, answers })));
});

// Route pour valider une réponse
app.post('/validate', (req, res) => {
  const { questionId, selectedAnswer } = req.body;

  const question = questions.find(q => q.id === questionId);
  if (!question) {
    return res.status(404).json({ message: 'Question non trouvée' });
  }

  const isCorrect = question.correctAnswer === selectedAnswer;
  res.json({ isCorrect });
});

// Démarrer le serveur
app.listen(PORT, () => {
  console.log(`Serveur démarré sur le port ${PORT}`);
});
