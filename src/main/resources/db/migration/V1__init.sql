CREATE TABLE especialidade (
                               id BIGINT AUTO_INCREMENT PRIMARY KEY,
                               nome VARCHAR(255) NOT NULL
);

CREATE TABLE convenio (
                          id BIGINT AUTO_INCREMENT PRIMARY KEY,
                          nome VARCHAR(255) NOT NULL,
                          cnpj VARCHAR(50)
);

CREATE TABLE medico (
                        id BIGINT AUTO_INCREMENT PRIMARY KEY,
                        nome VARCHAR(255),
                        crm VARCHAR(255),
                        especialidade_id BIGINT,
                        CONSTRAINT fk_medico_especialidade FOREIGN KEY (especialidade_id) REFERENCES especialidade(id)
);

CREATE TABLE paciente (
                          id BIGINT AUTO_INCREMENT PRIMARY KEY,
                          nome VARCHAR(255) NOT NULL,
                          cpf VARCHAR(20),
                          telefone VARCHAR(50),
                          data_nascimento DATE,
                          email VARCHAR(255)
);
