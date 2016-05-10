var marketsTable = $(document).ready(function () {
  $('#markets').DataTable({
    renderer: "bootstrap"
  });

  var transactionsTable = $('#transactions').DataTable({
    renderer: "bootstrap",
    "order": [[5, "desc"]]
  });

  //transactionsTable.search( "GBP" ).draw();

  $('.dataTables_length').find('label').addClass('form-inline')
  $('.dataTables_filter').find('label').addClass('form-inline')
});