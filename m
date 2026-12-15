Delivery-date: Tue, 15 Dec 2026 16:32:11 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdUVf-002G0c-0g
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 16:32:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A06A2205A9A
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 16:32:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Thu9cjQA;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NX8PhKin;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797348726;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ZPSa6eLmkWcsvtGvQTtwuOWOnWiMEmdJfFPbZ6U/O40=;
	b=Ixo/6LQoDSljjrFF9VRiFextgcPtV8Of6A7xr3He8PjWasLRaZBKVL/gG5MmNw+VWo5ri2
	8RB3okLmwRxFFU4U8KWROG1fxsjVnojqnCv7JdU5pLN/l8VWmXtlb88hwL6CHlXl3muu50
	0823VGlcczQjC+VpArehm+jgI+GnnhkxGW4er7p+QW//xrZZeZgrLlhpC4oPiQh0fD219l
	/KWzD1bOmFxdiatn7fkBIZM0pTzy36oxRjwLUCZWE8L9nJYSAodS6RSPF8LoyrwPi/VMoq
	Gkhz+c7diVKPOYbepj4PdDEgMiWX6Bh2Sfkq3+K46GXN4Ahx9UqeGQ3PidMyrQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Thu9cjQA;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NX8PhKin;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797348726; a=rsa-sha256;
	cv=none;
	b=ghlvW7gdCv/MsMFZ9c42rChZQB40+M5rDmvBMpSHTXGGxSjw+wESrzLSLaMuyXi7GrTDh0
	9NkyRou8fS5JnLEL+2X2C7gq4zWR4/iHz4S8h9/gmC1NXNriaSXp5WDFsxHFIBaygxgPPE
	PKwLGny6ZEXQxYsiT5gFOT1QeKz8V6yrbvpn/1NgmqZ0uQyYSsuX2jkh1pPzbTlz9Haf25
	C4znn9AkolMOtGsJg0crL3RWz9KQLS0D1tq7h06EpaKelwBhiLsUOc8lq5m9z54V9M+FLh
	LZuBoZhJ5Sy3QTQ9GmCaPUKF4gj7uLOYoJwXpOwVZGD0l6Q1RCMpTanC93LD2w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZPSa6eLmkWcsvtGvQTtwuOWOnWiMEmdJfFPbZ6U/O40=; b=Thu9cjQAGsA33c
	H3G3fF6HmM89IyRAnKttFA/S04qWNQDPw/2eVWYuhpwuNl4yJ1KZ0tZCZ7VUEn3/CJvgdDR+YdjQ4
	jccSnRTx+p5DlubzOHNqOSte+n7hXU/4KYuScojQdRXUUO5afwK5l5SeF95S9twa/sNL1BeLb5HLT
	DY6Er+1RWRA0mpdpT8L1ZvcuBi+PQXOtq/2RO06KSfUGcG4WXKqT38yt94uGsY8R8/pkh57fhJ86f
	XZJ7N+VtszKDFuOG//CFtblawM7AyNRwV8UOc4cYMCfY6B3BE3tPn/3TaB/sdJC48y8wLV00YTYa/
	srfi6UNhzo346BU9LzLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEz-0000000AmqE-3gky;
	Tue, 15 Dec 2026 14:10:53 +0000
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEw-0000000Amk8-2T1q
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:52 +0000
Received: by mail-lj1-x232.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so8592431fa.0
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343848; x=1797948648; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZPSa6eLmkWcsvtGvQTtwuOWOnWiMEmdJfFPbZ6U/O40=;
        b=NX8PhKin6ff8CDyLGcgaMhWZjIulwOMel8JDD56Parxiho+hyQ7OduxTOGV24mBJd8
         ZK2yo0Mf5ZBRwsxSAdaQHk+yDkigWNtqCGJWuW4H1DIEYeYfD++oIKEFbiVYZWB0v6cJ
         UvrqGoyRIFvwxVQPF98T98zcacc11BrANwOmDRLfkszjR7J8wK7HI0jE/UfVRbUm0lDX
         CTaGn4PyFGtKHz0VdK/ehvsbkK4oyO57ZdbCqN7TWr+VHgzFkCEwTYdbcY4Ax1DoeMcT
         5cGXwhxTORmSl+MlE6njlv2WXdEsgDqSOXIEf42eq5aTWbRcsI7W6TEea7PcAFTMvrIl
         htNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343848; x=1797948648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZPSa6eLmkWcsvtGvQTtwuOWOnWiMEmdJfFPbZ6U/O40=;
        b=lkkBL+czX3cRVc0tOmDJWbutf0PQD/V5w9ytKlIEpH0I84IMNqHy5XYoHzuPe1myFF
         M5jUuLT5J2NXFz2fuh+Q1iarZyMfc0CoGOJYd5C+QFN+OVLw/UJOHgies12Pw1OQj9EC
         aHjKEfvwjBo+YfHYTqLbxwGjF9MuG5KXcOVDW4AbKZVB+WWq7hDwB6CbqIaIJZ/F41N3
         SBg7mvMUSUgY42DR7QWYHQJugSHkX0Aw6kydSY3Sgm8UM4/5pSisgfA/w+USvhm73Sm5
         1UuZlEqctYds5gsHCMzwF0ChPD3JHYwQEeKuNBvQpQPdxdPo/tNRjJ+H/Ur6dRw7nbsZ
         xKYA==
X-Gm-Message-State: AB4q+uH0JM1ZQIORHzi7u/w2pOoGPFFInBmgNBbMw/6r90xljN2DBvCR
	/M72wtCvtLJsOrrZZ9Ci1qoCuBetBvx/2RysCbd1RDBLciL3QX7H7tgAQdd7mi/V
X-Gm-Gg: AZFdTZdNPS4pCuoK1lTFBHEW/LQ2MI4RbivjS735XtMR8OETSIA4XVvgQJ4klXmSZ8S
	fwibcMovbkgrOQBikIKtIDJWCNumWRgbKKlFBouEoRn7xqEPwReOybxXPjEdUkHU3ILbDDC2tYG
	KXImxqp5JB+5/Sq1Op/qkiabvWNYzhA9Jqwskj7Gxtb9p6g8JfOAi3LVqn7FSCJOSBvoZypukE0
	5M+IgPUPs8dZTsEws/uICTDfBhR7pvS4PoL0J/7yUSJMaBFBOfIO7lPm0AjHlvkm00i4U142c9Q
	b0oHW4CWCH4JBHUMaySFr/tIKmp43f518grNNS/GeowNP6qHcQYQPR6l026LVd4X4ARc/PzONYQ
	vvx0xvSQUwoMW3QhpaSwhnjUlah0UKVPKJKJlBVkAGEAaxKRQ9sFHK6nPprwyE+HSLalbkHZUfi
	gX+WTrkp29/LApbEB0pP2GAK+RVESlB0CP3UGhBc3/nF99EZVxsdwqZlD5o/l7PLutO2nTy6JYz
	HpUOBhtmt2tBg2thiClRcOMNRhJiVM+L349OmkA0+/du2gW/NixaWeRmDqneo4BZtLm1gzp/3jU
	x5mbhREVx3TIkLgT6LlgGB8yoonPyQtpkaUOVwuomv+0gzdaTq1ySL0Uh3KmaN9z6jzTGPQWM1M
	jKnuiP2X4YnM2rPk=
X-Received: by 2002:a05:651c:1585:b0:3b0:48c1:f4cc with SMTP id 38308e7fff4ca-3b877cb5a71mr8513371fa.29.1797343848086;
        Tue, 15 Dec 2026 06:10:48 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:47 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 06/17] usb: musb: drop conditions on removed architecture symbols
Date: Tue, 15 Dec 2026 17:10:25 +0300
Message-ID: <20261215141036.2225194-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061050_655837_9AA14A05 
X-CRM114-Status: GOOD (  11.91  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The flat register access selection and a leftover "#if 1"
   in the host code still refer to CONFIG_ARCH_DAVINCI and CONFIG_SOC_OMAP2430/3430.
    None of these symbols exist anymore, so the conditions are r [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:232 listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: A06A2205A9A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::232:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 9u7qmo8grqc7zx7d4qkg7u6gkkk7qwbb

The flat register access selection and a leftover "#if 1" in the host
code still refer to CONFIG_ARCH_DAVINCI and CONFIG_SOC_OMAP2430/3430.
None of these symbols exist anymore, so the conditions are reduced to
the remaining ARCH_OMAP4 test and the permanently enabled block is
unconditional.

No functional change, the preprocessor output stays the same.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/usb/musb/musb_core.h | 8 ++------
 drivers/usb/musb/musb_host.c | 2 --
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/musb/musb_core.h b/drivers/usb/musb/musb_core.h
index d954719161..37966a4ad1 100644
--- a/drivers/usb/musb/musb_core.h
+++ b/drivers/usb/musb/musb_core.h
@@ -96,12 +96,8 @@ enum musb_g_ep0_state {
  * directly with the "flat" model, or after setting up an index register.
  */
 
-#if defined(CONFIG_ARCH_DAVINCI) || defined(CONFIG_SOC_OMAP2430) \
-		|| defined(CONFIG_SOC_OMAP3430) \
-		|| defined(CONFIG_ARCH_OMAP4)
-/* REVISIT indexed access seemed to
- * misbehave (on DaVinci) for at least peripheral IN ...
- */
+#if defined(CONFIG_ARCH_OMAP4)
+/* REVISIT indexed access seemed to misbehave for at least peripheral IN */
 #define	MUSB_FLAT_REG
 #endif
 
diff --git a/drivers/usb/musb/musb_host.c b/drivers/usb/musb/musb_host.c
index 3b5fde42b1..827bc5e6f0 100644
--- a/drivers/usb/musb/musb_host.c
+++ b/drivers/usb/musb/musb_host.c
@@ -245,9 +245,7 @@ musb_start_urb(struct musb *musb, int is_in, struct musb_qh *qh)
 			qh->frame = urb->start_frame;
 			/* enable SOF interrupt so we can count down */
 			dev_dbg(musb->controller, "SOF for %d\n", epnum);
-#if 1 /* ifndef	CONFIG_ARCH_DAVINCI */
 			musb_writeb(mbase, MUSB_INTRUSBE, 0xff);
-#endif
 		}
 		break;
 	default:


