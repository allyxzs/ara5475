# Command-line demo for ARA 5475 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5475"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5475.summary(lang)
puts Ara5475.privacy_note(lang)
puts
puts "== Ideas =="
Ara5475::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5475.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5475.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5475.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5475::Task.new("venue", true), Ara5475::Task.new("cake")]
guests = [Ara5475::Guest.new("Ana", 1, true), Ara5475::Guest.new("Bob", 1)]
moments = [Ara5475::Moment.new("19:00", "arrival"), Ara5475::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5475.tasks_done(tasks)}/#{tasks.size} (#{Ara5475.progress(Ara5475.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5475.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5475.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5475.budget_share(195.5, guests.size)}"
puts Ara5475.retrospective(moments, lang)
puts Ara5475.welcome("Allyson", lang)
