package com.mobilemoney.util;

import com.lowagie.text.*;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.mobilemoney.model.Client;
import java.io.ByteArrayOutputStream;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;

public class PDFGenerator {

    public static byte[] generateReleve(Client client, ResultSet rs, String month, String year) {
        Document document = new Document();
        ByteArrayOutputStream out = new ByteArrayOutputStream();

        try {
            PdfWriter.getInstance(document, out);
            document.open();

            // Titre
            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18);
            Paragraph title = new Paragraph("Relevé d'opération Mobile Money", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);
            document.add(new Paragraph(" "));

            // Infos Client
            document.add(new Paragraph("Contact : " + client.getNumtel()));
            document.add(new Paragraph(client.getNom()));
            document.add(new Paragraph(client.getAge() + " ans"));
            document.add(new Paragraph("Sexe : " + client.getSexe()));
            document.add(new Paragraph("Date : " + month + " " + year));
            document.add(new Paragraph("Solde actuel : " + client.getSolde() + " Ariary"));
            document.add(new Paragraph(" "));

            // Table des opérations
            PdfPTable table = new PdfPTable(4);
            table.setWidthPercentage(100);
            table.addCell("Date");
            table.addCell("Raison");
            table.addCell("Débit");
            table.addCell("Crédit");

            int totalDebit = 0;
            int totalCredit = 0;
            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");

            while (rs.next()) {
                Timestamp date = rs.getTimestamp("op_date");
                String raison = rs.getString("raison");
                int debit = rs.getInt("debit");
                int credit = rs.getInt("credit");

                table.addCell(sdf.format(date));
                table.addCell(raison != null ? raison : "Transaction");
                table.addCell(debit > 0 ? String.valueOf(debit) : "");
                table.addCell(credit > 0 ? String.valueOf(credit) : "");

                totalDebit += debit;
                totalCredit += credit;
            }

            document.add(table);
            document.add(new Paragraph(" "));

            document.add(new Paragraph("Total Débit : " + totalDebit + " Ar"));
            document.add(new Paragraph("Total Crédit : " + totalCredit + " Ar"));

            document.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return out.toByteArray();
    }
}
