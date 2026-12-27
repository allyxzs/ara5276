# Command-line demo for ARA 5276 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5276"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5276.summary(lang)
puts Ara5276.privacy_note(lang)
puts
puts "== Ideas =="
Ara5276::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5276.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5276.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5276.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5276::Task.new("venue", true), Ara5276::Task.new("cake")]
guests = [Ara5276::Guest.new("Ana", 1, true), Ara5276::Guest.new("Bob", 1)]
moments = [Ara5276::Moment.new("19:00", "arrival"), Ara5276::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5276.tasks_done(tasks)}/#{tasks.size} (#{Ara5276.progress(Ara5276.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5276.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5276.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5276.budget_share(195.5, guests.size)}"
puts Ara5276.retrospective(moments, lang)
puts Ara5276.welcome("Allyson", lang)
