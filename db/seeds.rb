# Cuenta de demostración para el portafolio.
# Se puede correr varias veces: siempre deja la demo con datos frescos.
demo = User.find_or_initialize_by(email: "demo@moneyger.app")
if demo.persisted?
  demo.movements.destroy_all
  demo.budgets.destroy_all
else
  demo.update!(name: "Demo", password: "demo12345")
end

category = ->(key) { demo.categories.find_by!(key: key) }
# Nunca crea movimientos en el futuro
day = ->(month, number) { [ month + (number - 1), Date.current ].min }

6.times do |i|
  month = Date.current.beginning_of_month << i
  demo.movements.create!(category: category.call("salary"), amount: 25_000, occurred_on: day.call(month, 15), note: "Quincena")
  demo.movements.create!(category: category.call("salary"), amount: 25_000, occurred_on: day.call(month, 28), note: "Quincena")
  demo.movements.create!(category: category.call("housing"), amount: 12_000, occurred_on: day.call(month, 2), note: "Renta")
  demo.movements.create!(category: category.call("food"), amount: rand(5_000..8_000), occurred_on: day.call(month, 7))
  demo.movements.create!(category: category.call("transport"), amount: rand(1_500..3_000), occurred_on: day.call(month, 10))
  demo.movements.create!(category: category.call("utilities"), amount: rand(1_200..2_000), occurred_on: day.call(month, 12))
  demo.movements.create!(category: category.call("entertainment"), amount: rand(800..3_500), occurred_on: day.call(month, 20))
end

demo.budgets.create!(month: Date.current, amount: 35_000)
demo.budgets.create!(month: Date.current, amount: 6_500, category: category.call("food"))
demo.budgets.create!(month: Date.current, amount: 2_000, category: category.call("entertainment"))

puts "Demo lista: demo@moneyger.app / demo12345"