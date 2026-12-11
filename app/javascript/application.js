// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import "chartkick"
import "Chart.bundle"

// Tema Noche para las gráficas
Chart.defaults.color = "#94A3B8"
Chart.defaults.borderColor = "#232B45"
Chart.defaults.elements.arc.borderColor = "#141A2E"