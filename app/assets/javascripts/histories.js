var marketsTable = $(document).ready(function () {
  $('#markets').DataTable({
    renderer: "bootstrap",
    "columnDefs": [
      {
        "render": function ( data, type, row ) {
          return "<a href='#transactions' class='market'>" + data + "</a>";
        },
        "targets": 0
      }
    ]
  });

  var transactionsTable = $('#transactions').DataTable({
    renderer: "bootstrap",
    "order": [[5, "desc"]]
  });

  $( "#markets" ).on( 'click', '.market', function(e) {
    transactionsTable.search($(e.target).text()).draw();
  });

  $('.dataTables_length').find('label').addClass('form-inline')
  $('.dataTables_filter').find('label').addClass('form-inline')
});