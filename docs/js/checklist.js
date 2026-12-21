document.addEventListener("DOMContentLoaded", function () {
  var items = document.querySelectorAll("[data-check]");
  items.forEach(function (item) {
    var box = item.querySelector("input[type=checkbox]");
    if (!box) return;
    var key = item.getAttribute("data-check");
    box.addEventListener("change", function () {
      items.forEach(function (other) {
        if (other.getAttribute("data-check") !== key) return;
        var otherBox = other.querySelector("input[type=checkbox]");
        if (otherBox) otherBox.checked = box.checked;
      });
    });
  });
});
