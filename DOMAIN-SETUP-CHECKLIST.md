# ✅ Custom Domain Setup Checklist

## Your Action Items (In Order)

---

### **Step 1: Purchase Domain** ⏳ NEXT

- [ ] Go to https://www.namecheap.com
- [ ] Search for `OneUmmah.ca`
- [ ] Add to cart (around $10-15 CAD/year)
- [ ] Complete checkout
- [ ] **IMPORTANT:** Enable WhoisGuard (privacy protection - usually FREE)
- [ ] Check email for domain verification
- [ ] Click verification link in email (required for .ca domains)

**Time:** 10-15 minutes  
**Cost:** ~$10-15 CAD/year

---

### **Step 2: Contact Adaptive Support** ⏳ AFTER PURCHASE

**Find Adaptive Support:**
- [ ] Log into https://adaptive.ai
- [ ] Look for chat icon, Support button, or Contact link
- [ ] Or check your plan upgrade email for support contact

**Send This Message:**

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
- Domain Registrar: Namecheap (verified and ready to configure DNS)

I have purchased and verified the domain OneUmmah.ca. I'm ready to add DNS records.

Please provide:
1. DNS record type (CNAME or A record)
2. Host/Name value (e.g., @ or www)
3. Target/Points To value
4. TTL setting (if specific value needed)
5. Any additional records needed (e.g., for www subdomain)
6. Expected SSL certificate provisioning timeline

Thank you!
```

**Time:** 5 minutes to send  
**Wait Time:** 1-24 hours for response (depending on business hours)

---

### **Step 3: Configure DNS** ⏳ AFTER ADAPTIVE RESPONDS

**Only do this AFTER Adaptive gives you DNS record values!**

- [ ] Log into Namecheap: https://www.namecheap.com/myaccount/login/
- [ ] Go to Domain List
- [ ] Click "Manage" next to OneUmmah.ca
- [ ] Click "Advanced DNS" tab
- [ ] Click "Add New Record"
- [ ] Add the DNS record(s) Adaptive provides
- [ ] Remove default Namecheap parking page records
- [ ] Click green checkmark to save

**Typical Record (example - use values from Adaptive):**
```
Type: CNAME Record
Host: @
Value: [Adaptive will provide]
TTL: Automatic
```

**Time:** 5 minutes  
**Propagation:** 1-4 hours (up to 48 hours max)

---

### **Step 4: Verify DNS Propagation** ⏳ AFTER DNS CONFIGURED

- [ ] Wait 30 minutes after adding DNS records
- [ ] Check https://dnschecker.org
  - Enter: `OneUmmah.ca`
  - Type: CNAME (or A, depending on what you added)
  - Look for 50%+ propagation globally
- [ ] Try visiting https://OneUmmah.ca in browser
- [ ] Verify HTTPS (green lock) appears
- [ ] Test app functionality (login, posting, etc.)

**Time:** 1-4 hours typically  
**Max Wait:** 48 hours (rare)

---

### **Step 5: Confirm Domain is Active** ⏳ AFTER PROPAGATION

- [ ] App loads at https://OneUmmah.ca
- [ ] HTTPS certificate is valid (green lock)
- [ ] No SSL warnings
- [ ] All features work (posts, prayer times, messaging, etc.)
- [ ] Mobile view works correctly
- [ ] Notify Adaptive that domain is active (optional but nice)

---

### **Step 6: Continue with iOS Build** ⏳ AFTER DOMAIN ACTIVE

**Now you can proceed with GitHub + Codemagic:**

- [ ] Create GitHub account (if needed)
- [ ] Create GitHub repository for One Ummah
- [ ] Upload app code to GitHub
- [ ] Connect Codemagic to GitHub
- [ ] Configure iOS build settings
- [ ] Build .ipa file
- [ ] Submit to App Store

---

## Quick Timeline

| Step | Time | Status |
|------|------|--------|
| Buy domain | 10 minutes | ⏳ Next |
| Verify domain | 5 minutes | ⏳ Pending |
| Contact Adaptive | 5 minutes | ⏳ Pending |
| Wait for response | 1-24 hours | ⏳ Pending |
| Add DNS records | 5 minutes | ⏳ Pending |
| DNS propagation | 1-4 hours | ⏳ Pending |
| SSL certificate | 10-30 minutes | ⏳ Pending |
| Domain active | **Total: 4-12 hours** | ⏳ Pending |

---

## Important Files

- **Full Guide:** `/home/computer/one-ummah/NAMECHEAP-DOMAIN-SETUP.md`
- **This Checklist:** `/home/computer/one-ummah/DOMAIN-SETUP-CHECKLIST.md`
- **White-Label Docs:** `/home/computer/one-ummah/WHITE-LABEL-COMPLETE.md`

---

## Need Help?

**Namecheap Support:** https://www.namecheap.com/support/  
**Adaptive Support:** [Check your dashboard or upgrade email]  
**DNS Checker:** https://dnschecker.org

---

**Last Updated:** February 27, 2026  
**Your Progress:** Ready to purchase domain! 🚀
