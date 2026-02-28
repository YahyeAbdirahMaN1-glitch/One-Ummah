# 🌐 Custom Domain Setup: OneUmmah.ca via Namecheap

## Complete Guide for Setting Up Your Custom Domain

---

## Part 1: Purchase Domain from Namecheap

### **Step 1: Buy the Domain**

1. **Go to:** https://www.namecheap.com
2. **Search for:** `OneUmmah.ca`
3. **Add to cart** (should be around $10-15 CAD/year)
4. **Checkout:**
   - Create account or log in
   - Complete purchase
   - **IMPORTANT:** Enable "WhoisGuard" (privacy protection) - usually FREE for first year

### **Step 2: Verify Domain Ownership**

After purchase:
- Check your email for domain verification
- Click the verification link (required by CIRA for .ca domains)
- Domain must be verified before DNS changes work

---

## Part 2: Contact Adaptive Support for DNS Records

### **What You Need to Send**

**Send this message to Adaptive Support:**

```
Subject: Custom Domain Setup Request - One Ummah App

Hello Adaptive Support Team,

I have an upgraded/paid plan with white-label features and would like to configure a custom domain for my app.

App Details:
- App Name: One Ummah
- App ID: Dzne4aH4DFrnxkLb
- App Folder: one-ummah
- Current URL: https://one-ummah-yahyeabdirahman1526404989.adaptive.ai
- Custom Domain: OneUmmah.ca
- Domain Registrar: Namecheap (ready to configure DNS)

I have purchased the domain OneUmmah.ca and it's verified. I'm ready to add DNS records.

Please provide:
1. DNS record type (CNAME or A record)
2. Host/Name value (e.g., @ or www)
3. Target/Points To value
4. TTL setting (if specific value needed)
5. Any additional records needed (e.g., for www subdomain)
6. Expected SSL certificate provisioning timeline

Thank you!
```

### **Where to Find Adaptive Support**

**Option 1: In-App Support (Check Your Dashboard)**
- Log into https://adaptive.ai or your Adaptive account
- Look for:
  - Chat icon in bottom-right corner
  - "Support" or "Help" button
  - "Contact Support" link in settings

**Option 2: Check Your Upgrade Email**
- Look for the email confirming your plan upgrade
- May contain support contact information
- Support email might be: support@adaptive.ai

**Option 3: Account Settings**
- Go to your Adaptive account settings
- Look for "Support" or "Billing" section
- Should have contact options for paid users

---

## Part 3: Configure DNS on Namecheap

### **Wait for Adaptive's Response First!**

Adaptive will provide specific values. Here's what the setup will look like once you receive them:

---

### **Step 1: Access DNS Management**

1. **Log into Namecheap:** https://www.namecheap.com/myaccount/login/
2. **Go to Domain List** (left sidebar)
3. **Find OneUmmah.ca**
4. **Click "Manage"** button next to your domain
5. **Click "Advanced DNS"** tab

---

### **Step 2: Add DNS Records**

Adaptive will provide one of these configurations:

#### **Configuration A: CNAME Records (Most Likely)**

**Main Domain Record:**
```
Type: CNAME Record
Host: @
Value: [Adaptive will provide - e.g., one-ummah-yahyeabdirahman1526404989.adaptive.ai]
TTL: Automatic (or 1 hour / 3600)
```

**WWW Subdomain Record:**
```
Type: CNAME Record
Host: www
Value: [Same as above, or Adaptive will specify]
TTL: Automatic (or 1 hour / 3600)
```

**How to Add in Namecheap:**
1. Click **"Add New Record"** button
2. Select **"CNAME Record"** from dropdown
3. **Host:** Enter `@` (for main domain) or `www` (for www subdomain)
4. **Value:** Paste the value Adaptive provides
5. **TTL:** Leave as "Automatic" or select "1 hour"
6. Click **green checkmark** to save
7. Repeat for www subdomain if needed

---

#### **Configuration B: A Record (Alternative)**

**If Adaptive provides an IP address instead:**

```
Type: A Record
Host: @
Value: [IP address from Adaptive - e.g., 123.45.67.89]
TTL: Automatic (or 1 hour / 3600)
```

**How to Add in Namecheap:**
1. Click **"Add New Record"**
2. Select **"A Record"** from dropdown
3. **Host:** Enter `@`
4. **Value:** Paste the IP address
5. **TTL:** Automatic or 1 hour
6. Click **green checkmark** to save

---

### **Step 3: Remove Default Records (If Needed)**

Namecheap adds default parking page records. **Remove these:**

Look for existing records with:
- Type: `URL Redirect Record`
- Type: `A Record` pointing to Namecheap's parking IPs (e.g., 198.54.117.218)

**Delete these** by clicking the trash icon next to them.

**Keep these:**
- Email-related records (MX, TXT for email)
- Any records Adaptive tells you to add

---

### **Step 4: Verify Configuration**

After adding records:

1. **Check DNS Settings:**
   - Make sure Host is `@` (not blank, not OneUmmah.ca)
   - Value matches EXACTLY what Adaptive provided (no extra spaces)
   - TTL is set to Automatic or 3600

2. **Save Changes:**
   - Namecheap auto-saves when you click the checkmark
   - You'll see "Record saved successfully" message

---

## Part 4: DNS Propagation & SSL

### **Timeline:**

| Step | Time |
|------|------|
| Add DNS records | Immediate (5 seconds) |
| DNS propagation starts | Immediate |
| Partial propagation | 15-30 minutes |
| Full propagation | 1-4 hours (max 48 hours) |
| SSL certificate issued | 10-30 minutes after DNS verified |
| Domain fully active | 1-5 hours typically |

### **Check DNS Propagation:**

**Use these tools to verify:**

1. **DNS Checker:** https://dnschecker.org
   - Enter: `OneUmmah.ca`
   - Select: CNAME (or A, depending on what you added)
   - Check multiple locations globally

2. **WhatsMyDNS:** https://www.whatsmydns.net
   - Enter: `OneUmmah.ca`
   - Type: CNAME
   - See propagation worldwide

3. **Command Line (Mac/Linux):**
   ```bash
   # Check CNAME
   dig OneUmmah.ca CNAME
   
   # Check A record
   dig OneUmmah.ca A
   ```

### **What You Should See:**

**Before propagation:**
- Old/default Namecheap parking page
- Or "Domain not found" errors

**After propagation:**
- Your One Ummah app loads at OneUmmah.ca
- HTTPS (green lock) appears in browser
- No certificate warnings

---

## Part 5: Troubleshooting

### **Common Issues:**

#### **1. "DNS Not Propagating"**
**Cause:** Recent changes, waiting for global DNS update  
**Fix:** Wait 1-4 hours, check dnschecker.org periodically

#### **2. "SSL Certificate Error"**
**Cause:** SSL not issued yet, DNS not fully propagated  
**Fix:** 
- Verify DNS is propagated (use dnschecker.org)
- Wait 10-30 minutes for SSL provisioning
- Contact Adaptive if persists after 1 hour

#### **3. "Site Shows Namecheap Parking Page"**
**Cause:** Default URL redirect records still active  
**Fix:**
- Go to Advanced DNS in Namecheap
- Delete all `URL Redirect Record` entries
- Delete A records pointing to Namecheap IPs
- Keep only the records Adaptive told you to add

#### **4. "CNAME Not Allowed for Root Domain"**
**Cause:** Some DNS providers restrict @ CNAME  
**Fix:**
- Namecheap DOES support @ CNAME (you're good!)
- If error appears, try:
  - Use A record instead (ask Adaptive for IP)
  - Or use CNAME flattening (Namecheap supports this)

#### **5. "Cannot Access App at OneUmmah.ca"**
**Cause:** DNS records incorrect or not saved  
**Fix:**
- Double-check Host is `@` (not blank)
- Verify Value matches EXACTLY what Adaptive provided
- Ensure you clicked the green checkmark to save
- Wait 30 minutes and try again

---

## Part 6: Verification Checklist

### **After DNS is Configured:**

- [ ] DNS records added in Namecheap Advanced DNS
- [ ] Default parking page records removed
- [ ] DNS propagation checked on dnschecker.org (50%+ propagated)
- [ ] App loads at https://OneUmmah.ca (with HTTPS)
- [ ] App loads at https://www.OneUmmah.ca (if www configured)
- [ ] No SSL certificate warnings in browser
- [ ] All app features work (login, posting, prayer times, etc.)
- [ ] Mobile view works correctly on phone
- [ ] Notified Adaptive that domain is active

---

## Part 7: After Domain is Active

### **Update Your Branding:**

Once OneUmmah.ca is live, you can:

1. **Use in iOS App Store listing:**
   - Support URL: https://OneUmmah.ca/help-center
   - Privacy Policy: https://OneUmmah.ca/privacy-policy
   - Terms of Service: https://OneUmmah.ca/terms-of-service

2. **Marketing Materials:**
   - Business cards
   - Social media bios
   - Email signatures

3. **Tell Your Users:**
   - "Visit us at OneUmmah.ca"
   - Much cleaner than the adaptive.ai subdomain!

---

## Quick Reference

### **Namecheap Login:**
https://www.namecheap.com/myaccount/login/

### **DNS Management:**
1. Domain List → Manage → Advanced DNS

### **Typical DNS Record:**
```
Type: CNAME Record
Host: @
Value: [FROM ADAPTIVE SUPPORT]
TTL: Automatic
```

### **DNS Propagation Checker:**
https://dnschecker.org

### **Need Help?**
- Namecheap Support: https://www.namecheap.com/support/
- Adaptive Support: [Use in-app chat or support email]

---

## Timeline Summary

| Step | Action | Time |
|------|--------|------|
| 1 | Buy domain on Namecheap | 5-10 minutes |
| 2 | Verify domain ownership (email) | 5 minutes |
| 3 | Contact Adaptive support | 5 minutes |
| 4 | Wait for Adaptive response | 1-24 hours (business hours) |
| 5 | Add DNS records in Namecheap | 5 minutes |
| 6 | DNS propagation | 1-4 hours |
| 7 | SSL certificate issued | 10-30 minutes |
| 8 | Domain fully active | Total: 2-48 hours |

**Realistic Total Time:** 4-12 hours from purchase to fully active domain

---

## 🎉 Success!

Once OneUmmah.ca is active, your app will be:
- ✅ Accessible at a professional custom domain
- ✅ 100% white-labeled (no Adaptive branding in URL)
- ✅ HTTPS secure (green lock in browser)
- ✅ Ready for App Store submission with custom domain
- ✅ Professional appearance for users and investors

---

**Last Updated:** February 27, 2026  
**Status:** Ready for domain purchase and configuration
