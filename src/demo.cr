# Command-line demo for ARA 5624 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5624"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5624.summary(lang)
puts Ara5624.privacy_note(lang)
puts
puts "== Ideas =="
Ara5624::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5624.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5624.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5624.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5624::Task.new("venue", true), Ara5624::Task.new("cake")]
guests = [Ara5624::Guest.new("Ana", 1, true), Ara5624::Guest.new("Bob", 1)]
moments = [Ara5624::Moment.new("19:00", "arrival"), Ara5624::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5624.tasks_done(tasks)}/#{tasks.size} (#{Ara5624.progress(Ara5624.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5624.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5624.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5624.budget_share(195.5, guests.size)}"
puts Ara5624.retrospective(moments, lang)
puts Ara5624.welcome("Allyson", lang)
