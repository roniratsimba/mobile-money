<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<html>
<head>
    <title>Mobile Money Manager - Recherche Opérations</title>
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
            <a href="reports?action=searchOperation" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
                <i class="fas fa-search"></i> Opérations par Date
            </a>
            <a href="fees" class="flex items-center gap-3 p-3 hover:bg-slate-800 rounded-lg transition">
                <i class="fas fa-cog"></i> Paramètres Frais
            </a>
        </nav>
    </div>

    <main class="flex-1 overflow-y-auto p-12">
        <h2 class="text-3xl font-bold text-gray-800 mb-8 font-serif">Historique des Opérations</h2>

        <div class="max-w-4xl">
            <div class="bg-white rounded-3xl p-8 shadow-sm border border-gray-100 mb-8">
                <form action="reports" method="get" class="flex gap-4 items-end">
                    <input type="hidden" name="action" value="searchOperation">
                    <div class="flex-1 space-y-2">
                        <label class="text-xs font-black text-gray-400 uppercase ml-1">Sélectionner une date d'opération</label>
                        <input type="date" name="date" value="${searchDate}" required
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl focus:ring-1 focus:ring-blue-500 focus:bg-white focus:outline-none transition">
                    </div>
                    <button type="submit" class="bg-slate-900 text-white px-8 py-3.5 rounded-xl font-bold hover:bg-slate-800 transition shadow-lg flex items-center gap-2">
                        <i class="fas fa-magnifying-glass"></i> Rechercher
                    </button>
                </form>
            </div>

            <div class="bg-white rounded-3xl border border-gray-100 shadow-sm overflow-hidden">
                <table class="w-full text-left">
                    <thead class="bg-gray-50 border-b">
                        <tr>
                            <th class="px-6 py-4 text-[10px] font-black text-gray-400 uppercase tracking-widest">ID</th>
                            <th class="px-6 py-4 text-[10px] font-black text-gray-400 uppercase tracking-widest">Type</th>
                            <th class="px-6 py-4 text-[10px] font-black text-gray-400 uppercase tracking-widest">Envoyeur / Client</th>
                            <th class="px-6 py-4 text-[10px] font-black text-gray-400 uppercase tracking-widest">Récepteur</th>
                            <th class="px-6 py-4 text-[10px] font-black text-gray-400 uppercase tracking-widest text-right">Montant</th>
                            <th class="px-6 py-4 text-[10px] font-black text-gray-400 uppercase tracking-widest">Date / Heure</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-50 text-sm">
                        <c:forEach var="op" items="${opList}">
                            <tr class="hover:bg-gray-50 transition">
                                <td class="px-6 py-4 text-gray-400 font-mono text-xs">#${op.id}</td>
                                <td class="px-6 py-4">
                                    <span class="px-2 py-1 ${op.type == 'Envoi' ? 'bg-blue-50 text-blue-600' : 'bg-green-50 text-green-600'} rounded-md text-[10px] font-bold uppercase">
                                        ${op.type}
                                    </span>
                                </td>
                                <td class="px-6 py-4 font-semibold text-gray-800">${op.client}</td>
                                <td class="px-6 py-4 font-medium text-gray-600">${op.target}</td>
                                <td class="px-6 py-4 font-black text-slate-900 text-right">
                                    <fmt:formatNumber value="${op.montant}" type="number" /> <span class="text-[10px] text-gray-400 font-normal">Ar</span>
                                </td>
                                <td class="px-6 py-4 text-gray-400 text-xs">
                                    <fmt:formatDate value="${op.date}" pattern="dd MMM yyyy à HH:mm" />
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                <c:if test="${empty opList && not empty searchDate}">
                    <div class="p-20 text-center text-gray-400">
                        <div class="w-16 h-16 bg-gray-50 rounded-full flex items-center justify-center mx-auto mb-4">
                            <i class="fas fa-ghost text-2xl"></i>
                        </div>
                        <p class="font-medium text-gray-500">Aucune opération enregistrée pour le <fmt:parseDate value="${searchDate}" pattern="yyyy-MM-dd" var="parsedDate" /><fmt:formatDate value="${parsedDate}" pattern="dd/MM/yyyy" />.</p>
                        <p class="text-xs">Essayez une autre date.</p>
                    </div>
                </c:if>
                <c:if test="${empty searchDate}">
                     <div class="p-20 text-center text-gray-400">
                        <div class="w-16 h-16 bg-blue-50 rounded-full flex items-center justify-center mx-auto mb-4">
                            <i class="fas fa-calendar-day text-blue-400"></i>
                        </div>
                        <p class="font-medium">Veuillez choisir une date ci-dessus pour consulter l'historique.</p>
                    </div>
                </c:if>
            </div>
        </div>
    </main>
</body>
</html>

