# Command-line demo for ARA 5841 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5841"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5841.summary(lang)
puts Ara5841::FUNC[lang]
puts Ara5841.privacy_note(lang)
puts
puts "== Ideas =="
Ara5841::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5841.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5841.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5841.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5841.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5841.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5841.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5841.bortle_label(4, lang)}"
tasks = [Ara5841::Task.new("targets", true), Ara5841::Task.new("gear")]
records = [Ara5841::Record.new("Orion", 1, true), Ara5841::Record.new("Crux", 1)]
moments = [Ara5841::Moment.new("21:00", "start"), Ara5841::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5841.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5841.checked_count(records)}/#{records.size}"
puts Ara5841.retrospective(moments, lang)
