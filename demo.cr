# Command-line demo for ARA 4118 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4118"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4118.summary(lang)
puts Ara4118.privacy_note(lang)
puts
puts "== Ideas =="
Ara4118::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4118.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4118.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4118.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4118::Task.new("venue", true), Ara4118::Task.new("cake")]
guests = [Ara4118::Guest.new("Ana", 1, true), Ara4118::Guest.new("Bob", 1)]
moments = [Ara4118::Moment.new("19:00", "arrival"), Ara4118::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4118.tasks_done(tasks)}/#{tasks.size} (#{Ara4118.progress(Ara4118.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4118.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4118.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4118.budget_share(195.5, guests.size)}"
puts Ara4118.retrospective(moments, lang)
puts Ara4118.welcome("Allyson", lang)
