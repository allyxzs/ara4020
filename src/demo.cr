# Command-line demo for ARA 4020 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4020"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4020.summary(lang)
puts Ara4020.privacy_note(lang)
puts
puts "== Ideas =="
Ara4020::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4020.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4020.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4020.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4020::Task.new("venue", true), Ara4020::Task.new("cake")]
guests = [Ara4020::Guest.new("Ana", 1, true), Ara4020::Guest.new("Bob", 1)]
moments = [Ara4020::Moment.new("19:00", "arrival"), Ara4020::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4020.tasks_done(tasks)}/#{tasks.size} (#{Ara4020.progress(Ara4020.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4020.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4020.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4020.budget_share(195.5, guests.size)}"
puts Ara4020.retrospective(moments, lang)
puts Ara4020.welcome("Allyson", lang)
