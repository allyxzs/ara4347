# Command-line demo for ARA 4347 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4347"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4347.summary(lang)
puts Ara4347.privacy_note(lang)
puts
puts "== Ideas =="
Ara4347::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4347.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4347.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4347.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4347::Task.new("venue", true), Ara4347::Task.new("cake")]
guests = [Ara4347::Guest.new("Ana", 1, true), Ara4347::Guest.new("Bob", 1)]
moments = [Ara4347::Moment.new("19:00", "arrival"), Ara4347::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4347.tasks_done(tasks)}/#{tasks.size} (#{Ara4347.progress(Ara4347.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4347.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4347.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4347.budget_share(195.5, guests.size)}"
puts Ara4347.retrospective(moments, lang)
puts Ara4347.welcome("Allyson", lang)
