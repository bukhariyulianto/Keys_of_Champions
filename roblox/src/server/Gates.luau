--!strict
-- Hanya di server: jawaban tidak bisa dibaca exploiter. Tambah gerbang di sini.
-- Teks clue adalah ringkasan; minta ustaz/ahli sirah memeriksa sebelum rilis publik.
export type Clue = { title: string, text: string }
export type Gate = { id: string, name: string, question: string, options: { string }, correct: number, hint: string, fact: string, clues: { Clue }, x: number }

local Gates: { Gate } = {
	{
		id = "hijrah",
		name = "Gerbang Hijrah",
		question = "Di gua mana mereka berlindung?",
		options = { "Gua Hira", "Gua Tsur", "Gua Kahfi" },
		correct = 2,
		x = 0,
		hint = "Baca lagi Bukhari 3905.",
		fact = "Gua Tsur berada di selatan Makkah, berlawanan dengan arah Madinah.",
		clues = {
			{ title = "QS 9:40 (ringkasan)", text = "Allah menolong Rasulullah SAW ketika beliau berdua di dalam gua dan menenangkan sahabatnya." },
			{ title = "Bukhari 3905 (ringkasan)", text = "Nabi SAW dan Abu Bakar bersembunyi tiga malam di gua di Gunung Tsur." },
		},
	},
	{
		id = "badr",
		name = "Gerbang Badr",
		question = "Kira-kira berapa jumlah kaum Muslim yang ikut Perang Badr?",
		options = { "Sekitar 100", "Tiga ratus sepuluh lebih", "Sekitar 1.000" },
		correct = 2,
		x = -36,
		hint = "Baca lagi Bukhari 3958.",
		fact = "Perang Badr terjadi pada tahun 2 H, di bulan Ramadan.",
		clues = {
			{ title = "QS 3:123 (ringkasan)", text = "Allah menolong kaum Muslim di Badr ketika mereka dalam keadaan lemah." },
			{ title = "Bukhari 3958 (ringkasan)", text = "Jumlah peserta Badr seperti pasukan Thalut yang menyeberangi sungai: tiga ratus sepuluh lebih." },
		},
	},
	{
		id = "isra",
		name = "Gerbang Isra Mi'raj",
		question = "Ibadah apa yang diwajibkan pada peristiwa Mi'raj?",
		options = { "Puasa Ramadan", "Salat lima waktu", "Haji" },
		correct = 2,
		x = 36,
		hint = "Baca lagi Bukhari 349.",
		fact = "Salat diwajibkan lima waktu, dengan pahala setara lima puluh.",
		clues = {
			{ title = "QS 17:1 (ringkasan)", text = "Allah memperjalankan hamba-Nya pada malam hari dari Masjidil Haram ke Masjidil Aqsa." },
			{ title = "Bukhari 349 (ringkasan)", text = "Pada malam itu diwajibkan salat: mula-mula lima puluh, lalu diringankan menjadi lima." },
		},
	},
}
return Gates
