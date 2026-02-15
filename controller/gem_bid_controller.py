import time
import os
import sys
import csv
import json
import mysql.connector
from playwright.sync_api import sync_playwright

# ---------------- CONFIG ----------------
URL = "https://bidplus.gem.gov.in/all-bids"
DATA_FILE = "rowdata.csv"

DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "", # Add your password here
    "database": "tender_automation_with_ai"
}

# ---------------- UTILS ----------------
def extract_modal_data(page):
    """
    Waits for modal, extracts data based on GeM patterns (wells or tables).
    """
    try:
        modal = page.wait_for_selector("div.modal:visible", state="visible", timeout=6000)
        if not modal:
            return None
            
        time.sleep(1.0) 
        
        title = ""
        header_el = modal.query_selector(".modal-header, .modal-title, h4")
        if header_el:
            title = header_el.inner_text().strip()
            
        content_data = []
        
        if "Corrigendum" in title or "View(s)" in title:
            wells = modal.query_selector_all("div.well")
            if wells:
                for w in wells:
                    cols = w.query_selector_all("div.col-block")
                    full_text = []
                    for c in cols:
                        txt = c.inner_text().strip()
                        txt = " ".join(txt.split()) 
                        if txt:
                            full_text.append(txt)
                    if full_text:
                        content_data.append({"change": " | ".join(full_text)})
        
        if not content_data:
            tables = modal.query_selector_all("table")
            for tbl in tables:
                rows = tbl.query_selector_all("tr")
                for r in rows:
                    cols = r.query_selector_all("td, th")
                    txts = [c.inner_text().strip() for c in cols]
                    if not txts: continue
                    if len(txts) == 2:
                        content_data.append({"label": txts[0], "value": txts[1]})
                    elif len(txts) == 3:
                        content_data.append({"field": txts[0], "old": txts[1], "new": txts[2]})
                    else:
                        content_data.append({"row": txts})
        
        close_btn = modal.query_selector("button.close, button[data-dismiss='modal'], .modal-footer button.btn-default")
        if close_btn:
            close_btn.click()
        else:
            page.keyboard.press("Escape")
            
        page.wait_for_selector("div.modal:visible", state="hidden", timeout=4000)
        
        return json.dumps({"title": title, "data": content_data}, ensure_ascii=False)

    except Exception as e:
        print(f"      ⚠️ Modal extraction error: {e}")
        try: page.keyboard.press("Escape")
        except: pass
        return None

def save_to_db(data):
    """
    Upserts data into participate_scrapper table.
    """
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()
        
        sql = """
            INSERT INTO participate_scrapper (
                category_search, bid_number, item_name, quantity, 
                dept_address, start_date, end_date, corrigendum_json, 
                representation_json, link
            ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            ON DUPLICATE KEY UPDATE 
                category_search=VALUES(category_search),
                item_name=VALUES(item_name),
                quantity=VALUES(quantity),
                dept_address=VALUES(dept_address),
                start_date=VALUES(start_date),
                end_date=VALUES(end_date),
                corrigendum_json=VALUES(corrigendum_json),
                representation_json=VALUES(representation_json),
                link=VALUES(link)
        """
        cursor.execute(sql, data)
        conn.commit()
        cursor.close()
        conn.close()
        return True
    except Exception as e:
        print(f"      ❌ DB Error: {e}")
        return False

# ---------------- MAIN ----------------
def main():
    print(f"\n🚀 Opening GeM Bids page: {URL}\n")

    with sync_playwright() as p:
        browser = p.chromium.launch(headless=False)
        page = browser.new_page()
        
        CONTROLLER_DIR = os.path.dirname(os.path.abspath(__file__))
        DATA_DIR = os.path.join(os.path.dirname(CONTROLLER_DIR), "data")
        CATEGORIES_FILE = os.path.join(DATA_DIR, "Category.csv")
        DATA_FILE = os.path.join(CONTROLLER_DIR, "rowdata.csv")

        categories = []
        try:
            try:
                with open(CATEGORIES_FILE, mode='r', encoding='utf-8-sig') as f:
                    reader = csv.DictReader(f)
                    for row in reader:
                        if row.get('Category'):
                            categories.append(row['Category'].strip())
            except UnicodeDecodeError:
                with open(CATEGORIES_FILE, mode='r', encoding='cp1252') as f:
                    reader = csv.DictReader(f)
                    for row in reader:
                        if row.get('Category'):
                            categories.append(row['Category'].strip())
        except Exception as e:
            print(f"❌ Error reading {CATEGORIES_FILE}: {e}")
            browser.close()
            return

        if not categories:
            print("⚠️ No categories found to search.")
            browser.close()
            return

        with open(DATA_FILE, mode='w', newline='', encoding='utf-8') as file:
            writer = csv.writer(file)
            writer.writerow(["Category Search", "Bid Number", "Item Name", "Quantity", "Dept&Address", "Start Date", "End Date", "Corrigendum", "Representation", "Link"])
        print(f"📊 Created initial {DATA_FILE}")

        for category in categories:
            print(f"\n🔍 Starting search for Category: {category}")
            
            try:
                page.goto(URL, wait_until="domcontentloaded", timeout=60000)
                time.sleep(3)
                
                print("  🖱️ Clicking 'Advance Search'...")
                page.click("#old_bid_dash a")
                time.sleep(5)

                print(f"  🖱️ Searching for '{category}'...")
                page.click(".select2-selection", timeout=5000)
                time.sleep(1)
                page.fill("input.select2-search__field", category)
                page.keyboard.press("Enter")
                time.sleep(2)
                page.click("#searchByBid")
                print("  ✅ Search submitted.")

                print("  ⏳ Waiting for results...")
                try:
                    page.wait_for_selector(".bid_no_hover", timeout=15000)
                    print("  ✅ Results found.")
                except:
                    if page.locator(".card").count() == 0:
                        print(f"  ⏭️ No bids found for category: {category}. Skipping...")
                        continue
                    else:
                        print(f"  ✅ Results found (delayed).")

                page_no = 1
                while True:
                    print(f"\n    📄 Processing Page: {page_no}")
                    time.sleep(5) 

                    bid_cards = page.locator(".card").all()
                    total_bids = len(bid_cards)
                    print(f"    📊 found {total_bids} Bids on this page.")

                    if total_bids > 0:
                        for i in range(total_bids):
                            try:
                                card = bid_cards[i]
                                
                                link_el = card.locator(".bid_no_hover")
                                bid_no = link_el.inner_text().strip()
                                link = link_el.get_attribute("href")
                                if link and link.startswith("/"):
                                    link = "https://bidplus.gem.gov.in" + link

                                left_col = card.locator(".col-md-4")
                                try:
                                    item_el = left_col.locator("div.row:has-text('Items:') a[data-content]")
                                    item_name = item_el.get_attribute("data-content") or item_el.inner_text()
                                    item_name = item_name.strip()
                                except: item_name = "N/A"

                                try:
                                    qty_el = left_col.locator("div.row", has_text="Quantity:")
                                    quantity = qty_el.inner_text().split("Quantity:")[-1].replace("\u00a0", " ").strip()
                                except: quantity = "N/A"

                                try:
                                    dept_col = card.locator(".col-md-5")
                                    dept_addr = dept_col.inner_text().replace("Department Name And Address:", "").strip()
                                except: dept_addr = "N/A"

                                try:
                                    date_col = card.locator(".col-md-3")
                                    start_date = date_col.locator("span.start_date").inner_text().strip()
                                    end_date = date_col.locator("span.end_date").inner_text().strip()
                                except: 
                                    start_date = "N/A"
                                    end_date = "N/A"

                                corr_json = "N/A"
                                rep_json = "N/A"
                                try:
                                    toggle = card.locator("a:has-text('View Corrigendum/Representation')")
                                    if toggle.count() > 0:
                                        toggle.first.click(force=True)
                                        time.sleep(1.5)

                                    rep_trig = card.locator("a, span").filter(has_text="View Representation")
                                    if rep_trig.count() > 0:
                                        oc = rep_trig.first.get_attribute("onclick")
                                        if oc: page.evaluate(oc)
                                        else: rep_trig.first.click()
                                        rep_json = extract_modal_data(page) or "N/A"

                                    corr_trig = card.locator("span[data-bid]").filter(has_text="View Corrigendum")
                                    if corr_trig.count() > 0:
                                        bid_id = corr_trig.first.get_attribute("data-bid")
                                        if bid_id:
                                            page.evaluate(f"view_corrigendum_modal('{bid_id}')")
                                            corr_json = extract_modal_data(page) or "N/A"
                                except: pass

                                print(f"      👉 [P{page_no} | R{i+1}] Bid: {bid_no}")
                                
                                # 1. Save to CSV
                                with open(DATA_FILE, mode='a', newline='', encoding='utf-8') as file:
                                    writer = csv.writer(file)
                                    writer.writerow([category, bid_no, item_name, quantity, dept_addr, start_date, end_date, corr_json, rep_json, link])
                                
                                # 2. Save to DB
                                db_data = (category, bid_no, item_name, quantity, dept_addr, start_date, end_date, corr_json, rep_json, link)
                                save_to_db(db_data)

                                time.sleep(0.2)
                            except Exception as row_e:
                                print(f"      ⚠️ Error processing row: {row_e}")
                        
                        next_btn = page.locator("#light-pagination a.next")
                        if next_btn.count() > 0:
                            print(f"\n    ⏭️ Moving to Next Page for '{category}'...")
                            next_btn.click(force=True)
                            print("    ⏳ Waiting 6 seconds for fresh results...")
                            time.sleep(6)
                            page_no += 1
                        else:
                            print(f"\n    🏁 Reached last page for category: {category}")
                            break
                    else:
                        print(f"    ⚠️ No rows found on page {page_no}.")
                        break

            except Exception as cat_e:
                print(f"❌ Error during category '{category}': {cat_e}")

        print("\n✅ All categories processed and stored. Closing browser...")
        browser.close()

if __name__ == "__main__":
    main()
