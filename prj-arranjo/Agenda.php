<?php

require_once "Aula/Aula.php";

class Agenda {

    private int $idAgenda;
    private array $aulas; // lista aulas

    public function __construct(int $idAgenda){
        $this->idAgenda = $idAgenda;
        $this->aulas = [];
    }

    public function getIdAgenda(): int {
        return $this->idAgenda;
    }

    /**
     * @return Aula[]
     */
    public function getAulas(): array {
        return $this->aulas;
    }

    public function adicionarAula(Aula $aula): void {

        foreach ($this->aulas as $a) {
            if (
                $a->getData() === $aula->getData() &&
                $a->getHoraInicio() === $aula->getHoraInicio()
            ) {
                throw new Exception("Conflito de horário");
            }
        }

        $this->aulas[] = $aula;
    }

    public function removerAula(Aula $aula): void {
        foreach ($this->aulas as $key => $a) {
            if ($a === $aula) {
                unset($this->aulas[$key]);
            }
        }

        $this->aulas = array_values($this->aulas);
    }

    /**
     * @return Aula[]
     */
    public function buscarAulasPorData(string $data): array {
        $resultado = [];

        foreach ($this->aulas as $aula) {
            if ($aula->getData() === $data) {
                $resultado[] = $aula;
            }
        }

        return $resultado;
    }
}