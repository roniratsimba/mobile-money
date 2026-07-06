<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<html>
<head>
    <title>Mobile Money Manager - Dashboard</title>
    <meta charset="UTF-8">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-gray-50 flex h-screen overflow-hidden">

    <!-- Vérification : si les stats ne sont pas chargées, on redirige vers le servlet en gardant le message si présent -->
    <c:if test="${empty totalClients}">
        <c:choose>
            <c:when test="${not empty param.msg}">
                <c:redirect url="dashboard?msg=${param.msg}" />
            </c:when>
            <c:otherwise>
                <c:redirect url="dashboard" />
            </c:otherwise>
        </c:choose>
    </c:if>

    <!-- Sidebar -->
    <div class="w-64 bg-slate-900 text-white flex flex-col">
        <div class="p-6 text-2xl font-bold flex items-center gap-2">
            <div class="w-8 h-8 bg-yellow-500 rounded-lg flex items-center justify-center text-slate-900">M</div>
            Mobile Money Manager
        </div>
        <nav class="flex-1 px-4 py-4 space-y-2">
            <a href="dashboard" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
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
        <div class="p-6 text-xs text-slate-500 border-t border-slate-800">
            © 2026 Mobile Money Solution
        </div>
    </div>

    <!-- Main Content -->
    <div class="flex-1 flex flex-col overflow-hidden">
        <header class="bg-white border-b p-6 flex justify-between items-center shadow-sm">
            <h1 class="text-2xl font-semibold text-gray-800">Vue d'ensemble</h1>
            <div class="flex items-center gap-4">
                <span class="text-sm text-gray-500">Poste de contrôle - Admin</span>
                <div class="w-10 h-10 bg-slate-200 rounded-full flex items-center justify-center">
                    <i class="fas fa-user-tie text-slate-600"></i>
                </div>
            </div>
        </header>

        <main class="flex-1 overflow-y-auto p-8">
            <c:set var="displayMsg" value="${not empty msg ? msg : param.msg}" />
            <c:if test="${not empty displayMsg}">
                <div class="mb-6 p-4 bg-green-100 border border-green-200 text-green-700 rounded-lg">
                    <i class="fas fa-check-circle mr-2"></i> ${displayMsg}
                </div>
            </c:if>

            <!-- Statistics Cards -->
            <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                    <div class="text-xs font-bold text-gray-400 uppercase mb-2">Total Clients</div>
                    <div class="text-2xl font-black text-slate-900">${totalClients}</div>
                </div>
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                    <div class="text-xs font-bold text-gray-400 uppercase mb-2">Solde Total Clients</div>
                    <div class="text-2xl font-black text-slate-900"><fmt:formatNumber value="${totalBalances}" type="number" /> Ar</div>
                </div>
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                    <div class="text-xs font-bold text-gray-400 uppercase mb-2">Opérations Aujourd'hui</div>
                    <div class="text-2xl font-black text-blue-600">${todayOps}</div>
                </div>
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                    <div class="text-xs font-bold text-gray-400 uppercase mb-2">Recette Aujourd'hui</div>
                    <div class="text-2xl font-black text-green-600"><fmt:formatNumber value="${todayRevenue}" type="number" /> Ar</div>
                </div>
            </div>

            <!-- Welcome Grid -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100 hover:border-yellow-400 transition cursor-pointer group">
                    <div class="w-12 h-12 bg-blue-50 rounded-xl flex items-center justify-center mb-4 group-hover:scale-110 transition">
                        <i class="fas fa-user-plus text-blue-600 text-xl"></i>
                    </div>
                    <h3 class="font-bold text-gray-800 mb-1">Nouveau Client</h3>
                    <p class="text-sm text-gray-500 mb-4">Enregistrez un nouveau membre Mvola.</p>
                    <a href="client-form.jsp" class="text-sm font-semibold text-blue-600">Commencer →</a>
                </div>
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100 hover:border-yellow-400 transition cursor-pointer group">
                    <div class="w-12 h-12 bg-green-50 rounded-xl flex items-center justify-center mb-4 group-hover:scale-110 transition">
                        <i class="fas fa-exchange-alt text-green-600 text-xl"></i>
                    </div>
                    <h3 class="font-bold text-gray-800 mb-1">Transferts</h3>
                    <p class="text-sm text-gray-500 mb-4">Envoyez de l'argent instantanément.</p>
                    <a href="transactions?action=envoiForm" class="text-sm font-semibold text-green-600">Effectuer →</a>
                </div>
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100 hover:border-yellow-400 transition cursor-pointer group">
                    <div class="w-12 h-12 bg-purple-50 rounded-xl flex items-center justify-center mb-4 group-hover:scale-110 transition">
                        <i class="fas fa-file-invoice text-purple-600 text-xl"></i>
                    </div>
                    <h3 class="font-bold text-gray-800 mb-1">Rapports PDF</h3>
                    <p class="text-sm text-gray-500 mb-4">Générez les relevés clients en un clic.</p>
                    <a href="reports?action=releveForm" class="text-sm font-semibold text-purple-600">Générer →</a>
                </div>
            </div>

            <div class="bg-slate-900 rounded-3xl p-8 text-white relative overflow-hidden">
                <div class="relative z-10">
                    <h2 class="text-3xl font-bold mb-2">Gestion Intelligente Mobile Money</h2>
                    <p class="text-slate-400 mb-6 max-w-lg">Contrôlez les flux financiers, gérez les tarifs et notifiez vos clients en temps réel avec efficacité.</p>
                    <div class="flex gap-4">
                        <div class="bg-slate-800 px-6 py-3 rounded-xl border border-slate-700">
                             <div class="text-xs text-slate-500 mb-1">Bénéfice Total Accumulé</div>
                             <div class="text-xl font-bold text-yellow-500"><fmt:formatNumber value="${totalProfit}" type="number" /> Ar</div>
                        </div>
                    </div>
                </div>
                <div class="absolute right-0 top-0 w-64 h-64 bg-yellow-500 opacity-10 rounded-full blur-3xl -translate-y-1/2 translate-x-1/2"></div>
            </div>
        </main>
    </div>

</body>
</html>

