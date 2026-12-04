require('L5')
require('L5-tracery')

ourText = {
  monsters = loadStrings('monsters.txt'),
  verbs = loadStrings('verbs.txt'),
  medium = {
   'tape',
   'cassette',
   'CD',
   'USB',
   'flexidisc',
   'LP',
   'EP',
   'promo',
   'CDr',
   'bootleg',
   'vinyl',
   'minidisc',
   'record',
  },
  reviewers = {
    "Adam Rose",
	"Alberto Del Rio",
	"Alexander Rusev",
	"Andre the Giant",
	"Arn Anderson",
	"Bad News Barrett",
	"Barry Horowitz",
	"Batista",
	"Big Boss Man",
	"Big E",
	"Big Show",
	"Billy Gunn",
	"Booker T",
	"Bray Wyatt",
	"Bret \"Hitman\" Hart",
	"Brock Lesnar",
	"Brodus Clay",
	"Brutus \"The Barber\" Beefcake",
	"Cesaro",
	"Christian",
	"CM Punk",
	"Cody Rhodes",
	"Curt Hawkins",
	"Curtis Axel",
	"Damien Sandow",
	"Daniel Bryan",
	"Darren Young",
	"David Otunga",
	"Dean Ambrose",
	"Diego",
	"Dolph Ziggler",
	"Drew McIntyre",
	"Dwayne \"The Rock\" Johnson",
	"Erick Rowan",
	"Evan Bourne",
	"Fernando",
	"George \"The Animal\" Steele",
	"Goldust",
	"The Great Khali",
	"\"Hacksaw\" Jim Duggan",
	"Heath Slater",
	"The Honky Tonk Man",
	"Hornswoggle",
	"Hulk Hogan",
	"The Iron Shiek",
	"Jack Swagger",
	"Jake \"The Snake\" Roberts",
	"Jey Uso",
	"Jimmy Uso",
	"Jinder Mahal",
	"John Cena",
	"JTG",
	"Junkyard Dog",
	"Justin Gabriel",
	"Kane",
	"Kofi Kingston",
	"Koko B. Ware",
	"Luke Harper",
	"\"Macho Man\" Randy Savage",
	"Mark Henry",
	"\"The Million Dollar Man\" Ted DeBiase",
	"The Miz",
	"Mr. Perfect",
	"Paul \"Mr. Wonderful\" Orndorff",
	"\"Nature Boy\" Ric Flair",
	"R-Truth",
	"Randy Orton",
	"\"Ravishing\" Rick Rude",
	"Rey Mysterio",
	"Ricardo Rodriguez",
	"Rob Van Dam",
	"Roman Reigns",
	"\"Rowdy\" Roddy Piper",
	"Rusev",
	"Ryback",
	"Santino Marella",
	"Seth Rollins",
	"Sgt. Slaughter",
	"Shawn Michaels",
	"Sheamus",
	"Sin Cara",
	"\"Stone Cold\" Steve Austin",
	"\"Superfly\" Jimmy Snuka",
	"Titus O'Neil",
	"Triple H",
	"Tugboat",
	"Tully Blanchard",
	"Tyson Kidd",
	"The Undertaker",
	"The Ultimate Warrior",
	"William Regal",
	"Xavier Woods",
	"Yoshi Tatsu",
	"Zack Ryder"
  },
  emote = {
   'cool',
   'funk',
   'fresh',
   'bad',
   'freaky',
   'chill',
   'serious',
   'impeccable',
   'horrible',
   'bland',
   'stoned',
   'ripping',
   'boring',
   'oldschool',
   'new',
   'novel',
   'fab'
  },
  modifier = {
   'serious',
   'high-end',
   'impeccable',
   'absolutel',
   'mid',
   'sick',
   'cream of the crop',
   'busted',
   'uber',
   'ultra',
   'quintessential',
   'essential',
   'highly',
   'just',
   'perfectly',
   'clearly',
   'cleverly',
   'fabulous',
   'unquestioning',
   'incoherent',
   'hedonistic',
   'muddled',
   'muddy'
  },
  vibes = {
   'rocks',
   'blows',
   'blows chunks',
   'brings it',
   '#modifier# #vibes#',
   'rips',
   'heavily',
   'heaves',
   'jams',
   'groans',
   'grinds',
   'cranks',
   'rattles',
   'blasts',
   'sounds like #monsters#',
   'is the most influenced by #verbs#',
   'sounds #verbs#-inflected',
   'betrays the #verbs# of its past',
   'sounds, #state#, like #modifier# #emote#',
  },
  posi_vibes = {
    'bring the #emote#',
    'can #emote# #modifier#',
    'were born #emote#',
    'remain #emote# as ever',
  },
  state = {
    'I have to say',
    "you can't deny",
    "it's obvious that",
    "you could say",
    "it could be said",
    "it's clear",
    "fans know",
    "critics say",
    "everyone says",
    "we all know",
    'this one',
    'their last one',
    'they sure can',
    'all would agree',
    'everyone knows',
  },
  
  opener = {
   'Of all the #medium# labels',
   'A #emote# #medium# of #modifier# #emote#ness',
   '#modifier.capitalize# #emote#ness',
  },
  album_name = {
   '#modifier.capitalize#',
   '#modifier.capitalize# #monsters.capitalize#',
  },
  fact1 = {
   'Formerly known as #monsters.capitalize# #emote.capitalize#',
   'Previously called #verbs.capitalize# #monsters.capitalize#',
   'Fresh off the success of their last album #album_name#',
  },
  opinion = {
    '#state.capitalize#, the band #vibes#',
    'Whether they still #posi_vibes#, #state# #posi_vibes#',
  },
  bandname = {
   '#monsters.capitalize# #verbs.capitalize#'
  },
  first = {
    '#opener# #state# this band #posi_vibes#',
    '#fact1#, they #posi_vibes# in the pursuit of #modifier# #emote#',
    'The band #posi_vibes#'
  },
  second = {
    '#opinion#'
  },
  third = {
   'the newest album on #monsters#',
   'the latest #monsters#-focused album for them',
   'the lyrics are #emote# #verbs#',
   'full of #verbs# imagery',
  },
  amount = {
   'one',
   'two',
   'three',
   'two and a half',
   'four and a half',
   'four',
   'five',
   'no'
  },
  points = {
   'stars',
   'apples',
   'bells',
   'hearts',
   'broken records',
   'points'
  },
  fourth = {
   '#amount.capitalize# #points#.'
  },
  origin = {
   '#first#. #second#. #third.capitalize#, #third#. #fourth# --#reviewers#' }
  
}

function setup()
  windowTitle('dark bands')
fonts = {
  loadFont('assets/dark_metal.ttf'),
  loadFont('assets/metal_chakra.ttf'),
  loadFont('assets/metal_shred.ttf'),
  loadFont('assets/metal_zeus.ttf'),
  loadFont('assets/roses_metal.ttf'),
  loadFont('assets/snore_metal.ttf'),
  loadFont('assets/ultimate_black_metal.ttf')
}
  plainFont = loadFont('assets/Kelvinch-Roman.otf')
  covers = {}
  for i=1,24 do
  covers[i] = loadImage('photos/'..i..'.jpg')
  end

  createNew()

end

function draw()
  rect(width/2,3/4*height,width/4,height/4)
  filter(THRESHOLD)
  image(selectedCover,width/2,3/4*height,width/4,height/4)
end

function mousePressed()
  createNew()
end

function createNew()
  --start up Tracery
  grammar = createGrammar(ourText)

  --save output as a string
  bandname = grammar:flatten('#bandname#')
  s = grammar:flatten("#origin#")

  textFont(random(fonts))

  background(0)

  fill(255)
  --title
  textSize(68)
  textAlign(CENTER,CENTER)
  text(bandname,width/2,80)

  --body
  textAlign(LEFT,BOTTOM)
  textFont(plainFont)
  textSize(24)
  --fill(0)
  text(s,20,200,width-40)

  --album cover
  imageMode(CENTER)
  rectMode(CENTER)
  selectedCoverNum = ceil(random(#covers))
  --selectedCover = random(covers)
  selectedCover = covers[selectedCoverNum]
end

function export()
  --export markdown formatted text
  print('# 1234 Essential Metal Albums')
  print()
  for i=1,1234 do
  createNew()
  print('## '..bandname)
  print()
  print(s)
  print()
  print('!['..bandname..' album cover](photos/'..selectedCoverNum..'.jpg)')
  print()
  end
end

function keyPressed()
  if key=='s' or key =='space' then
    save()
  elseif key =='n' then
    createNew() --or press mouse
  elseif key=='e' then
    export() --for printing a book for nanogenmo
  end
end
