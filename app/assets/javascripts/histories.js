$(document).ready(function () {
  $('#markets').DataTable({
    renderer: "bootstrap"
  });
  $('#transactions').DataTable({
    renderer: "bootstrap",
    "order": [[4, "desc"]]
  });
});