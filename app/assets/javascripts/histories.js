$(document).ready(function () {
  $('#markets').DataTable({
    renderer: "bootstrap"
  });
  $('#transactions').DataTable({
    renderer: "bootstrap",
    "order": [[5, "desc"]]
  });
});