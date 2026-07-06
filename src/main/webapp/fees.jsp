<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Mobile Money Manager - Paramètres Frais</title>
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
            <a href="fees" class="flex items-center gap-3 p-3 bg-slate-800 rounded-lg text-yellow-500">
                <i class="fas fa-cog"></i> Paramètres Frais
            </a>
        </nav>
    </div>

    <main class="flex-1 overflow-y-auto p-12">
        <h2 class="text-3xl font-bold text-gray-800 mb-8">Configuration des Frais</h2>

        <c:if test="${not empty param.msg}">
            <div class="mb-6 p-4 bg-green-100 border border-green-200 text-green-700 rounded-lg">
                <i class="fas fa-check-circle mr-2"></i> ${param.msg}
            </div>
        </c:if>

        <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
            <!-- Frais Envoi -->
            <div class="bg-white rounded-3xl p-8 shadow-sm border border-gray-100">
                <h3 class="text-xl font-bold text-gray-800 mb-6 flex items-center gap-2">
                    <i class="fas fa-paper-plane text-blue-500"></i> Frais d'Envoi
                </h3>
                <div class="space-y-4">
                    <c:forEach var="f" items="${fraisEnvoi}">
                        <form action="fees" method="post" class="grid grid-cols-4 gap-2 items-end bg-gray-50 p-3 rounded-xl border border-gray-100 transition hover:border-blue-200">
                            <input type="hidden" name="type" value="updateEnvoi">
                            <input type="hidden" name="id" value="${f.idEnv}">
                            <div>
                                <label class="text-[9px] font-black text-gray-400 uppercase ml-1">Min (Ar)</label>
                                <input type="number" name="m1" value="${f.montant1}" class="w-full p-2 bg-white border border-gray-200 rounded-lg text-sm focus:ring-1 focus:ring-blue-500 outline-none">
                            </div>
                            <div>
                                <label class="text-[9px] font-black text-gray-400 uppercase ml-1">Max (Ar)</label>
                                <input type="number" name="m2" value="${f.montant2}" class="w-full p-2 bg-white border border-gray-200 rounded-lg text-sm focus:ring-1 focus:ring-blue-500 outline-none">
                            </div>
                            <div>
                                <label class="text-[9px] font-black text-gray-400 uppercase ml-1">Frais (Ar)</label>
                                <input type="number" name="frais" value="${f.frais_env}" class="w-full p-2 bg-white border border-blue-100 rounded-lg text-sm font-bold text-blue-600 focus:ring-1 focus:ring-blue-500 outline-none">
                            </div>
                            <button type="submit" class="p-2.5 bg-white border border-gray-200 rounded-lg text-gray-400 hover:text-blue-500 hover:border-blue-500 transition" title="Enregistrer">
                                <i class="fas fa-save"></i>
                            </button>
                        </form>
                    </c:forEach>
                </div>
            </div>

            <!-- Frais Retrait -->
            <div class="bg-white rounded-3xl p-8 shadow-sm border border-gray-100">
                <h3 class="text-xl font-bold text-gray-800 mb-6 flex items-center gap-2">
                    <i class="fas fa-hand-holding-usd text-green-500"></i> Frais de Retrait
                </h3>
                <div class="space-y-4">
                    <c:forEach var="f" items="${fraisRecep}">
                        <form action="fees" method="post" class="grid grid-cols-4 gap-2 items-end bg-gray-50 p-3 rounded-xl border border-gray-100 transition hover:border-green-200">
                            <input type="hidden" name="type" value="updateRecep">
                            <input type="hidden" name="id" value="${f.idRec}">
                            <div>
                                <label class="text-[9px] font-black text-gray-400 uppercase ml-1">Min (Ar)</label>
                                <input type="number" name="m1" value="${f.montant1}" class="w-full p-2 bg-white border border-gray-200 rounded-lg text-sm focus:ring-1 focus:ring-green-500 outline-none">
                            </div>
                            <div>
                                <label class="text-[9px] font-black text-gray-400 uppercase ml-1">Max (Ar)</label>
                                <input type="number" name="m2" value="${f.montant2}" class="w-full p-2 bg-white border border-gray-200 rounded-lg text-sm focus:ring-1 focus:ring-green-500 outline-none">
                            </div>
                            <div>
                                <label class="text-[9px] font-black text-gray-400 uppercase ml-1">Frais (Ar)</label>
                                <input type="number" name="frais" value="${f.frais_rec}" class="w-full p-2 bg-white border border-green-100 rounded-lg text-sm font-bold text-green-600 focus:ring-1 focus:ring-green-500 outline-none">
                            </div>
                            <button type="submit" class="p-2.5 bg-white border border-gray-200 rounded-lg text-gray-400 hover:text-green-500 hover:border-green-500 transition" title="Enregistrer">
                                <i class="fas fa-save"></i>
                            </button>
                        </form>
                    </c:forEach>
                </div>
            </div>
        </div>
    </main>
</body>
</html>

