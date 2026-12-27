# Command-line demo for ARA 5385 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5385"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5385.summary(lang)
puts Ara5385.privacy_note(lang)
puts
puts "== Ideas =="
Ara5385::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5385.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5385.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5385.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5385::Task.new("venue", true), Ara5385::Task.new("cake")]
guests = [Ara5385::Guest.new("Ana", 1, true), Ara5385::Guest.new("Bob", 1)]
moments = [Ara5385::Moment.new("19:00", "arrival"), Ara5385::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5385.tasks_done(tasks)}/#{tasks.size} (#{Ara5385.progress(Ara5385.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5385.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5385.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5385.budget_share(195.5, guests.size)}"
puts Ara5385.retrospective(moments, lang)
puts Ara5385.welcome("Allyson", lang)
