var marketsTable = $(document).ready(function () {
  $('#markets').DataTable({
    renderer: "bootstrap",
    "aLengthMenu": [[5, 10, 25, 50, 100], [5, 10, 25, 50, 100]],
    "iDisplayLength": 5,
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

  $('.dataTables_length').find('label').addClass('form-inline');
  $('.dataTables_filter').find('label').addClass('form-inline');

  $('#pips_tab_link').click(function (e) {
    e.preventDefault();
    $(this).tab('show');
  });

  $('#profit_tab_link').click(function (e) {
    e.preventDefault();
    $(this).tab('show');
    $('.ct-chart-profit').each(function(i, e) {
      e.__chartist__.update();
    });
  });

  $('#demo_disclaimer').hide();
  $('#production').on('change', function(){
    if(this.checked) {
      $('#production_disclaimer').show();
      $('#demo_disclaimer').hide();
    }
    else {
      $('#production_disclaimer').hide();
      $('#demo_disclaimer').show();
    }
  });

  $('#predefined_demo').click(function (e) {
    e.preventDefault();
    $('#username').val('');
    $('#password').val('');
    $('#production').attr('checked', false);
    $('#form-submit').trigger( "click" );
  });

});
