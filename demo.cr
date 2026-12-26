# Command-line demo for ARA 4441 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4441"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4441.summary(lang)
puts Ara4441.privacy_note(lang)
puts
puts "== Ideas =="
Ara4441::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4441.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4441.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4441.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4441::Task.new("venue", true), Ara4441::Task.new("cake")]
guests = [Ara4441::Guest.new("Ana", 1, true), Ara4441::Guest.new("Bob", 1)]
moments = [Ara4441::Moment.new("19:00", "arrival"), Ara4441::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4441.tasks_done(tasks)}/#{tasks.size} (#{Ara4441.progress(Ara4441.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4441.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4441.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4441.budget_share(195.5, guests.size)}"
puts Ara4441.retrospective(moments, lang)
puts Ara4441.welcome("Allyson", lang)
