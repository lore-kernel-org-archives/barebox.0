Delivery-date: Mon, 07 Dec 2026 09:54:10 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaUU6-007EwE-1j
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 09:54:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 08576201EB5
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 09:54:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zGP50QLF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XWSwqbCy;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796633650;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=c1HSe59OtYJ1oR/S6xFPOSbXGOCMxS9tRv57ggwYsNE=;
	b=OvmjYwwQ0gyF7B86+ccMqJrlimYXC/5t4LRwrgV63VeZFcQ7nvk/nt9FRPsrwAPgFPxoGd
	RDX2+4NxI7spKLoB/ugDn8wn+qNkoTxRofKL7t+D6jZo5gUyAwTbx76+Mms41aLFnd4scT
	wDjMnX5sdL4gytbHkfL6ajmYOc4+BHzcbKzs7QshtZwipX1QSDGWXexaJxm4UDDEL0oBsL
	PJoYyZEf72QdLK+lvDZSeeIncZD3cICj/WW/XCy4NnZDza6kVSsgdxbNz9E561sJL9W1js
	Lz1q0DhG78yX6o9JB8vr8iwrO796jdoT1lpsMzvdRf3j5Uousr0UvkRHljN8fw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796633650; a=rsa-sha256;
	cv=none;
	b=OePaTSis+pQt1c0btdtA6W7pB5q8OENLw04K8QJKprpoTBb/Rvy+VH0s8kXTIVJcjJ9xo1
	UA7BId6z5VXA5bmU1pxLw79lg8ZyJNn5zLVObNewFzipY8i64ZfvXRWmQAjEOFmaP6USwp
	FgVcNDfuatx+d4CvnJv1Lp712paT/nyZptvS5ZbuLwRsRcP0/qztlCC7UHAF1tCsO0MVux
	JwUeQTPfQ89TfpBJ9JswfzhfJRk5rmg9sijJ1dEy2WeAhsTS/FjMF3KoUEUfByI+T+ts2i
	h+dSLCVklE6W21AUCk+gWnkJsCClqbx+AyrPOm9ipO+h5+0Ojb1vGm0S0trwMw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zGP50QLF;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XWSwqbCy;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c1HSe59OtYJ1oR/S6xFPOSbXGOCMxS9tRv57ggwYsNE=; b=zGP50QLF0z3tkIsT+sX0gCCabQ
	/mYiYIfrDoL2wCa8zth3Gz/mK66x6+D+bRZ5riza7GzX5a+eBvJswuRqBqzdFiaqaYBBqD+Or1jnq
	d9Hbqyd/wC0Q2NNEyAGTBIQXioWVeiPFCbLMZWjekSpojIdwxeGCarziJOW0/9NlIRVDPmWe/r2MO
	WzAMZ4x69YiBlxAaYK3+X9dmnkeHbev4OICGK2H6BbtdVOCZahEIhS70PtIjKto7O06+QVHk70e2E
	+niRjOB6rYPRMP3qrjXtxYw9yMN8hFfiYelJU3sinlAnftbWuIJ7/2fV4ExRuKMpoYiduuXllDqzp
	eXULQEkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUT6-00000004zOo-3Ul4;
	Mon, 07 Dec 2026 08:53:08 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUT2-00000004zNR-2YhM
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:53:07 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso27052805e9.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633583; x=1797238383; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1HSe59OtYJ1oR/S6xFPOSbXGOCMxS9tRv57ggwYsNE=;
        b=XWSwqbCybSUhY1Nn/IVZCNEHpxb7m0PVNNBV7KZXSNuQm3vd63L6Pd1CLsgNFL8kRy
         zi4Vkt8dbilbohXnMe+FBUBmUHa3WLKwzyQ2ex+C15XiN94t/Dopl1HRR5O5FzIdf94U
         1wwkaHkoZ5wS+jX0sTVhEdoRQHKYy4y717naqKIxavBs2dgt2ZwLLjty2buXorbBTnTn
         /IENlRnTTTjkOBdqSy8CvKxHsUttdslOQb05RdNrqu1o+jmJzb3KALQxKTs9a8VmjH0e
         kzo7pzIGafByPSBnrIsQRDd9b6x+1oMizq+1nt6d4ZTdZkMub+AlZKRSbVMyDVB3zJaR
         cM6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633583; x=1797238383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1HSe59OtYJ1oR/S6xFPOSbXGOCMxS9tRv57ggwYsNE=;
        b=OsHUAtV7Xa8w+magy53l6EQDVTBNUM5IAd2RBLY1cgmOkvBWbkfOr948ggpfYLBNWd
         6paSAe4zOxd+MRVcKHNgzNqquGqxv9XV+r3WCutDQN70k7T2FI0jYv8M5F14hDQpWuwe
         Y/jiCDvCJA2uGCKewfuwk+6zWoFie0Np8irIsvsKRf+Z/k6HQv+0SunkLALsZLJ2m/CI
         YyQrgjywkgJY6XNMotDKPZhPhLOJnZ5Z5nGPfdVa972vB4iNpcaI1KZRUPbPgIU9o9Lu
         Xph95hfWYRNB5SEYU8wsvtSb7sAXJtGZXI0iHUEGfeggHmTnSRB+Z+AZK2ynfFIZUlYa
         UlwA==
X-Gm-Message-State: APuU4Z+AlfxNca7X4Qf9ViiYdFdt31M9kO3ItShWlPV9skmy53IMHYLE
	9alhM3nWvse6oWoofbmFHVRdQ8GJwG2p6+9M5mY6rvQRTnTYORFHbbShYo2chpGW4VI=
X-Gm-Gg: AZFdTZdq3/9iJMZR81J9dyBHTtInX9aKIKOTjs7dv62jomEXAwvoEdH8goFCcoG/x09
	LrzOiRaLfdsUb9/RvLx2uNn2maJufd/KECTJx34GSpcx0XFUJPsr7IZ1ZobEESpxFLQbMiS7BPc
	eLmMRh1hrshehjNNw37IMeH2r6eTR0tljMNEZl2SS9kwm5mUpih5HVJblj/ukMR9u8cRKfD8edZ
	L1icpimFydIYv/M4nbFan4JYR//2v5wlBeYHREHwDq1Z+PCNtocjZj3FvyTmgcOt9xbb6UupMmI
	wlWPBtu17RfHOhQzFCvyN7ivh4E+EevY8x9aD33zEkd1ufNZpggCsUQ1X1nD3OS42lrkD+1cmNT
	3p8YtbZCtGCGilIKCPodYsmS8JWt6cCmxJLBeYw0MioBqYKMCw2a+1waod4ZvQ5AtjAFlkOayAY
	P1ggsN0JbOKJJz7kXTF6ZnInau99PJYr7aOL9OEzmKkRyHJP4J8PNxSS6+R8PI+DpmtQbhJzva4
	ZVKg7oY4NyeXb3t9D/UbgbWjeAD7xhgHMus9YRG9v4oRS6N1Efpy/IloDe95J3O8NYjPOv03xxk
	x+mSy63cp7Vl0ti6iPE0LHiqdsu4oAYDL9z3SWE=
X-Received: by 2002:a05:600c:8b4c:b0:4a1:df52:3e36 with SMTP id 5b1f17b1804b1-4bbeb8cf4eemr196196945e9.27.1796633582607;
        Mon, 07 Dec 2026 00:53:02 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm23291931f8f.3.2026.12.07.00.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:53:00 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/4] usb: ohci: fix wrong variable in debug printout
Date: Mon,  7 Dec 2026 11:52:53 +0300
Message-ID: <20261207085256.653218-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005306_577660_D2AF7143 
X-CRM114-Status: GOOD (  11.05  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  pkt_print() prints a dump of the first bytes of a transfer.
    The trailing "..." marker is chosen with "i < leni", but pkt_print() has
   no leni variable: leni only exists in ohci_submit_*_msg(), several [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32d listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 08576201EB5
X-Rspamd-Server: mx1
X-Stat-Signature: bwt68k6wupmthixpfi94omibrga4eamm

pkt_print() prints a dump of the first bytes of a transfer. The trailing
"..." marker is chosen with "i < leni", but pkt_print() has no leni
variable: leni only exists in ohci_submit_*_msg(), several hundred lines
below. The debug block is compiled only under OHCI_VERBOSE_DEBUG, which
line 44 #undefs unconditionally, so the build never caught it.

Use the len variable that is computed a few lines above for exactly this
purpose.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/usb/host/ohci-hcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/ohci-hcd.c b/drivers/usb/host/ohci-hcd.c
index 16d148ee15..bf6733da4c 100644
--- a/drivers/usb/host/ohci-hcd.c
+++ b/drivers/usb/host/ohci-hcd.c
@@ -189,7 +189,7 @@ static void pkt_print(struct urb_priv *purb, struct usb_device *dev,
 					(purb ? purb->actual_length : 0);
 			for (i = 0; i < 16 && i < len; i++)
 				printf(" %02x", ((__u8 *) buffer)[i]);
-			printf("%s\n", i < leni ? "..." : "");
+			printf("%s\n", i < len ? "..." : "");
 		}
 	}
 #endif
-- 
2.56.1



