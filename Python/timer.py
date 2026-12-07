import time
minute = int(input("Combien de minute veux tu travailler ?"))
pause = int(input("combien de minute de pause veux tu ? "))
total_pause = pause * 60
total_second = minute * 60

while total_second > 0:
    mins = total_second // 60
    secs = total_second % 60
    print (f"\rIl reste {mins:02d}:{secs:02d}", end= "")
    time.sleep(1)
    total_second -= 1

lance_pause = input("\nveux tu lancer le chrono de pause ? y/n : ")
if lance_pause == "y":
    while total_pause > 0:
        mins = total_pause // 60
        secs = total_pause % 60
        print (f"\rIl reste {mins:02d}:{secs:02d}", end="")
        time.sleep(1)
        total_pause -= 1
print ("\nfini")
