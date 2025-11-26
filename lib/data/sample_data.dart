import 'models/case_file.dart';
import 'models/character_file.dart';
import 'models/easter_egg_file.dart';
import 'models/level_file.dart';
import 'models/music_file.dart';
import 'models/npc_file.dart';

final List<LevelFile> sampleLevels = [
  LevelFile(
    id: 'nivel-1',
    code: 'SC-LOC-001',
    title: 'Rua Principal de São Domingues',
    subtitle: 'Centro urbano',
    summary: 'Primeira incursão em São Domingues; observar rotina e identificar padrões suspeitos.',
    environmentDescription:
        'Quarteirões estreitos, postes com fios expostos e comércio decadente. Ruídos de rádio pirata ao fundo.',
    objectives: [
      'Mapear rotas de fuga rápidas',
      'Identificar veículos suspeitos estacionados',
      'Contatar informante anônimo no beco 3'
    ],
    threats: ['Capangas dispersos', 'Câmeras ocultas em postes', 'Curiosos hostis'],
    puzzles: ['Desativar chaveamento de energia do bairro para abrir portão lateral'],
    flow: 'Entrada silenciosa > Observação > Contato com informante > Retirada sem alarde',
    importantItems: ['Mapa dobrado com marcações', 'Foto desbotada de Jessica adolescente'],
    narrativeConnection: 'Primeiro contato com o caso Snout; estabelece clima de investigação urbana.',
    tags: ['urbano', 'inicial', 'fuga'],
    postItNote: 'Início calmo. Atenção aos detalhes.',
  ),
  LevelFile(
    id: 'nivel-2',
    code: 'SC-LOC-002',
    title: 'Complexo Industrial Abandonado',
    subtitle: 'Zona leste',
    summary: 'Instalações desativadas onde rumores indicam experimentos ilegais.',
    environmentDescription:
        'Galpões enferrujados, cheiro de óleo queimado, ecos de máquinas paradas. Ventos carregam poeira química.',
    objectives: [
      'Localizar laboratório improvisado',
      'Coletar amostras de reagentes',
      'Descobrir registro fotográfico do experimento'
    ],
    threats: ['Seguranças contratados', 'Vigilância por drones pequenos', 'Alarme de movimento'],
    puzzles: ['Rerrotear energia para acessar sala trancada', 'Sequência de válvulas para liberar passagem'],
    flow: 'Infiltração pelos fundos > Desarme de vigilância > Coleta de provas > Extração pela tubulação',
    importantItems: ['Amostras químicas', 'Foto infravermelha parcialmente danificada'],
    narrativeConnection: 'Primeira menção explícita ao codinome “Snout”.',
    tags: ['industrial', 'laboratório', 'experimento'],
    postItNote: 'Uso de máscara recomendado.',
  ),
  LevelFile(
    id: 'nivel-3',
    code: 'SC-LOC-003',
    title: 'Armazém do Porto',
    subtitle: 'Distrito 9',
    summary: 'Ponto de encontro de contrabandistas ligados ao caso.',
    environmentDescription:
        'Docas úmidas, contêineres empilhados, cheiro de sal e ferrugem. Lanternas piscando à distância.',
    objectives: [
      'Interceptar conversa entre chefes locais',
      'Plantar microgravador no contêiner azul',
      'Registrar movimento de cargas noturnas'
    ],
    threats: ['Contrabandistas armados', 'Cães de guarda', 'Áreas escorregadias'],
    puzzles: ['Código numérico dos contêineres para liberar guindaste'],
    flow: 'Exploração silenciosa > Escuta clandestina > Sabotagem discreta > Extração marítima',
    importantItems: ['Gravação de áudio', 'Chave mestra de contêineres'],
    narrativeConnection: 'Primeira prova material conectando a operação à Jessica.',
    tags: ['porto', 'contrabando', 'noite'],
    postItNote: 'Mantenha perfil baixo; guindaste barulhento.',
  ),
];

final List<NpcFile> sampleNpcs = [
  NpcFile(
    id: 'npc-1',
    code: 'SC-NPC-003',
    title: 'Garçonete Informal',
    subtitle: 'Café Esquina 12',
    role: 'Informante relutante',
    summary: 'Costuma ouvir conversas de policiais e civis. Guarda recortes em uma lata de biscoitos.',
    location: 'Turnos noturnos no café',
    status: 'Cooperativa com cautela',
    demeanor: 'Desconfiada, mas curiosa',
    quotes: ['“Eu só sirvo café, não faço perguntas... quase nunca.”'],
    credibility: 'Alta',
    tags: ['informante', 'café'],
    postItNote: 'Prefere ser chamada de “Lia”.',
  ),
  NpcFile(
    id: 'npc-2',
    code: 'SC-NPC-008',
    title: 'Jovem Ansioso',
    subtitle: 'Becos de São Domingues',
    role: 'Mensageiro ocasional',
    summary: 'Entrega bilhetes em troca de proteção. Veste capuz cinza e evita contato visual.',
    location: 'Se move entre becos, aparece perto de murais',
    status: 'Instável',
    demeanor: 'Agitado, olhar corrido',
    quotes: ['“Eles sabem que você está aqui. Mas eu posso ajudar.”'],
    credibility: 'Médio',
    tags: ['mensageiro', 'rua'],
    postItNote: 'Sempre observe mãos e bolsos.',
  ),
  NpcFile(
    id: 'npc-3',
    code: 'SC-NPC-011',
    title: 'Homem Misterioso',
    subtitle: 'Pier antigo',
    role: 'Possível financiador',
    summary: 'Figura encapuzada que paga pelo silêncio dos capangas. Carrega maleta preta.',
    location: 'Pier ao entardecer',
    status: 'Ativo',
    demeanor: 'Calmo, calculista',
    quotes: ['“O caso não é seu. Vá embora enquanto pode.”'],
    credibility: 'Baixa',
    tags: ['antagonista', 'porto'],
    postItNote: 'Assobia “Nightfall Waltz” antes de falar.',
  ),
];

final List<CharacterFile> sampleCharacters = [
  CharacterFile(
    id: 'char-1',
    code: 'SC-CHR-001',
    title: 'Det. Jessica Campos',
    subtitle: 'Investigadora principal',
    summary: 'Persistente, mantém diários criptografados e fotos polaroid dos casos.',
    affiliation: 'Polícia de São Domingues',
    skills: 'Rastreamento urbano, análise de padrões, negociação',
    significance: 'Narradora implícita; conecta todas as pistas.',
    tags: ['investigadora', 'protagonista'],
    isFavorite: true,
  ),
  CharacterFile(
    id: 'char-2',
    code: 'SC-CHR-002',
    title: 'Capitão Duarte',
    subtitle: 'Comandante local',
    summary: 'Cético quanto às intuições de Jessica, mas fornece recursos discretamente.',
    affiliation: 'Polícia',
    skills: 'Tática, logística',
    significance: 'Aliado tenso; conhece segredos do departamento.',
    tags: ['polícia', 'aliado'],
  ),
];

final List<MusicFile> sampleMusics = [
  MusicFile(
    id: 'music-1',
    code: 'SC-MUS-001',
    title: 'Rua em Névoa',
    context: 'Tema ambiente do nível Rua Principal',
    mood: 'Melancólico com percussão leve',
    instrumentation: 'Piano preparado, cordas abafadas',
    notes: 'Camada de rádio estático adicionada no minuto 1:20.',
    tags: ['ambiente', 'nível 1'],
  ),
  MusicFile(
    id: 'music-2',
    code: 'SC-MUS-002',
    title: 'Rota de Fuga',
    context: 'Toca em perseguições curtas',
    mood: 'Tenso, ritmo de passos',
    instrumentation: 'Sintetizador analógico, batida seca',
    notes: 'Aumenta BPM gradualmente; loop de 45s.',
    tags: ['ação', 'perseguição'],
  ),
  MusicFile(
    id: 'music-3',
    code: 'SC-MUS-003',
    title: 'Noite no Porto',
    context: 'Tema do Armazém do Porto',
    mood: 'Obscuro, metais distantes',
    instrumentation: 'Contrabaixo, saxofone áspero',
    notes: 'Inclui som de gaivotas distorcidas ao fundo.',
    tags: ['porto', 'noite'],
  ),
];

final List<EasterEggFile> sampleEasterEggs = [
  EasterEggFile(
    id: 'egg-1',
    code: 'SC-EE-001',
    title: 'Cartaz Rasgado',
    summary: 'Cartaz de circo escondido atrás de caixa de energia no nível 1.',
    locationHint: 'Próximo ao poste com fios expostos, lado norte da rua.',
    narrativeLink: 'Referência ao desaparecimento do irmão de Jessica.',
    discoverySteps: 'Usar lanterna UV para revelar símbolos no cartaz.',
    tags: ['segredo', 'nível 1'],
  ),
  EasterEggFile(
    id: 'egg-2',
    code: 'SC-EE-002',
    title: 'Gravação Invertida',
    summary: 'Rádio no armazém toca mensagem ao contrário quando desligado e ligado rapidamente.',
    locationHint: 'Canto esquerdo do escritório suspenso.',
    narrativeLink: 'Mensagem codificada com coordenadas do laboratório.',
    discoverySteps: 'Interagir três vezes com o dial do rádio.',
    tags: ['áudio', 'porto'],
  ),
];

final Map<CaseCategory, List<CaseFile>> sampleCasesByCategory = {
  CaseCategory.nivel: sampleLevels,
  CaseCategory.npc: sampleNpcs,
  CaseCategory.personagem: sampleCharacters,
  CaseCategory.musica: sampleMusics,
  CaseCategory.easterEgg: sampleEasterEggs,
};
