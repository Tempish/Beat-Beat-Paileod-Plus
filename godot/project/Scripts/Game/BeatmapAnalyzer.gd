class_name BeatmapAnalyzer

static func calculate_stars(beatmap: Array) -> int:
	if beatmap.size() < 10:
		return 1

	var total_notes: = beatmap.size()
	var drag_notes: = 0
	var fast_notes: = 0

	var first_time: float = beatmap[0].time
	var last_time: float = beatmap[total_notes - 1].time
	var duration: float = max(last_time - first_time, 1.0)

	var avg_nps: float = float(total_notes) / duration

	var peak_1s: = 0
	var left: = 0

	for right in range(total_notes):
		var current = beatmap[right]

		if current.type == 1:
			drag_notes += 1

		if right > 0:
			var diff = current.time - beatmap[right - 1].time
			if diff >= 0.0 and diff <= 0.15:
				fast_notes += 1

		while current.time - beatmap[left].time > 1.0:
			left += 1

		var notes_in_window = right - left + 1
		if notes_in_window > peak_1s:
			peak_1s = notes_in_window

	var drag_ratio: float = float(drag_notes) / float(total_notes)
	var fast_ratio: float = float(fast_notes) / float(max(total_notes - 1, 1))

	var score: = 0.0


	score += avg_nps * 0.7


	if peak_1s > 5:
		score += float(peak_1s - 5) * 0.85


	if drag_notes > 0:
		score += 0.8
		score += drag_ratio * 8.0


	score += fast_ratio * 1.0

	var final_stars: = int(round(score))

	print(
		"[Analyzer] notas=", total_notes, 
		" | avg_nps=", format_float(avg_nps), 
		" | peak_1s=", peak_1s, 
		" | drags=", drag_notes, 
		" | SCORE=", format_float(score), 
		" | ESTRELAS=", clamp(final_stars, 1, 8)
	)

	return clamp(final_stars, 1, 8)

static func format_float(num: float) -> float:
	return snapped(num, 0.01)
