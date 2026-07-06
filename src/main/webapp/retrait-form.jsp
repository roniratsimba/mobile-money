<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Mobile Money Manager - Retrait</title>
    <meta charset="UTF-8">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script>
        function updateBalance() {
            const select = document.getElementById('clientSelect');
            const balanceShow = document.getElementById('balanceShow');
            const selectedOption = select.options[select.selectedIndex];
            const balance = selectedOption.getAttribute('data-balance');
            balanceShow.innerText = balance ? balance + " Ar" : "0 Ar";
        }
    </script>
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
            <a href="transactions?action=retraitForm" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
                <i class="fas fa-hand-holding-usd"></i> Faire un Retrait
            </a>
            <a href="reports?action=revenue" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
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

    <main class="flex-1 overflow-y-auto p-12 flex justify-center">
        <div class="max-w-xl w-full">
            <div class="bg-white rounded-3xl p-10 shadow-sm border border-gray-100">
                <div class="mb-8 border-b pb-4">
                    <h2 class="text-2xl font-bold text-gray-800 tracking-tight">Effectuer un Retrait</h2>
                    <p class="text-gray-400 text-sm">Action de retrait d'espèces par le client via un agent.</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="mb-6 p-4 bg-red-50 text-red-600 rounded-2xl border border-red-100 flex items-center gap-3">
                        <i class="fas fa-exclamation-triangle"></i>
                        <span>${error}</span>
                    </div>
                </c:if>

                <form action="transactions" method="post" class="space-y-6">
                    <input type="hidden" name="action" value="doRetrait">
                    
                    <div class="space-y-2">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Client</label>
                        <select name="numtel" id="clientSelect" onchange="updateBalance()" required
                                class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                            <option value="">Sélectionner le client concerné</option>
                            <c:forEach var="cl" items="${clients}">
                                <option value="${cl.numtel}" data-balance="${cl.solde}">${cl.nom} (${cl.numtel})</option>
                            </c:forEach>
                        </select>
                        <div class="text-xs text-blue-600 font-bold px-1 mt-1">Solde actuel: <span id="balanceShow">0 Ar</span></div>
                    </div>

                    <div class="space-y-2">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Montant à retirer (Ar)</label>
                        <input type="number" name="amount" placeholder="Entrez le montant" required min="1"
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition font-bold text-slate-800">
                    </div>

                    <div class="bg-blue-50 p-4 rounded-2xl flex gap-3 items-start border border-blue-100">
                        <i class="fas fa-info-circle text-blue-600 mt-1"></i>
                        <p class="text-[11px] text-blue-800 leading-relaxed font-medium">Les frais de retrait sont calculés selon la grille tarifaire en vigueur et seront déduits du solde du client en plus du montant retiré.</p>
                    </div>

                    <div class="pt-4 flex flex-col gap-3">
                        <button type="submit" class="w-full bg-slate-900 text-white px-8 py-4 rounded-xl font-bold hover:bg-slate-800 transition shadow-xl active:scale-95 flex items-center justify-center gap-2">
                            <i class="fas fa-hand-holding-usd"></i> Confirmer le retrait
                        </button>
                        <a href="dashboard" class="text-center text-sm text-gray-400 hover:text-gray-600 transition">Annuler l'opération</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
</body>
</html>

