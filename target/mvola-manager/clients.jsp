<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<html>
<head>
    <title>Mobile Money Manager - Clients</title>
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
            <a href="clients" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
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

    <!-- Main Content -->
    <div class="flex-1 flex flex-col overflow-hidden">
        <header class="bg-white border-b p-6 flex justify-between items-center shadow-sm">
            <h1 class="text-2xl font-semibold text-gray-800">Gestion des Clients</h1>
            <a href="client-form.jsp" class="bg-slate-900 text-white px-4 py-2 rounded-lg flex items-center gap-2 hover:bg-slate-800 transition">
                <i class="fas fa-plus"></i> Nouveau Client
            </a>
        </header>

        <main class="flex-1 overflow-y-auto p-8">
            <c:set var="displayMsg" value="${not empty msg ? msg : param.msg}" />
            <c:if test="${not empty displayMsg}">
                <div class="mb-6 p-4 bg-green-100 border border-green-200 text-green-700 rounded-lg">
                    <i class="fas fa-check-circle mr-2"></i> ${displayMsg}
                </div>
            </c:if>
            
            <!-- Search Bar -->
            <div class="mb-8">
                <form action="clients" method="post" class="flex gap-2">
                    <input type="hidden" name="action" value="search">
                    <div class="relative flex-1">
                        <i class="fas fa-search absolute left-4 top-1/2 -translate-y-1/2 text-gray-400"></i>
                        <input type="text" name="keyword" value="${keyword}" placeholder="Rechercher par nom ou numéro..." 
                               class="w-full pl-12 pr-4 py-3 bg-white border border-gray-100 rounded-xl focus:ring-2 focus:ring-yellow-500 focus:outline-none shadow-sm">
                    </div>
                    <button type="submit" class="bg-yellow-500 text-slate-900 px-8 py-3 rounded-xl font-bold hover:bg-yellow-400 shadow-sm transition">
                        Rechercher
                    </button>
                    <a href="clients" class="p-3 text-gray-400 hover:text-gray-600 flex items-center">Effacer</a>
                </form>
            </div>

            <!-- Clients Table -->
            <div class="bg-white rounded-3xl border border-gray-100 shadow-sm overflow-hidden">
                <table class="w-full text-left">
                    <thead class="bg-gray-50 border-b">
                        <tr>
                            <th class="px-6 py-4 text-xs font-bold text-gray-400 uppercase tracking-wider">Nom</th>
                            <th class="px-6 py-4 text-xs font-bold text-gray-400 uppercase tracking-wider">Téléphone</th>
                            <th class="px-6 py-4 text-xs font-bold text-gray-400 uppercase tracking-wider">Sexe / Âge</th>
                            <th class="px-6 py-4 text-xs font-bold text-gray-400 uppercase tracking-wider">Email</th>
                            <th class="px-6 py-4 text-xs font-bold text-gray-400 uppercase tracking-wider text-right">Solde (Ar)</th>
                            <th class="px-6 py-4 text-xs font-bold text-gray-400 uppercase tracking-wider text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100">
                        <c:forEach var="cl" items="${listClients}">
                            <tr class="hover:bg-gray-50 transition">
                                <td class="px-6 py-4">
                                    <div class="font-semibold text-gray-800">${cl.nom}</div>
                                </td>
                                <td class="px-6 py-4 text-gray-600 font-mono text-sm">${cl.numtel}</td>
                                <td class="px-6 py-4">
                                    <span class="text-sm px-2 py-1 bg-gray-100 rounded text-gray-600">${cl.sexe}</span>
                                    <span class="text-sm text-gray-400 ml-2">${cl.age} ans</span>
                                </td>
                                <td class="px-6 py-4 text-blue-600 text-sm whitespace-nowrap">${cl.mail}</td>
                                <td class="px-6 py-4 text-right">
                                    <div class="font-bold text-slate-900"><fmt:formatNumber value="${cl.solde}" type="number" /></div>
                                </td>
                                <td class="px-6 py-4 flex justify-center gap-2">
                                    <a href="clients?action=edit&numtel=${cl.numtel}" class="p-2 text-blue-500 hover:bg-blue-50 rounded-lg transition" title="Modifier">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="clients?action=delete&numtel=${cl.numtel}" class="p-2 text-red-500 hover:bg-red-50 rounded-lg transition" onclick="return confirm('Voulez-vous vraiment supprimer ce client ?')" title="Supprimer">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                <c:if test="${empty listClients}">
                    <div class="p-12 text-center text-gray-400">
                        <i class="fas fa-user-slash text-4xl mb-4"></i>
                        <p>Aucun client trouvé dans le répertoire.</p>
                    </div>
                </c:if>
            </div>
        </main>
    </div>
</body>
</html>

