<?php
session_start();
require_once "conexao.php";

if (!isset($_SESSION['tipo']) || $_SESSION['tipo'] !== 'PROFESSOR') {
    header("Location: login.php");
    exit;
}

$usuario_id = $_SESSION['id_usuario'];

$sqlProf = "SELECT id FROM professores WHERE usuario_id = :usuario_id";
$stmtProf = $conn->prepare($sqlProf);
$stmtProf->bindValue(":usuario_id", $usuario_id);
$stmtProf->execute();
$professor = $stmtProf->fetch(PDO::FETCH_ASSOC);

if (!$professor) {
    echo "Professor não encontrado.";
    exit;
}

$professor_id = $professor['id'];

$sql = "SELECT * FROM alunos WHERE professor_id = :professor_id";
$stmt = $conn->prepare($sql);
$stmt->bindValue(":professor_id", $professor_id);
$stmt->execute();
$alunos = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Meus Alunos</title>

    <link rel="stylesheet" href="style-listar-alunos.css">
</head>
<body>

<div class="container">

    <h2>Meus Alunos</h2>

    <table>
        <thead>
            <tr>
                <th>Nome</th>
                <th>Email</th>
                <th>Telefone</th>
                <th>Nível</th>
                <th>Status Pagamento</th>
                <th>Ações</th>
            </tr>
        </thead>

        <tbody>
            <?php foreach ($alunos as $aluno): ?>
                <tr>
                    <td><?= $aluno['nome']; ?></td>
                    <td><?= $aluno['email']; ?></td>
                    <td><?= $aluno['telefone']; ?></td>
                    <td><?= $aluno['nivel']; ?></td>
                    <td><?= $aluno['status_pagamento']; ?></td>
                    <td>
                        <a href="editar_aluno.php?id=<?= $aluno['id']; ?>" class="editar">Editar</a>
                        <a href="excluir_aluno.php?id=<?= $aluno['id']; ?>" class="excluir"
                           onclick="return confirm('Tem certeza que deseja excluir este aluno?')">Excluir</a>
                    </td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>

    <a href="painel_professor.php" class="voltar">Voltar</a>

</div>

</body>
</html>