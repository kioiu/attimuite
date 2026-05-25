def janken
	janken_hands= ["グー", "チョキ", "パー"]

	puts "-------------"
	puts "じゃんけん..."
	puts "0(グー) 1(チョキ) 2(パー) 3(戦わない)"

	user_input = gets.chomp
	unless user_input =~ /^[0-3]$/
		puts "0~3のいずれかを入力してください。"
		return janken
	end

	user_hand = user_input.to_i

	if user_hand == 3
		puts "ゲームを終了します。"
		exit
	end

	com_hand = rand 3
	 puts "ホイ！"
	 puts "あなた：#{janken_hands[user_hand]}"
	 puts "相手：#{janken_hands[com_hand]}"

	if user_hand == com_hand
		puts "あいこで..."
		return "draw"
	elsif (user_hand == 0 && com_hand == 1) || (user_hand == 1 && com_hand == 2) || (user_hand == 2 && com_hand == 0)
		puts "あなたの勝ちです！"
		return "user_win"
	else
		puts "あなたの負けです！"
		return "com_win"
	end
end

def attimuite_hoi(janken_result)
	directions = ["上", "下", "左", "右"]
	
	puts "-------------"
	puts "あっち向いて..."
	puts "0(上) 1(下) 2(左) 3(右)"
	user_input = gets.chomp
	unless user_input =~ /^[0-3]$/
		puts "0~3のいずれかを入力してください。"
		return attimuite_hoi(janken_result)
	end

	user_direction = user_input.to_i
	com_direction = rand (4)
	puts "ホイ！"
	puts "あなた：#{directions[user_direction]}"
	
	if janken_result == "user_win"
		puts "あなた (指): #{directions[user_direction]}"
		puts "相手 (顔): #{directions[com_direction]}"
	else
		puts "あなた (顔): #{directions[user_direction]}"
		puts "相手 (指): #{directions[com_direction]}"
	end	

	if user_direction == com_direction
		if janken_result == "user_win"
			puts "あなたの勝ちです！"
		else
			puts "あなたの負けです！"
		end
		return true
	else
		puts "もう一度じゃんけんからやり直します。"
		return false
	end
end

puts "あっち向いてホイを始めます。"
loop do
	result = janken

	next if result == "draw"

	game_end = attimuite_hoi(result)

	break if game_end
end