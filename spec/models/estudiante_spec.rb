#require 'rails_helper'

#RSpec.describe Estudiante, type: :model do
  #pending "add some examples to (or delete) #{__FILE__}"

  #it "es inválido sin nombres" do
    # Usamos FactoryBot para crear un objeto Estudiante temporalmente válido,
    # excepto por el campo que estamos probando (nombres: nil).
    #estudiante = Estudiante.new(nombres: nil, apellidos: "Perez", carrera: "Informatica", carnet: "A100")
    
    # 1. Esperamos que el objeto sea inválido
    #expect(estudiante).to be_invalid
    
    # 2. Esperamos que el error específico sea 'no puede estar en blanco' en el campo :nombres
   # expect(estudiante.errors[:nombres]).to include("no puede estar en blanco")


      # PRUEBA 2: Validación de presencia para 'apellidos' (¡NUEVA PRUEBA - ROJO!)
  #it "es inválido sin apellidos" do
    #estudiante = Estudiante.new(nombres: "Pedro", apellidos: nil, carrera: "Informatica", carnet: "A100")
   # expect(estudiante).to be_invalid
    # Usamos "can't be blank"
  #  expect(estudiante.errors[:apellidos]).to include("can't be blank") 
 # end
#end



# Archivo: spec/models/estudiante_spec.rb

require 'rails_helper'

RSpec.describe Estudiante, type: :model do
  # PRUEBA 1: Validación de presencia para 'nombres' (VERDE)
  it "es inválido sin nombres" do
    estudiante = Estudiante.new(nombres: nil, apellidos: "Perez", carrera: "Informatica", carnet: "A100")
    expect(estudiante).to be_invalid
    expect(estudiante.errors[:nombres]).to include("can't be blank")
  end

  # PRUEBA 2: Validación de presencia para 'apellidos' (VERDE)
  it "es inválido sin apellidos" do
    estudiante = Estudiante.new(nombres: "Pedro", apellidos: nil, carrera: "Informatica", carnet: "A100")
    expect(estudiante).to be_invalid
    expect(estudiante.errors[:apellidos]).to include("can't be blank") 
  end
  
  # PRUEBA 3: Validación de presencia para 'carrera' (¡ROJO!)
  it "es inválido sin carrera" do
    estudiante = Estudiante.new(nombres: "Pedro", apellidos: "Perez", carrera: nil, carnet: "A100")
    expect(estudiante).to be_invalid
    expect(estudiante.errors[:carrera]).to include("can't be blank") 
  end

  # PRUEBA 4: Validación de presencia para 'carnet' (¡ROJO!)
  it "es inválido sin carnet" do
    estudiante = Estudiante.new(nombres: "Pedro", apellidos: "Perez", carrera: "Informatica", carnet: nil)
    expect(estudiante).to be_invalid
    expect(estudiante.errors[:carnet]).to include("can't be blank") 
  end
end




