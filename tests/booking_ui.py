"""Smoke/regression tests for the static site. Run with python tests/booking_ui.py."""
import csv
import json
import os
import re
from pathlib import Path

from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parents[1]


def source_intervals():
    sql = (ROOT / 'seed.sql').read_text(encoding='utf-8')
    insert = sql.split('INSERT INTO bookings (', 1)[1].split(';', 1)[0]
    rows = re.findall(r"'([\d-]+ [\d:]+)\+10',\s*'([\d-]+ [\d:]+)\+10',\s*'(?:завершено|отменено|оплачено|ожидает оплаты)'", insert)
    with (ROOT / 'bookings_new.csv').open(encoding='utf-8', newline='') as file:
        rows.extend((b['starts_at'].removesuffix('+10'), b['ends_at'].removesuffix('+10'))
                    for b in csv.DictReader(file))
    assert len(rows) == 41
    return [list(row) for row in rows]


def check(context, touch):
    page = context.new_page()
    failures = []
    page.on('pageerror', lambda error: failures.append(str(error)))
    page.goto((ROOT / 'index.html').as_uri())
    page.locator('#bookings-body tr').first.wait_for()
    press = (lambda selector: page.locator(selector).tap()) if touch else (lambda selector: page.locator(selector).click())
    form = page.locator('#booking-form')
    rows = page.locator('#bookings-body tr')
    search = page.locator('#search-input')
    reset = '#search-reset'
    submit = '#booking-form button[type=submit]'

    def state():
        return page.evaluate('() => JSON.stringify([bookings, bookingEquipment, equipment])')

    def reserve(room, date, start, end):
        form.locator('[name=client]').select_option('6')
        form.locator('[name=room]').select_option(str(room))
        form.locator('[name=date]').fill(date)
        form.locator('[name=starts_at]').fill(start)
        form.locator('[name=ends_at]').fill(end)

    assert rows.count() == 41
    assert page.evaluate('bookings.map(b => [b.startsAt, b.endsAt])') == source_intervals()
    width, height, max_touch = page.evaluate('() => [innerWidth, innerHeight, navigator.maxTouchPoints]')
    assert not touch or max_touch > 0
    assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
    if touch:
        assert page.locator('#bookings .table-wrap').evaluate('el => el.scrollWidth > el.clientWidth')
    press('#search-input')
    search.fill('  ЛоФт ')
    filtered = rows.count()
    assert 0 < filtered < 41 and all('Лофт' in s for s in rows.all_text_contents())
    search.fill('МАЛЬЦЕВА')
    assert all('Мальцева' in s for s in rows.all_text_contents()) and rows.count() > 0
    search.fill('неттакогоклиента')
    assert 'ничего не найдено' in rows.first.inner_text() and rows.first.locator('td').get_attribute('colspan') == '6'
    press(reset)
    assert rows.count() == 41 and search.input_value() == ''

    press('a[href="#new-booking"]')
    initial = state()
    form.locator('[name=date]').fill('')
    form.locator('[name=starts_at]').fill('')
    form.locator('[name=ends_at]').fill('')
    press(submit)
    for name in ['client', 'room', 'date', 'starts_at', 'ends_at']:
        control = form.locator('[name=' + name + ']')
        error = form.locator('#error-' + name)
        assert control.get_attribute('aria-invalid') == 'true'
        assert control.get_attribute('aria-describedby') == 'error-' + name and error.is_visible()
        assert error.evaluate('(el, name) => !!el.parentElement.querySelector("[name=" + name + "]")', name)
    assert page.evaluate('document.activeElement.id') == 'client-select' and state() == initial

    # A rejected attempt must not consume equipment, append links or create a booking.
    reserve(2, '2027-01-10', '20:00', '19:00')
    press('input[name=equipment][value="1"]')
    assert form.locator('input[name=equipment][value="5"]').is_disabled()
    press(submit)
    assert form.locator('#error-ends_at').is_visible() and state() == initial
    for start, end in [('18:00', '21:00'), ('19:00', '20:00'), ('17:00', '22:00'),
                       ('17:00', '19:00'), ('20:00', '22:00')]:
        reserve(2, '2027-01-10', start, end)
        press(submit)
        assert '37' in form.locator('#error-room').inner_text() and state() == initial
        assert form.locator('[name=starts_at]').input_value() == start
    for room, date, start, end, expected_id in [
        (2, '2026-11-01', '18:00', '21:00', 1),   # completed
        (2, '2026-12-04', '20:00', '23:00', 24),  # cancelled
        (1, '2027-01-12', '14:00', '16:00', 39),  # pending payment
    ]:
        reserve(room, date, start, end)
        press(submit)
        assert str(expected_id) in form.locator('#error-room').inner_text() and state() == initial

    # Touching either boundary is allowed; the same time in another room is also allowed.
    for expected_id, room, start, end in [(42, 2, '16:00', '18:00'), (43, 2, '21:00', '22:00'),
                                          (44, 1, '18:00', '21:00')]:
        reserve(room, '2027-01-10', start, end)
        press(submit)
        assert '№ ' + str(expected_id) in page.locator('#form-result').inner_text()
        assert page.evaluate('bookings.at(-1).endsAt') == '2027-01-10 ' + end
        assert rows.count() == expected_id
    _, links, inventory = json.loads(state())
    _, old_links, old_inventory = json.loads(initial)
    assert len(links) == len(old_links) + 1 and links[-1]['bookingId'] == 42
    assert inventory[0]['availableCount'] == old_inventory[0]['availableCount'] - 1
    assert form.locator('[aria-invalid=true]').count() == 0
    before_repeat = state()
    reserve(1, '2027-01-10', '18:00', '21:00')
    press(submit)
    assert '44' in form.locator('#error-room').inner_text() and state() == before_repeat
    press('a[href="#bookings"]')
    search.fill('неизвестно')
    press(reset)
    ids = rows.locator('td:first-child').all_text_contents()
    assert len(ids) == len(set(ids)) == 44 and {'42', '43', '44'} <= set(ids)
    assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
    assert not failures, failures
    print(f'{width}x{height}, touch={max_touch}: 41 source intervals; search/reset 41 -> 44; '
          'inline errors; atomic rejection; adjacent/other room/duplicate: OK')


if __name__ == '__main__':
    with sync_playwright() as pw:
        browser = pw.chromium.launch(executable_path=os.getenv('CHROMIUM_PATH') or None)
        print('Chromium', browser.version)
        for width, height, mobile in [(1280, 800, False), (390, 844, True), (360, 800, True), (320, 640, True)]:
            context = browser.new_context(viewport={'width': width, 'height': height},
                                          is_mobile=mobile, has_touch=mobile, device_scale_factor=2 if mobile else 1)
            check(context, mobile)
            context.close()
        browser.close()
