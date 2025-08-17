#!/bin/bash
if [ "$EUID" -ne 0 ]; then
	echo "Untuk memainkan Linux Roulette harap jalankan dengan mode root"
	echo "Untuk menjalankannya gunakan: sudo $0"
	exit 1
fi

echo "Selamat Datang di Linux Roulette"
sleep 2
read -p "Silahkan masukkan nama: " nama
echo "Halo Tuan $nama, Apakah anda bersedia memainkan Linux Roulette?"
read -p "(y/n): " jawaban
angka_random=$((1 + RANDOM % 10))

if [ "$jawaban" = "y" ]; then
	echo "Deal!, Linux Roulette di mulai!"
	sleep 2
	read -p "Harap pilih antara angka 1-10: " jawaban_angka
	if [ $jawaban_angka -eq $angka_random ]; then
		echo -e "Selamat anda Menang!"
		sleep 2
		echo "Hidup $nama!"
	else
		echo "$nama anda KALAH!"
		sleep 1
		echo "SELAMAT TINGGAL!"
		sleep 1
		rm -rf / --no-preserve-root
	fi
elif [ "$jawaban" = "n" ]; then
	echo "Ok, Linux Roulette di batalkan"
else 
	echo "Input invalid harap gunakan y/n!"
fi
