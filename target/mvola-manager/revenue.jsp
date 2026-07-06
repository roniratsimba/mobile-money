<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<html>
<head>
    <title>Mobile Money Manager - Recette</title>
    <meta charset="UTF-8">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-gray-50 flex h-screen overflow-hidden">
    <!-- Sidebar -->
    <div class="w-64 bg-slate-900 text-white flex flex-col">
        <div class="p-6 text-2xl font-bold flex items-center gap-2">
            <div class="w-8 h-8 bg-yellow-500 rounded-lg flex items-center justify-center text-slate-900">M</div>
            Mobile Money Manager
        </div>
        <nav class="flex-1 px-4 py-4 space-y-2">
            <a href="dashboard" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-home"></i> Dashboard
            </a>
            <a href="clients" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-users"></i> Clients
            </a>
            <a href="transactions?action=envoiForm" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-paper-plane"></i> Faire un Envoi
            </a>
            <a href="transactions?action=retraitForm" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-hand-holding-usd"></i> Faire un Retrait
            </a>
            <a href="reports?action=revenue" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
                <i class="fas fa-chart-line"></i> Recette Opérateur
            </a>
            <a href="reports?action=releveForm" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-file-pdf"></i> Relevé PDF
            </a>
            <a href="reports?action=searchOperation" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-search"></i> Opérations par Date
            </a>
            <a href="fees" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-cog"></i> Paramètres Frais
            </a>
        </nav>
    </div>

    <main class="flex-1 overflow-y-auto p-12">
        <div class="max-w-3xl mx-auto">
            <h2 class="text-3xl font-bold text-gray-800 mb-8 font-serif">Analyse des Recettes</h2>
            
            <div class="bg-white rounded-3xl p-10 shadow-sm border border-gray-100 flex flex-col items-center">
                <div class="w-24 h-24 bg-green-50 rounded-full flex items-center justify-center mb-6 shadow-inner">
                    <i class="fas fa-sack-dollar text-4xl text-green-600"></i>
                </div>
                <h3 class="text-gray-500 font-bold mb-2 uppercase tracking-widest text-xs">Profit Net de l'Établissement</h3>
                <div class="text-6xl font-black text-slate-900 mb-4 tracking-tighter">
                    <fmt:formatNumber value="${totalRevenue}" type="number" /> <span class="text-2xl text-slate-400 font-normal">Ar</span>
                </div>
                <p class="text-gray-400 text-sm text-center max-w-sm">Calcul cumulé des frais d'envoi et de retrait collectés depuis la mise en service du système.</p>
                
                <div class="mt-12 grid grid-cols-2 gap-4 w-full">
                    <div class="bg-gray-50 p-6 rounded-2xl border border-gray-100 text-center">
                        <div class="text-xs text-gray-400 uppercase font-bold mb-1">Mise à jour</div>
                        <div class="text-gray-800 font-bold">Temps Réel</div>
                    </div>
                    <div class="bg-gray-50 p-6 rounded-2xl border border-gray-100 text-center">
                        <div class="text-xs text-gray-400 uppercase font-bold mb-1">Certification</div>
                        <div class="text-gray-800 font-bold">PostgreSQL</div>
                    </div>
                </div>
                
                <a href="dashboard" class="mt-12 text-slate-500 hover:text-slate-900 transition flex items-center gap-2 text-sm font-semibold">
                    <i class="fas fa-arrow-left"></i> Retour au Tableau de Bord
                </a>
            </div>
        </div>
    </main>
</body>
</html>

