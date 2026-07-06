<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Mobile Money Manager - Envoi d'argent</title>
    <meta charset="UTF-8">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script>
        function updateUI() {
            const senderSelect = document.getElementById('senderSelect');
            const receiverSelect = document.getElementById('receiverSelect');
            const balanceShow = document.getElementById('balanceShow');
            
            const selectedSender = senderSelect.value;
            const selectedOption = senderSelect.options[senderSelect.selectedIndex];
            const balance = selectedOption.getAttribute('data-balance');
            
            // Mise à jour de l'affichage du solde
            balanceShow.innerText = balance ? balance + " Ar" : "0 Ar";
            
            // Masquer l'envoyeur dans la liste des récepteurs
            for (let i = 0; i < receiverSelect.options.length; i++) {
                const opt = receiverSelect.options[i];
                if (opt.value === selectedSender && selectedSender !== "") {
                    opt.style.display = "none";
                    if (receiverSelect.value === selectedSender) {
                        receiverSelect.value = "";
                    }
                } else {
                    opt.style.display = "block";
                }
            }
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
            <a href="transactions?action=envoiForm" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
                <i class="fas fa-paper-plane"></i> Faire un Envoi
            </a>
            <a href="transactions?action=retraitForm" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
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
                <div class="mb-8">
                    <h2 class="text-2xl font-bold text-gray-800">Transférer de l'argent</h2>
                    <p class="text-gray-500 text-sm">Effectuez un envoi sécurisé entre clients.</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="mb-6 p-4 bg-red-50 text-red-600 rounded-xl border border-red-100">
                        <i class="fas fa-exclamation-circle mr-2"></i> ${error}
                    </div>
                </c:if>

                <form action="transactions" method="post" class="space-y-6">
                    <input type="hidden" name="action" value="doEnvoi">
                    
                    <div class="space-y-2">
                        <label class="text-sm font-bold text-gray-700 ml-1">Envoyeur</label>
                        <select name="sender" id="senderSelect" onchange="updateUI()" required
                                class="w-full px-4 py-3 bg-gray-50 border border-gray-100 rounded-xl focus:ring-2 focus:ring-yellow-500 focus:outline-none transition">
                            <option value="">Sélectionner l'envoyeur</option>
                            <c:forEach var="cl" items="${clients}">
                                <option value="${cl.numtel}" data-balance="${cl.solde}">${cl.nom} (${cl.numtel})</option>
                            </c:forEach>
                        </select>
                        <div class="text-xs text-blue-600 font-bold px-1">Solde disponible: <span id="balanceShow">0 Ar</span></div>
                    </div>

                    <div class="space-y-2">
                        <label class="text-sm font-bold text-gray-700 ml-1">Récepteur</label>
                        <select name="receiver" id="receiverSelect" required
                                class="w-full px-4 py-3 bg-gray-50 border border-gray-100 rounded-xl focus:ring-2 focus:ring-yellow-500 focus:outline-none transition">
                            <option value="">Sélectionner le récepteur</option>
                            <c:forEach var="cl" items="${clients}">
                                <option value="${cl.numtel}">${cl.nom} (${cl.numtel})</option>
                            </c:forEach>
                        </select>
                        <p class="text-[10px] text-gray-400 italic">Note: Le transfert vers soi-même est impossible.</p>
                    </div>

                    <div class="space-y-2">
                        <label class="text-sm font-bold text-gray-700 ml-1">Montant (Ar)</label>
                        <input type="number" name="amount" placeholder="Entrez le montant" required min="1"
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-100 rounded-xl focus:ring-2 focus:ring-yellow-500 focus:outline-none font-bold text-slate-800 transition">
                    </div>

                    <div class="space-y-2">
                        <label class="text-sm font-bold text-gray-700 ml-1">Raison / Motif</label>
                        <input type="text" name="reason" placeholder="Ex: Cadeau, Loyer..." required
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-100 rounded-xl focus:ring-2 focus:ring-yellow-500 focus:outline-none transition">
                    </div>

                    <div class="flex items-center gap-3 bg-blue-50 p-4 rounded-2xl">
                        <input type="checkbox" name="payerFees" id="payerFees" class="w-5 h-5 accent-slate-900 cursor-pointer">
                        <label for="payerFees" class="text-sm text-blue-800 font-medium cursor-pointer select-none">L'envoyeur paie les frais de retrait (Inclus dans le débit total)</label>
                    </div>

                    <button type="submit" class="w-full bg-slate-900 text-white px-8 py-4 rounded-2xl font-bold hover:bg-slate-800 transition shadow-xl flex items-center justify-center gap-2">
                        <i class="fas fa-paper-plane"></i> Confirmer le transfert
                    </button>
                    <a href="dashboard" class="block text-center text-sm text-gray-400 hover:text-gray-600 transition">Annuler</a>
                </form>
            </div>
        </div>
    </main>
</body>
</html>

