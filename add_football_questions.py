import json
from app import connect

QUESTIONS = [
("Which country won the 2018 FIFA World Cup?", ["France","Croatia","Belgium","Brazil"], 0, "World Cup"),
("Which country won the 2014 FIFA World Cup?", ["Argentina","Germany","Brazil","Netherlands"], 1, "World Cup"),
("Which country won the 2010 FIFA World Cup?", ["Spain","Germany","Italy","France"], 0, "World Cup"),
("Which country won the 2006 FIFA World Cup?", ["France","Brazil","Germany","Italy"], 3, "World Cup"),
("Which country hosted the 2010 FIFA World Cup?", ["Germany","South Africa","Brazil","Russia"], 1, "World Cup"),
("Which country hosted the 2014 FIFA World Cup?", ["Russia","South Africa","Brazil","Japan"], 2, "World Cup"),
("Which country hosted the 2018 FIFA World Cup?", ["France","Qatar","Germany","Russia"], 3, "World Cup"),
("Which country hosted the 2022 FIFA World Cup?", ["Qatar","USA","Russia","Japan"], 0, "World Cup"),
("Which country won the first men's FIFA World Cup?", ["Brazil","Uruguay","Italy","Argentina"], 1, "World Cup"),
("Which country has won the most men's FIFA World Cups?", ["Germany","Argentina","Brazil","Italy"], 2, "World Cup"),

("Which club plays at the Emirates Stadium?", ["Chelsea","Arsenal","Liverpool","Everton"], 1, "Premier League"),
("Which club plays at Stamford Bridge?", ["Chelsea","Arsenal","Tottenham","Manchester City"], 0, "Premier League"),
("Which club plays at Anfield?", ["Everton","Liverpool","Manchester United","Newcastle"], 1, "Premier League"),
("Which club plays at Old Trafford?", ["Manchester United","Manchester City","Arsenal","Chelsea"], 0, "Premier League"),
("Which club plays at Etihad Stadium?", ["Liverpool","Manchester City","Chelsea","Arsenal"], 1, "Premier League"),
("Which club is nicknamed the Gunners?", ["Liverpool","Arsenal","Chelsea","Newcastle"], 1, "Premier League"),
("Which club is nicknamed the Blues?", ["Arsenal","Manchester United","Chelsea","Tottenham"], 2, "Premier League"),
("Which club is nicknamed the Reds?", ["Liverpool","Everton","Chelsea","West Ham"], 0, "Premier League"),
("Which English club is based in Merseyside alongside Liverpool?", ["Leeds United","Everton","Aston Villa","Fulham"], 1, "Premier League"),
("What is the name of Manchester City's home stadium?", ["Anfield","Emirates Stadium","Etihad Stadium","Old Trafford"], 2, "Premier League"),

("Which competition is contested by Europe's top club teams?", ["Europa League","UEFA Champions League","FA Cup","Community Shield"], 1, "Champions League"),
("Which club won the 2023 UEFA Champions League?", ["Inter Milan","Manchester City","Real Madrid","Bayern Munich"], 1, "Champions League"),
("Which club won the 2022 UEFA Champions League?", ["Liverpool","Chelsea","Real Madrid","Manchester City"], 2, "Champions League"),
("Which club won the 2021 UEFA Champions League?", ["Chelsea","Manchester City","PSG","Real Madrid"], 0, "Champions League"),
("Which club won the 2020 UEFA Champions League?", ["Barcelona","Bayern Munich","PSG","Juventus"], 1, "Champions League"),
("Which club won the 2019 UEFA Champions League?", ["Tottenham","Liverpool","Ajax","Barcelona"], 1, "Champions League"),
("Which club is based at the Santiago Bernabéu?", ["Barcelona","Atletico Madrid","Real Madrid","Sevilla"], 2, "Champions League"),
("Which country is Bayern Munich based in?", ["Italy","Germany","Spain","France"], 1, "Clubs"),
("Which country is Juventus based in?", ["France","Germany","Italy","Spain"], 2, "Clubs"),
("Which country is Paris Saint-Germain based in?", ["France","Spain","Portugal","Germany"], 0, "Clubs"),

("Which country won AFCON 2023, played in 2024?", ["Nigeria","Egypt","Ivory Coast","Senegal"], 2, "AFCON"),
("Which country hosted AFCON 2023?", ["Morocco","Ivory Coast","Nigeria","Cameroon"], 1, "AFCON"),
("Which country won AFCON 2021, played in 2022?", ["Senegal","Egypt","Algeria","Cameroon"], 0, "AFCON"),
("Which country won AFCON 2019?", ["Nigeria","Senegal","Algeria","Tunisia"], 2, "AFCON"),
("Which country has won AFCON the most times?", ["Nigeria","Ghana","Egypt","Cameroon"], 2, "AFCON"),
("What is the nickname of Nigeria's men's national football team?", ["The Lions","Super Eagles","Black Stars","Indomitable Lions"], 1, "Nigerian Football"),
("What is the nickname of Ghana's men's national football team?", ["Super Eagles","Black Stars","Lions of Teranga","Atlas Lions"], 1, "AFCON"),
("What is Cameroon's national team nickname?", ["Indomitable Lions","Super Eagles","Black Stars","Desert Foxes"], 0, "AFCON"),
("Which Nigerian player won the 1996 Olympic football gold medal with Nigeria?", ["Jay-Jay Okocha","Nwankwo Kanu","Victor Osimhen","Rashidi Yekini"], 1, "Nigerian Football"),
("Which country did Nigeria defeat in the 1996 Olympic football final?", ["Brazil","Argentina","Germany","Italy"], 1, "Nigerian Football"),

("How many players from one team are normally on the pitch?", ["9","10","11","12"], 2, "Football Rules"),
("How many minutes are in each half of a standard match?", ["30","40","45","50"], 2, "Football Rules"),
("How many minutes are in extra time in a standard knockout match?", ["15","20","30","45"], 2, "Football Rules"),
("What card means a player is sent off?", ["Yellow","Green","Blue","Red"], 3, "Football Rules"),
("What card is normally used as a warning?", ["Red","Yellow","Blue","White"], 1, "Football Rules"),
("What is awarded when a defender commits a direct-free-kick foul inside their own penalty area?", ["Corner","Penalty kick","Throw-in","Goal kick"], 1, "Football Rules"),
("How many assistant referees are normally on the touchlines?", ["One","Two","Three","Four"], 1, "Football Rules"),
("What is the restart called when the ball crosses the touchline?", ["Corner kick","Goal kick","Throw-in","Penalty"], 2, "Football Rules"),
("What is awarded when the defending team last touches the ball before it crosses their goal line without a goal?", ["Corner kick","Throw-in","Kick-off","Penalty"], 0, "Football Rules"),
("What does VAR stand for?", ["Video Assistant Referee","Verified Action Replay","Virtual Assistant Review","Video Action Rules"], 0, "Football Rules"),

("Which country was Pelé from?", ["Argentina","Brazil","Portugal","Spain"], 1, "Players"),
("Which country was Diego Maradona from?", ["Brazil","Uruguay","Argentina","Chile"], 2, "Players"),
("Lionel Messi was born in which country?", ["Spain","Argentina","Brazil","Portugal"], 1, "Players"),
("Cristiano Ronaldo was born in which country?", ["Spain","Portugal","Brazil","France"], 1, "Players"),
("Which player is famously known as CR7?", ["Lionel Messi","Cristiano Ronaldo","Neymar","Kylian Mbappe"], 1, "Players"),
("Which country does Kylian Mbappe represent?", ["France","Belgium","Germany","Spain"], 0, "Players"),
("Which country does Mohamed Salah represent?", ["Morocco","Egypt","Senegal","Algeria"], 1, "Players"),
("Which country does Sadio Mane represent?", ["Ghana","Nigeria","Senegal","Cameroon"], 2, "Players"),
("Which country does Erling Haaland represent?", ["Sweden","Denmark","Norway","Finland"], 2, "Players"),
("Which country does Luka Modric represent?", ["Serbia","Croatia","Slovenia","Bosnia"], 1, "Players"),

("Which country is famous for the football club Barcelona?", ["Italy","Spain","France","Germany"], 1, "Clubs"),
("Which city is AC Milan based in?", ["Rome","Milan","Turin","Naples"], 1, "Clubs"),
("Which city is Liverpool FC based in?", ["London","Manchester","Liverpool","Birmingham"], 2, "Clubs"),
("Which country is Ajax based in?", ["Belgium","Netherlands","Germany","France"], 1, "Clubs"),
("Which country is Benfica based in?", ["Spain","Portugal","Italy","Greece"], 1, "Clubs"),
("Which country is Celtic FC based in?", ["England","Wales","Scotland","Ireland"], 2, "Clubs"),
("Which country is Borussia Dortmund based in?", ["Germany","Austria","Switzerland","France"], 0, "Clubs"),
("Which city is Napoli based in?", ["Rome","Milan","Naples","Turin"], 2, "Clubs"),
("Which Spanish club is nicknamed Los Blancos?", ["Barcelona","Real Madrid","Valencia","Sevilla"], 1, "Clubs"),
("Which Spanish club is known as Los Colchoneros?", ["Atletico Madrid","Real Madrid","Barcelona","Real Betis"], 0, "Clubs"),

("Which country won the 1998 FIFA World Cup?", ["Brazil","France","Italy","Germany"], 1, "World Cup"),
("Which country won the 2002 FIFA World Cup?", ["Germany","France","Brazil","Turkey"], 2, "World Cup"),
("Which country won the 1994 FIFA World Cup?", ["Italy","Brazil","Argentina","Sweden"], 1, "World Cup"),
("Which country won the 1986 FIFA World Cup?", ["West Germany","Argentina","Brazil","England"], 1, "World Cup"),
("Which country won the 1978 FIFA World Cup?", ["Netherlands","Brazil","Argentina","Italy"], 2, "World Cup"),
("Which country won the 1970 FIFA World Cup?", ["Italy","Brazil","England","Uruguay"], 1, "World Cup"),
("Which country won the 1966 FIFA World Cup?", ["Germany","Brazil","England","Portugal"], 2, "World Cup"),
("Which country won the 1958 FIFA World Cup?", ["Sweden","Brazil","France","Hungary"], 1, "World Cup"),
("Which country won the 1954 FIFA World Cup?", ["Hungary","West Germany","Austria","Brazil"], 1, "World Cup"),
("Which country won the 1950 FIFA World Cup?", ["Uruguay","Brazil","Spain","England"], 0, "World Cup"),

("Which Nigerian striker is known as the African Giant and won the 1993 African Footballer of the Year award?", ["Victor Osimhen","Rashidi Yekini","Nwankwo Kanu","Obafemi Martins"], 1, "Nigerian Football"),
("Which Nigerian footballer won the 1996 African Footballer of the Year award?", ["Jay-Jay Okocha","Finidi George","Nwankwo Kanu","Daniel Amokachi"], 2, "Nigerian Football"),
("Which Nigerian goalkeeper was part of the 1996 Olympic gold medal team?", ["Vincent Enyeama","Peter Rufai","Ike Shorunmu","Emmanuel Okala"], 1, "Nigerian Football"),
("Which Nigerian player is popularly called Jay-Jay?", ["Austin Okocha","Nwankwo Kanu","Rashidi Yekini","John Obi Mikel"], 0, "Nigerian Football"),
("Which Nigerian club is based in Kano?", ["Enyimba","Kano Pillars","Rangers","Shooting Stars"], 1, "Nigerian Football"),
("Which Nigerian club is based in Aba?", ["Enyimba","Kano Pillars","Rivers United","Remo Stars"], 0, "Nigerian Football"),
("Which Nigerian club is based in Enugu?", ["Enyimba","Rangers International","Kano Pillars","Lobi Stars"], 1, "Nigerian Football"),
("Which country did Nigeria beat in the 1994 AFCON final?", ["Cameroon","Zambia","Ghana","Ivory Coast"], 1, "Nigerian Football"),
("Which country did Nigeria beat in the 2013 AFCON final?", ["Burkina Faso","Ghana","Mali","South Africa"], 0, "Nigerian Football"),
("Which Nigerian forward won the 2023 African Player of the Year award?", ["Victor Osimhen","Kelechi Iheanacho","Alex Iwobi","Samuel Chukwueze"], 0, "Nigerian Football"),
]

def main():
    inserted = 0
    skipped = 0
    with connect() as db:
        for question, options, answer, category in QUESTIONS:
            if len(options) != 4 or answer not in range(4):
                raise ValueError("Invalid question: " + question)

            exists = db.execute(
                "SELECT id FROM football_questions WHERE question = ? LIMIT 1",
                (question,)
            ).fetchone()

            if exists:
                skipped += 1
                continue

            db.execute("""
                INSERT INTO football_questions
                (question, options_json, correct_index, category, active)
                VALUES (?, ?, ?, ?, 1)
            """, (question, json.dumps(options), answer, category))
            inserted += 1

        db.commit()

    print("New questions added:", inserted)
    print("Already existing questions skipped:", skipped)
    print("Total questions in this import:", len(QUESTIONS))

if __name__ == "__main__":
    main()
