hands = %w[グー チョキ パー]
dirs  = %w[上 下 左 右]

def ask(prompt, range_max)
  loop do
    puts prompt
    print "> "
    s = STDIN.gets&.strip
    next puts "0〜#{range_max}の数字を入力してください" unless s&.match?(/\A\d+\z/)
    n = s.to_i
    return n if (0..range_max).include?(n)
    puts "0〜#{range_max}の数字を入力してください"
  end
end

loop do
  puts "じゃんけん..."
  player = ask("0(グー)1(チョキ)2(パー)3(戦わない)", 3)
  break if player == 3
  cpu = rand(3)
  puts "ホイ！"
  puts "あなた:#{hands[player]}を出しました"
  puts "相手:#{hands[cpu]}を出しました"
  if player == cpu
    puts "あいこで..."
    puts "----------------"
    next
  end

  player_win = ((player - cpu) % 3 == 2)
  puts "----------------"
  puts "あっち向いて〜"
  if player_win
    atk = ask("0(上)1(下)2(左)3(右)", 3)
    defn = rand(4)
    puts "ホイ！"
    puts "あなた:#{dirs[atk]}"
    puts "相手:#{dirs[defn]}"
    if atk == defn
      puts "あなたの勝ち"
      break
    else
      puts "----------------"
      next
    end
  else
    atk = rand(4)
    defn = ask("0(上)1(下)2(左)3(右)", 3)
    puts "ホイ！"
    puts "相手:#{dirs[atk]}"
    puts "あなた:#{dirs[defn]}"
    if atk == defn
      puts "あなたの負け"
      break
    else
      puts "----------------"
      next
    end
  end
end
