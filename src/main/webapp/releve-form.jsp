<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Mobile Money Manager - Relevé PDF</title>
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
            <a href="reports?action=revenue" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-chart-line"></i> Recette Opérateur
            </a>
            <a href="reports?action=releveForm" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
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

    <main class="flex-1 overflow-y-auto p-12 flex justify-center">
        <div class="max-w-xl w-full">
            <div class="bg-white rounded-3xl p-10 shadow-sm border border-gray-100">
                <div class="mb-8 border-b pb-4">
                    <h2 class="text-2xl font-bold text-gray-800 tracking-tight">Générer un Relevé PDF</h2>
                    <p class="text-gray-400 text-sm">Téléchargez le relevé mensuel détaillé des opérations d'un client.</p>
                </div>

                <form action="reports" method="post" class="space-y-6">
                    <input type="hidden" name="action" value="generatePDF">
                    
                    <div class="space-y-2">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Client Bénéficiaire</label>
                        <select name="numtel" required
                                class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                            <option value="">Sélectionner le client</option>
                            <c:forEach var="cl" items="${clients}">
                                <option value="${cl.numtel}">${cl.nom} (${cl.numtel})</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="grid grid-cols-2 gap-6">
                        <div class="space-y-2">
                            <label class="text-xs font-black text-gray-400 uppercase ml-1">Période (Mois)</label>
                            <select name="month" required class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                                <option value="1">Janvier</option>
                                <option value="2">Février</option>
                                <option value="3">Mars</option>
                                <option value="4">Avril</option>
                                <option value="5">Mai</option>
                                <option value="6">Juin</option>
                                <option value="7">Juillet</option>
                                <option value="8">Août</option>
                                <option value="9">Septembre</option>
                                <option value="10">Octobre</option>
                                <option value="11">Novembre</option>
                                <option value="12">Décembre</option>
                            </select>
                        </div>
                        <div class="space-y-2">
                            <label class="text-xs font-black text-gray-400 uppercase ml-1">Année</label>
                            <input type="number" name="year" value="2026" required
                                   class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                        </div>
                    </div>

                    <div class="pt-4 space-y-3">
                        <button type="submit" class="w-full bg-slate-900 text-white px-8 py-4 rounded-xl font-bold hover:bg-slate-800 transition shadow-xl active:scale-95 flex items-center justify-center gap-2">
                            <i class="fas fa-file-pdf"></i> Générer et Télécharger
                        </button>
                        <a href="dashboard" class="block text-center text-sm text-gray-400 hover:text-gray-600 transition">Annuler</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
</body>
</html>

