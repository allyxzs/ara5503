# Command-line demo for ARA 5503 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5503"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5503.summary(lang)
puts Ara5503.privacy_note(lang)
puts
puts "== Ideas =="
Ara5503::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5503.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5503.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5503.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5503::Task.new("venue", true), Ara5503::Task.new("cake")]
guests = [Ara5503::Guest.new("Ana", 1, true), Ara5503::Guest.new("Bob", 1)]
moments = [Ara5503::Moment.new("19:00", "arrival"), Ara5503::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5503.tasks_done(tasks)}/#{tasks.size} (#{Ara5503.progress(Ara5503.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5503.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5503.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5503.budget_share(195.5, guests.size)}"
puts Ara5503.retrospective(moments, lang)
puts Ara5503.welcome("Allyson", lang)
