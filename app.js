/* ДЗ 8. Операция на JavaScript: оформление брони из ДЗ 5.
   Данные — копия содержимого базы soundroom (ДЗ 2 + обновления ДЗ 4-6).
   Изменения хранятся в памяти страницы и доходят до перезагрузки. */

var clients = [
  { id: 1, fullName: "Павел Громов" },
  { id: 2, fullName: "Лена Штерн" },
  { id: 3, fullName: "Денис Крылов" },
  { id: 4, fullName: "Ольга Радуга" },
  { id: 5, fullName: "Тимур Алиев" },
  { id: 6, fullName: "Соня Мальцева" },
  { id: 7, fullName: "Виктор Плотин" },
  { id: 8, fullName: "Кира Зимина" },
  { id: 9, fullName: "Артём Снегирёв" },
  { id: 10, fullName: "Нина Фокина" },
  { id: 11, fullName: "Григорий Лунёв" },
  { id: 12, fullName: "Вера Соколихина" },
  { id: 13, fullName: "Роман Чижиков" },
  { id: 14, fullName: "Алина Берестова" },
  { id: 15, fullName: "Станислав Жук" },
  { id: 16, fullName: "Полина Крамер" },
  { id: 17, fullName: "Евгений Туманов" },
  { id: 18, fullName: "Яна Рубцова" },
  { id: 19, fullName: "Марк Седов" },
  { id: 20, fullName: "Василиса Орлова" }
];

var rooms = [
  { id: 1, name: "Комната №1 «Гараж»", hourlyPrice: 400 },
  { id: 2, name: "Комната №2 «Лофт»", hourlyPrice: 600 },
  { id: 3, name: "Комната №3 «Сцена»", hourlyPrice: 900 },
  { id: 4, name: "Комната №4 «Каморка»", hourlyPrice: 300 }
];

var equipment = [
  { id: 1, name: "Микрофон Shure SM58", dailyPrice: 250, availableCount: 2 },
  { id: 2, name: "Микрофон Sennheiser e835", dailyPrice: 300, availableCount: 2 },
  { id: 3, name: "Комбик Fender Champion", dailyPrice: 400, availableCount: 1 },
  { id: 4, name: "Комбик Vox AC15", dailyPrice: 500, availableCount: 1 },
  { id: 5, name: "Пульт Behringer Xenyx", dailyPrice: 350, availableCount: 0 },
  { id: 6, name: "Стойка для гитары", dailyPrice: 100, availableCount: 5 }
];

var bookings = [
  { id: 1, clientId: 1, roomId: 2, startsAt: "2026-11-01 18:00", status: "завершено" },
  { id: 2, clientId: 2, roomId: 3, startsAt: "2026-11-01 19:00", status: "завершено" },
  { id: 3, clientId: 3, roomId: 1, startsAt: "2026-12-01 10:00", status: "завершено" },
  { id: 4, clientId: 4, roomId: 2, startsAt: "2026-12-01 18:00", status: "завершено" },
  { id: 5, clientId: 5, roomId: 3, startsAt: "2026-11-05 20:00", status: "завершено" },
  { id: 6, clientId: 6, roomId: 1, startsAt: "2026-11-08 15:00", status: "завершено" },
  { id: 7, clientId: 7, roomId: 2, startsAt: "2026-11-12 19:00", status: "завершено" },
  { id: 8, clientId: 8, roomId: 3, startsAt: "2026-11-15 18:00", status: "завершено" },
  { id: 9, clientId: 9, roomId: 1, startsAt: "2026-11-18 20:00", status: "завершено" },
  { id: 10, clientId: 10, roomId: 2, startsAt: "2026-11-22 17:00", status: "завершено" },
  { id: 11, clientId: 1, roomId: 3, startsAt: "2026-11-25 19:00", status: "завершено" },
  { id: 12, clientId: 2, roomId: 1, startsAt: "2026-11-28 14:00", status: "завершено" },
  { id: 13, clientId: 3, roomId: 2, startsAt: "2026-11-30 18:00", status: "завершено" },
  { id: 14, clientId: 4, roomId: 3, startsAt: "2026-11-03 19:00", status: "завершено" },
  { id: 15, clientId: 5, roomId: 1, startsAt: "2026-11-06 11:00", status: "завершено" },
  { id: 16, clientId: 6, roomId: 2, startsAt: "2026-11-09 20:00", status: "завершено" },
  { id: 17, clientId: 7, roomId: 3, startsAt: "2026-11-13 18:00", status: "завершено" },
  { id: 18, clientId: 8, roomId: 1, startsAt: "2026-11-16 16:00", status: "завершено" },
  { id: 19, clientId: 9, roomId: 2, startsAt: "2026-11-20 19:00", status: "завершено" },
  { id: 20, clientId: 10, roomId: 3, startsAt: "2026-11-24 20:00", status: "завершено" },
  { id: 21, clientId: 1, roomId: 1, startsAt: "2026-11-27 12:00", status: "завершено" },
  { id: 22, clientId: 2, roomId: 2, startsAt: "2026-12-02 18:00", status: "оплачено" },
  { id: 23, clientId: 3, roomId: 3, startsAt: "2026-12-03 19:00", status: "оплачено" },
  { id: 24, clientId: 4, roomId: 2, startsAt: "2026-12-04 20:00", status: "отменено" },
  { id: 25, clientId: 5, roomId: 1, startsAt: "2026-12-05 18:00", status: "ожидает оплаты" },
  { id: 26, clientId: 11, roomId: 2, startsAt: "2026-11-02 18:00", status: "завершено" },
  { id: 27, clientId: 12, roomId: 1, startsAt: "2026-11-07 14:00", status: "завершено" },
  { id: 28, clientId: 13, roomId: 3, startsAt: "2026-11-11 19:00", status: "завершено" },
  { id: 29, clientId: 14, roomId: 2, startsAt: "2026-11-19 18:00", status: "завершено" },
  { id: 30, clientId: 15, roomId: 1, startsAt: "2026-11-26 11:00", status: "завершено" },
  { id: 31, clientId: 16, roomId: 3, startsAt: "2026-12-02 19:00", status: "оплачено" },
  { id: 32, clientId: 17, roomId: 2, startsAt: "2026-12-03 18:00", status: "оплачено" },
  { id: 33, clientId: 18, roomId: 1, startsAt: "2026-12-04 15:00", status: "ожидает оплаты" },
  { id: 34, clientId: 19, roomId: 3, startsAt: "2026-12-05 20:00", status: "оплачено" },
  { id: 35, clientId: 6, roomId: 1, startsAt: "2026-11-01 00:00", status: "завершено" },
  { id: 36, clientId: 7, roomId: 1, startsAt: "2026-12-01 00:00", status: "завершено" },
  { id: 37, clientId: 6, roomId: 2, startsAt: "2027-01-10 18:00", status: "оплачено" },
  { id: 38, clientId: 8, roomId: 3, startsAt: "2027-01-11 19:00", status: "оплачено" },
  { id: 39, clientId: 12, roomId: 1, startsAt: "2027-01-12 14:00", status: "ожидает оплаты" },
  { id: 40, clientId: 15, roomId: 2, startsAt: "2027-01-13 20:00", status: "оплачено" },
  { id: 41, clientId: 20, roomId: 3, startsAt: "2027-01-14 18:00", status: "ожидает оплаты" }
];

var bookingEquipment = [
  { id: 1, bookingId: 1, equipmentId: 1 },
  { id: 2, bookingId: 1, equipmentId: 3 },
  { id: 3, bookingId: 2, equipmentId: 2 },
  { id: 4, bookingId: 2, equipmentId: 5 },
  { id: 5, bookingId: 3, equipmentId: 1 },
  { id: 6, bookingId: 4, equipmentId: 3 },
  { id: 7, bookingId: 4, equipmentId: 4 },
  { id: 8, bookingId: 5, equipmentId: 5 },
  { id: 9, bookingId: 5, equipmentId: 2 },
  { id: 10, bookingId: 6, equipmentId: 1 },
  { id: 11, bookingId: 7, equipmentId: 3 },
  { id: 12, bookingId: 7, equipmentId: 2 },
  { id: 13, bookingId: 8, equipmentId: 4 },
  { id: 14, bookingId: 8, equipmentId: 5 },
  { id: 15, bookingId: 9, equipmentId: 1 },
  { id: 16, bookingId: 10, equipmentId: 3 },
  { id: 17, bookingId: 10, equipmentId: 1 },
  { id: 18, bookingId: 11, equipmentId: 5 },
  { id: 19, bookingId: 11, equipmentId: 2 },
  { id: 20, bookingId: 12, equipmentId: 1 },
  { id: 21, bookingId: 12, equipmentId: 4 },
  { id: 22, bookingId: 13, equipmentId: 3 },
  { id: 23, bookingId: 14, equipmentId: 2 },
  { id: 24, bookingId: 15, equipmentId: 1 },
  { id: 25, bookingId: 16, equipmentId: 3 },
  { id: 26, bookingId: 16, equipmentId: 5 },
  { id: 27, bookingId: 17, equipmentId: 2 },
  { id: 28, bookingId: 18, equipmentId: 4 },
  { id: 29, bookingId: 19, equipmentId: 1 },
  { id: 30, bookingId: 19, equipmentId: 3 },
  { id: 31, bookingId: 20, equipmentId: 5 },
  { id: 32, bookingId: 21, equipmentId: 1 },
  { id: 33, bookingId: 21, equipmentId: 4 },
  { id: 34, bookingId: 22, equipmentId: 2 },
  { id: 35, bookingId: 23, equipmentId: 5 },
  { id: 36, bookingId: 23, equipmentId: 1 },
  { id: 37, bookingId: 24, equipmentId: 3 },
  { id: 38, bookingId: 25, equipmentId: 2 },
  { id: 39, bookingId: 26, equipmentId: 1 },
  { id: 40, bookingId: 27, equipmentId: 4 },
  { id: 41, bookingId: 27, equipmentId: 3 },
  { id: 42, bookingId: 28, equipmentId: 2 },
  { id: 43, bookingId: 29, equipmentId: 1 },
  { id: 44, bookingId: 30, equipmentId: 5 }
];

function clientName(id) {
  var found = clients.find(function (c) { return c.id === id; });
  return found ? found.fullName : "клиент №" + id;
}

function roomName(id) {
  var found = rooms.find(function (r) { return r.id === id; });
  return found ? found.name : "комната №" + id;
}

function equipmentName(id) {
  var found = equipment.find(function (e) { return e.id === id; });
  return found ? found.name : "оборудование №" + id;
}

function formatDateTime(value) {
  var parts = value.split(" ");
  var dateParts = parts[0].split("-");
  return dateParts[2] + "." + dateParts[1] + "." + dateParts[0] + ", " + parts[1];
}

function badgeClass(status) {
  if (status === "завершено") return "badge badge-done";
  if (status === "оплачено") return "badge badge-paid";
  if (status === "ожидает оплаты") return "badge badge-wait";
  return "badge badge-cancel";
}
function statusLabel(status) {
  if (status === "завершено") return "Завершена";
  if (status === "оплачено") return "Оплачена";
  if (status === "ожидает оплаты") return "Ожидает оплаты";
  return "Отменена";
}

var currentFilter = "";

function visibleBookings() {
  var sorted = bookings.slice().sort(function (a, b) {
    return a.startsAt < b.startsAt ? -1 : a.startsAt > b.startsAt ? 1 : a.id - b.id;
  });
  if (!currentFilter) return sorted.slice(0, 10);
  var query = currentFilter.toLowerCase();
  return sorted.filter(function (b) {
    return clientName(b.clientId).toLowerCase().indexOf(query) !== -1 ||
      roomName(b.roomId).toLowerCase().indexOf(query) !== -1;
  });
}

function renderBookings() {
  var tbody = document.getElementById("bookings-body");
  var note = document.getElementById("bookings-note");
  var rows = visibleBookings();
  tbody.innerHTML = "";
  if (rows.length === 0) {
    var tr = document.createElement("tr");
    var td = document.createElement("td");
    td.colSpan = 5;
    td.textContent = "По запросу «" + currentFilter + "» ничего не найдено.";
    tr.appendChild(td);
    tbody.appendChild(tr);
    note.textContent = "Совпадений нет. Сбросьте поиск, чтобы вернуть полный список.";
    return;
  }
  rows.forEach(function (b) {
    var tr = document.createElement("tr");
    tr.appendChild(cell(b.id));
    tr.appendChild(cell(clientName(b.clientId)));
    tr.appendChild(cell(roomName(b.roomId)));
    tr.appendChild(cell(formatDateTime(b.startsAt)));
    var td = document.createElement("td");
    var span = document.createElement("span");
    span.className = badgeClass(b.status);
    span.textContent = statusLabel(b.status);
    td.appendChild(span);
    tr.appendChild(td);
    tbody.appendChild(tr);
  });
  note.textContent = currentFilter
    ? "Найдено броней: " + rows.length + ". Сбросьте поиск, чтобы вернуть полный список."
    : "Первые 10 броней по дате начала. Запрос 01 из ДЗ 3 (dz3_queries.sql). Всего броней: " + bookings.length + ".";
}

function cell(text) {
  var td = document.createElement("td");
  td.textContent = text;
  return td;
}

function renderEquipment() {
  var box = document.getElementById("equipment-list");
  box.innerHTML = "";
  equipment.forEach(function (item) {
    var label = document.createElement("label");
    label.className = "check";
    var input = document.createElement("input");
    input.type = "checkbox";
    input.name = "equipment";
    input.value = item.id;
    if (item.availableCount <= 0) {
      input.disabled = true;
    }
    label.appendChild(input);
    var span = document.createElement("span");
    if (item.availableCount > 0) {
      span.textContent = item.name + " — " + item.dailyPrice + " ₽/день, остаток " + item.availableCount;
    } else {
      span.textContent = item.name + " — нет в наличии";
    }
    label.appendChild(span);
    box.appendChild(label);
  });
}

function updateChosen() {
  var chosen = selectedEquipment();
  var p = document.getElementById("chosen-equipment");
  if (chosen.length === 0) {
    p.textContent = "Оборудование не выбрано";
    return;
  }
  p.textContent = "Выбрано оборудование: " + chosen.map(function (id) {
    var item = equipment.find(function (e) { return e.id === id; });
    return item.name + " (в брони)";
  }).join(", ");
}

function selectedEquipment() {
  var inputs = document.querySelectorAll('input[name="equipment"]:checked');
  var ids = [];
  inputs.forEach(function (input) { ids.push(Number(input.value)); });
  return ids;
}

function showResult(html, isError) {
  var box = document.getElementById("form-result");
  box.innerHTML = "";
  var card = document.createElement("div");
  card.className = isError ? "result-card result-error" : "result-card result-ok";
  card.innerHTML = html;
  box.appendChild(card);
  box.scrollIntoView({ behavior: "smooth", block: "nearest" });
}

function handleSubmit(event) {
  event.preventDefault();
  var form = event.target;
  var errors = [];

  var clientId = Number(form.client.value);
  var roomId = Number(form.room.value);
  var date = form.date.value;
  var startsAt = form.starts_at.value;
  var endsAt = form.ends_at.value;
  var chosen = selectedEquipment();

  if (!clientId) {
    errors.push("Не выбран клиент. Выберите клиента из списка.");
  } else if (!clients.some(function (c) { return c.id === clientId; })) {
    errors.push("Клиент с идентификатором " + clientId + " не найден в базе. Выберите клиента из списка.");
  }

  if (!roomId) {
    errors.push("Не выбрана комната. Выберите комнату из списка.");
  } else if (!rooms.some(function (r) { return r.id === roomId; })) {
    errors.push("Комната с идентификатором " + roomId + " не найдена в базе. Выберите комнату из списка.");
  }

  if (!date) errors.push("Не указана дата брони. Заполните поле «Дата».");
  if (!startsAt) errors.push("Не указано время начала. Заполните поле «Начало».");
  if (!endsAt) errors.push("Не указано время окончания. Заполните поле «Конец».");
  if (date && startsAt && endsAt && endsAt <= startsAt) {
    errors.push("Время окончания раньше или совпадает со временем начала. Укажите корректный интервал.");
  }

  var uniqueChosen = chosen.filter(function (id, index) { return chosen.indexOf(id) === index; });
  if (uniqueChosen.length !== chosen.length) {
    errors.push("Одна позиция оборудования выбрана дважды. Каждая позиция может встречаться в брони только один раз.");
  }

  var unavailable = chosen.filter(function (id) {
    var item = equipment.find(function (e) { return e.id === id; });
    return !item || item.availableCount <= 0;
  });
  if (unavailable.length > 0) {
    errors.push(unavailable.map(function (id) {
      var item = equipment.find(function (e) { return e.id === id; });
      return "«" + (item ? item.name : "оборудование №" + id) + "» уже забронирован или закончился. Уберите его из списка или выберите другое оборудование.";
    }).join("<br>"));
  }

  if (errors.length > 0) {
    showResult("<p class=\"result-title\">Операция отклонена. Новых записей нет.</p><p>" + errors.join("</p><p>") + "</p>", true);
    return;
  }

  var newBookingId = bookings.reduce(function (max, b) { return Math.max(max, b.id); }, 0) + 1;
  var newPositionId = bookingEquipment.reduce(function (max, p) { return Math.max(max, p.id); }, 0) + 1;

  bookings.push({
    id: newBookingId,
    clientId: clientId,
    roomId: roomId,
    startsAt: date + " " + startsAt,
    status: "оплачено"
  });
  chosen.forEach(function (equipmentId) {
    bookingEquipment.push({ id: newPositionId++, bookingId: newBookingId, equipmentId: equipmentId });
    var item = equipment.find(function (e) { return e.id === equipmentId; });
    item.availableCount -= 1;
  });

  renderBookings();
  renderEquipment();
  form.reset();
  form.date.value = date;
  updateChosen();

  var itemsHtml = chosen.map(function (equipmentId) {
    var item = equipment.find(function (e) { return e.id === equipmentId; });
    return "<span class=\"result-item\">" + item.name + " <span class=\"badge badge-picked\">В брони</span></span>";
  }).join(" ");

  showResult(
    "<p class=\"result-title\">Бронь № " + newBookingId + " оформлена — " + clientName(clientId) + ", " + roomName(roomId) + ", " + formatDateTime(date + " " + startsAt) + "</p><p>" + itemsHtml + "</p>",
    false
  );
}

document.addEventListener("DOMContentLoaded", function () {
  var clientSelect = document.getElementById("client-select");
  var clientPlaceholder = document.createElement("option");
  clientPlaceholder.value = "";
  clientPlaceholder.textContent = "— выберите клиента —";
  clientSelect.appendChild(clientPlaceholder);
  clients.forEach(function (c) {
    var option = document.createElement("option");
    option.value = c.id;
    option.textContent = c.fullName;
    clientSelect.appendChild(option);
  });
  clientSelect.value = "";

  var roomSelect = document.getElementById("room-select");
  var roomPlaceholder = document.createElement("option");
  roomPlaceholder.value = "";
  roomPlaceholder.textContent = "— выберите комнату —";
  roomSelect.appendChild(roomPlaceholder);
  rooms.forEach(function (r) {
    var option = document.createElement("option");
    option.value = r.id;
    option.textContent = r.name + " — " + r.hourlyPrice + " ₽/час";
    roomSelect.appendChild(option);
  });
  roomSelect.value = "";

  renderBookings();
  renderEquipment();
  updateChosen();

  var searchInput = document.getElementById("search-input");
  var resetButton = document.getElementById("search-reset");
  searchInput.addEventListener("input", function () {
    currentFilter = searchInput.value.trim();
    renderBookings();
  });
  resetButton.addEventListener("click", function () {
    searchInput.value = "";
    currentFilter = "";
    renderBookings();
  });

  document.getElementById("equipment-list").addEventListener("change", updateChosen);
  document.getElementById("booking-form").addEventListener("submit", handleSubmit);
});
