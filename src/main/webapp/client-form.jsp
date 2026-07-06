<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Mobile Money Manager - Client Form</title>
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
        <div class="max-w-2xl w-full bg-white rounded-3xl p-10 shadow-sm border border-gray-100">
            <div class="mb-8 border-b pb-4">
                <h2 class="text-2xl font-bold text-gray-800 tracking-tight">${client != null ? 'Modifier le Client' : 'Nouvel Enregistrement Client'}</h2>
                <p class="text-gray-400 text-sm">Veuillez renseigner les champs ci-dessous avec précision.</p>
            </div>

            <c:if test="${not empty error}">
                <div class="mb-6 p-4 bg-red-50 text-red-600 rounded-2xl border border-red-100 flex items-center gap-3">
                    <i class="fas fa-exclamation-triangle"></i>
                    <span>${error}</span>
                </div>
            </c:if>

            <form action="clients" method="post" class="space-y-6">
                <input type="hidden" name="action" value="${client != null ? 'update' : 'add'}">
                
                <div class="grid grid-cols-2 gap-6">
                    <div class="space-y-1">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Numéro Téléphone</label>
                        <input type="text" name="numtel" value="${client.numtel}" ${client != null ? 'readonly' : ''} 
                               placeholder="Ex: 0341234567" required
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition ${client != null ? 'opacity-60 bg-gray-100 cursor-not-allowed font-mono' : ''}">
                    </div>
                    <div class="space-y-1">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Nom complet</label>
                        <input type="text" name="nom" value="${client.nom}" placeholder="Ex: Bernard Rakoto" required
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                    </div>
                </div>

                <div class="grid grid-cols-2 gap-6">
                    <div class="space-y-1">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Sexe</label>
                        <select name="sexe" class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                            <option value="Masculin" ${client.sexe == 'Masculin' ? 'selected' : ''}>Masculin</option>
                            <option value="Feminin" ${client.sexe == 'Feminin' || client.sexe == 'Féminin' ? 'selected' : ''}>Féminin</option>
                        </select>
                    </div>
                    <div class="space-y-1">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Âge</label>
                        <input type="number" name="age" value="${client.age}" placeholder="Ex: 25" required min="1"
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                    </div>
                </div>

                <div class="space-y-1">
                    <label class="text-xs font-black text-gray-400 uppercase ml-1">Adresse Email</label>
                    <input type="email" name="mail" value="${client.mail}" placeholder="Ex: contact@email.com" required
                           class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                </div>

                <div class="space-y-1">
                    <label class="text-xs font-black text-gray-400 uppercase ml-1">Solde Initial (Ar)</label>
                    <input type="number" name="solde" value="${client.solde != null ? client.solde : 0}" required min="0"
                           class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition font-bold text-slate-900">
                </div>

                <div class="pt-6 flex gap-4">
                    <button type="submit" class="flex-1 bg-slate-900 text-white px-8 py-4 rounded-xl font-bold hover:bg-slate-800 transition shadow-lg active:scale-95">
                        <i class="fas fa-check mr-2"></i> ${client != null ? 'Mettre à jour' : 'Enregistrer le client'}
                    </button>
                    <a href="clients" class="flex-1 bg-gray-100 text-gray-600 px-8 py-4 rounded-xl font-bold hover:bg-gray-200 transition text-center shadow-sm">
                        Annuler
                    </a>
                </div>
            </form>
        </div>
    </main>
</body>
</html>

