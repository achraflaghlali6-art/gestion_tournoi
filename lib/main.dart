import 'package:flutter/material.dart';

void main() {
  print(genererRencontres(['A', 'B', 'C', 'D']).length);
  runApp(const MyApp());
}

class Acceuil extends StatelessWidget{
  const Acceuil({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body : Container(
        width : double.infinity ,
        height : double.infinity,
        decoration : BoxDecoration(
          image : DecorationImage(
            image : AssetImage('assets/images/terrain.jpg'),
            fit : BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),

       child : Center(
         child : Column(
           mainAxisAlignment: MainAxisAlignment.center,
             children : [
              Icon(Icons.sports_soccer,size : 100 , color:Colors.white),
              Text('Gestion du tournoi' , style : TextStyle(color : Colors.white),),
              SizedBox(height : 30),
              ElevatedButton(

               style: ElevatedButton.styleFrom(
               backgroundColor : Colors.green,
               foregroundColor : Colors.white,
               padding : const EdgeInsets.symmetric(horizontal: 40 , vertical : 14),
               ),
               onPressed :(){
                Navigator.push(
                  context ,
                  MaterialPageRoute(builder:(context)=> TeamsScreen()),
                );
               },
               child : Text('Commencer'),
             ),
             
          ],
        ),
      ),
      )
      
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      title: 'Gestion Tournoi',
      home: const Acceuil(),
      debugShowCheckedModeBanner: false,
      theme : ThemeData(
        scaffoldBackgroundColor : Colors.grey.shade200,
        appBarTheme : AppBarTheme(
          backgroundColor : Colors.green,
          foregroundColor : Colors.white,
        ),
      ),
    );
  }
}

class TeamsScreen extends StatefulWidget {
  const TeamsScreen({super.key});

  @override
  State<TeamsScreen> createState() => _TeamsScreenState();
}

class _TeamsScreenState extends State<TeamsScreen> {
  final List<String> teams = [];
  late List<Rencontres> rencontres = genererRencontres(teams);
  void showAddDialog(){
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          title: const Text('Nouvelle equipe'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Nom du club'),

          ),
          actions: [
            TextButton(
              onPressed: (){
              Navigator.pop(context);
            },
            child: const Text('Annuler'),

            ),
            ElevatedButton(

              onPressed: (){
                final name = controller.text.trim();
                if (name.isNotEmpty && !teams.contains(name)){
                  setState((){
                    teams.add(name);
                    rencontres = genererRencontres(teams);
                  });
                }
                Navigator.pop(context);
              },
              child : const Text('Ajouter'),
            ),
          ],
        );
      },


    );

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipes'),
        actions :[
          IconButton(
            icon :const Icon(Icons.leaderboard),
            onPressed : (){
              Navigator.push(
                context , 
                MaterialPageRoute(builder: (context) => StandingScreen(teams : teams , rencontres : rencontres)),
              );
            }

          ) ,
          IconButton(
            icon : const Icon(Icons.calendar_month),
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CalendarScreen(rencontres : rencontres))
              );
            }
          ),

        ],
      ),
      body: ListView.builder(
        itemCount: teams.length,
        itemBuilder: (context, index) {
          return Card(
            margin : const EdgeInsets.symmetric(horizontal:12, vertical:6),
            child : ListTile(
                  leading: CircleAvatar(
                    backgroundColor : Colors.green,
                    foregroundColor : Colors.white,
                    child : Text('${index + 1}'),
                  ),
                  title: Text(teams[index]),
                  trailing : IconButton(
              icon:Icon(Icons.delete),
              onPressed : (){
                setState((){
                  teams.removeAt(index);
                  rencontres = genererRencontres(teams);
                } 
                );                    
              },
              ),
            ),
             
          );
        },
      ),
      floatingActionButton:teams.length < 8 ? FloatingActionButton(
        onPressed: showAddDialog,
        
        child: const Icon(Icons.add),
      )
      : null,
    );
  }
}

class StandingScreen extends StatelessWidget {
  final List<String> teams;
  final List<Rencontres> rencontres;

  const StandingScreen({
    super.key,
    required this.teams,
    required this.rencontres,
  });

  @override
  Widget build(BuildContext context) {
    final classement = calculerClassement(teams, rencontres);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Classement'),
      ),
      body: ListView.builder(
        itemCount: classement.length,
        itemBuilder: (context, index) {
          final ligne = classement[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                child: Text('${index + 1}'),
              ),
              title: Text(ligne.equipe),
              subtitle: Text(
                'J ${ligne.joues}   V ${ligne.victoires}   N ${ligne.nuls}   '
                'D ${ligne.defaites}   Diff ${ligne.difference}',
              ),
              trailing: Text(
                '${ligne.points} pts',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}

class Rencontres{
  final String equipeDomicile;
  final String equipeExterieur; 
  int? scoreDomicile;
  int? scoreExterieur;

  Rencontres(
    {
      required this.equipeDomicile,
      required this.equipeExterieur,
      this.scoreDomicile,
      this.scoreExterieur,
    }
  );
} 
List<Rencontres> genererRencontres(List<String> equipes ){
    List<Rencontres> rencontres = [];

    for(int i=0;i<equipes.length;i++){
      for(int j=i+1;j<equipes.length;j++){
        rencontres.add(
          Rencontres(
            equipeDomicile : equipes[i],
            equipeExterieur : equipes[j],
          )
        );
      }
    }

    return rencontres;
  }

 class CalendarScreen extends StatefulWidget {
  final List<Rencontres> rencontres;

  const CalendarScreen({super.key, required this.rencontres});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  void showScoreDialog(Rencontres rencontre) {
    final domicileController = TextEditingController(
      text: rencontre.scoreDomicile?.toString() ?? '',
    );
    final exterieurController = TextEditingController(
      text: rencontre.scoreExterieur?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Saisir le score'),
          content: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: domicileController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: rencontre.equipeDomicile,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: exterieurController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: rencontre.equipeExterieur,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                final d = int.tryParse(domicileController.text);
                final e = int.tryParse(exterieurController.text);
                if (d != null && e != null && d >= 0 && e >= 0) {
                  setState(() {
                    rencontre.scoreDomicile = d;
                    rencontre.scoreExterieur = e;
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Valider'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final rencontres = widget.rencontres;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendrier'),
      ),
      body: ListView.builder(
        itemCount: rencontres.length,
        itemBuilder: (context, index) {
          final rencontre = rencontres[index];
          final joue =
              rencontre.scoreDomicile != null && rencontre.scoreExterieur != null;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              onTap: () {
                showScoreDialog(rencontre);
              },
              leading: CircleAvatar(
                backgroundColor: joue ? Colors.green : Colors.grey,
                foregroundColor: Colors.white,
                child: Text('${index + 1}'),
              ),
              title: Text(
                '${rencontre.equipeDomicile} vs ${rencontre.equipeExterieur}',
              ),
              trailing: Text(
                joue
                    ? '${rencontre.scoreDomicile} : ${rencontre.scoreExterieur}'
                    : '- : -',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}

class LigneClassement{
  final String equipe;
  int joues = 0;
  int victoires = 0;
  int nuls = 0;
  int defaites = 0;
  int butsPour = 0;
  int butsContre = 0;

  LigneClassement(this.equipe);

  int get points => victoires * 3 + nuls;
  int get difference => butsPour - butsContre;
}

List<LigneClassement> calculerClassement(
  List<String> equipes,
  List<Rencontres> rencontres,
) {
  final lignes = {for (final nom in equipes) nom: LigneClassement(nom)};

  for (final r in rencontres) {
    final scoreD = r.scoreDomicile;
    final scoreE = r.scoreExterieur;
    if (scoreD == null || scoreE == null) continue;

    final dom = lignes[r.equipeDomicile]!;
    final ext = lignes[r.equipeExterieur]!;

    dom.joues++;
    ext.joues++;
    dom.butsPour += scoreD;
    dom.butsContre += scoreE;
    ext.butsPour += scoreE;
    ext.butsContre += scoreD;

    if (scoreD > scoreE) {
      dom.victoires++;
      ext.defaites++;
    } else if (scoreD < scoreE) {
      ext.victoires++;
      dom.defaites++;
    } else {
      dom.nuls++;
      ext.nuls++;
    }
  }

  final resultat = lignes.values.toList();
  resultat.sort((a, b) {
    if (b.points != a.points) return b.points.compareTo(a.points);
    if (b.difference != a.difference) {
      return b.difference.compareTo(a.difference);
    }
    return b.butsPour.compareTo(a.butsPour);
  });
  return resultat;
}