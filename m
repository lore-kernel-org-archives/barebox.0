Delivery-date: Sun, 20 Dec 2026 21:26:03 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfNTn-0040v3-0b
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 21:26:03 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7518E205BC5
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 21:26:02 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vKqtQKjN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TT9c21S6;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797798362; a=rsa-sha256;
	cv=none;
	b=XIkWIPPof82fBlcXZxH8jf1uJB+P9loy4MBUR1fIr5WZhFg3822ZTl/ePViFmP6lGhnArh
	FWdE/F4vRUw66xs5/CtYTgeTbigtxEaRnviJ1SL0myKmYbKC5CYSIyXCluvm3Y3sTihI5J
	Ky8wWArM0wQZ0vzhQqVZxxlCo/UVch7eId7cXPAI7/VDW/paV9Ljgg9nYuYIcOkBuJYplH
	1XFJFQZ4Nhej0LZEb6SwK5bH0t0eO/ZymtFWGFmfmYlk0Dr3Fhuuj6GdmiKH1NAHGnXC68
	bsRmQONyyB0eCLu6M5atnwjb5abesf+CP9JsOlkoffp+qJBAUHkeZ1rGFfe0lw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vKqtQKjN;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TT9c21S6;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797798362;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=NbZgBJWFYf45TME0CQKcE72MAn1kAXoSi1TPh1ZjRhg=;
	b=eoXzpzpO6oRndTqov555GtVaAledWqrAN8Rnp8cYXkDojfV5bp8ZY+8q9+JuuiomBCW0rF
	vEj1VyF/4PVgLnehNlbiSF9JPwU/LmK/dG8jJEeVfu4sz7y0jMfk42/ZUtpeX6z1Uv4H3F
	nwPYPjXucZmy2bLrZYtPLo7WXCQJJatwlqJw5iV3L4hA/PohZH9pPOEFdnElz09KuPGNrC
	ODgYQ6LbEbvfhv9aedVIviC8Cc3PmrK4bkPMXxTCkywtOASmLfs3iAxHO1qSHL7dlaVE3v
	7gt7R7wfCSRGNpMQDY/smLZQ+mPfXKXLhefDVo0EcSZA6kAYX57bks3dQJfm5g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NbZgBJWFYf45TME0CQKcE72MAn1kAXoSi1TPh1ZjRhg=; b=vKqtQKjNHs6fCB
	fC7DpVFCl+B8aNOwncaMV1WPUrMrHamE1OYAT1fJt06ZzIAtNzquE+GmzqLIpooyUwBd0vMbm7txF
	Ro/JL8N/bem3qDGYlvmo8UvEkXSq/lzgxFsurynQ2ZBEvtqWTH5SdYdLsj8OW6Y20ET69CBu83gAe
	A0I3NWqtuAIWaPhgKgM37GFnAG4oOPRTniYWEpY9XC2T2L9cQ+w1gbg89Ly4i2Ovr82HULz8Z0WGI
	o4FIw5EffVqIyRtnWXvuqBRBKHIL9vd4btZzcq7SZCYo0YIe6+uEHMVKUgKpWRRffXKXjhh94I3X3
	bKbclgVQ70vUTtKmwmxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeW-00000006jNu-3X4B;
	Sun, 20 Dec 2026 19:33:04 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeU-00000006jJd-1DXg
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:03 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1511739f8f.1
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795181; x=1798399981; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbZgBJWFYf45TME0CQKcE72MAn1kAXoSi1TPh1ZjRhg=;
        b=TT9c21S6L52ybtQfH+DzqcXlLsCDRKJGnQKeY3JG2tYIUwXJrn2S1GTwesJLzA/h9L
         CUs7qpUV4Y49WcpQ6AiCWDbRRyb2+mwTmELWT9vAZaQHJz+GvHdSuE7YcW6NtAFQhhJ6
         a9J/WxPCvaq5xdYP/tR41gkwBeuQG3094sB1Y7XNoowsc1MyVDL522zRDSqKlGW6ZliQ
         6I2LihQZqse+aeg6pBafGeuSMzZ1sR14KBwSmofQhZsA3SkOWRAyIWr+F8t2j1h24NCN
         nHdZTWC++aNC4jLakYTA0eg9CvyyMwjhXYpGOzTi2U0w21ZT3t7dGFbgqJ2bxAHMxLn+
         tsfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795181; x=1798399981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NbZgBJWFYf45TME0CQKcE72MAn1kAXoSi1TPh1ZjRhg=;
        b=g1HeoiQ3B1ZJB4wHRzgRM74SIGEvciEJJlnoWcqbPbpAZkNurLN/CyoNBeaycUFgc2
         +3mbKmnro30dEj5cVo1BrBWgOuMLTBZKZGQwsBQTlJqHjjXQ8qy/2aNR5nwfWuU90bVo
         USn/Zm3Qla3Qif/v6TcpBSds4k8LuFqJ2fCvTzsTb9J9xnRK6tLZjMLzbyy8gvZ3XN6Q
         AE46pvL+JNAoBTuwjF5Vhv0MGyefqbKs9WeoakCJDYC6+kGOWA5WYBclFpH3B7qBiijK
         6F5lQBdDf/R7jpRpJ9jGa0Njp0sSPlI4hLzu0HDNidReDgnqU9+m0Bka79LXb2CagsOO
         sw6w==
X-Gm-Message-State: AB4q+uE2fYUd57IC7tXKQ/cj5wykeKCStTaaCXaSQcypM4w4v71mPAwU
	7OB7cdU87haoSJ3VPJ+8ucPmdEjzzMKusu0gxqP223G4GbeR4ZUIvddX0CPxtWgR
X-Gm-Gg: AZFdTZf2ADTjJZ2PvhfW3C76UHOht6yU3cbdLUh+mjK+b9sgU2uOEYgZ3aHxeGuslbl
	JlIj2w2dy9CKr18+dDPZU8iOW64sTDpnjME9T/3Qzg/AWnDUuyt4pup8y2jDpG2DsZkawSTh5Q3
	Q/Q8cqVAfnrxhXK4Avz167u73F8MMCzc4I/4hG5UR4lBx5i+TMh12DiRrXKNX2XioWrIbxfvH+b
	JLnon1WpOOCJsttAuUadbKsyKSu5eggjeVup7SpEOUOEMDehBtjlnbgq2OMnRsEBE5uCz5U5YMI
	GMoelmfsdh6coORrgFdz1PtKuChbhJlksntwGqlr8turzXMvrypN8Q6Qc3mXO83TzaHoQfMQKMK
	Gh2yGphXatWIxW2uOGUQHkEQwAEtmZibwMWO1ZEp8dfB9E0z7Tt9jJGh8QrYoNgC90S+qrI/l9K
	rqvH1uZHQuXTrrNl4ML/jI2DunEViZ7mcpJgh50uXO8ZXepD1+yZVSr56aACpjS/3vFkrN4w30S
	PdInx/oJDs3D74qmVuhJ5+Yz0SLwTn89abnsN8fUvZiNmEstY+qDXyZhjrk6okiD38mnL4dk7JO
	pMwIFKPzRGfKrWrJGw76lW29y3j5SFdnzoucuRmJdhYnSfbIK6RKgY98IdnT3rSUK1LxeFjMl0N
	1eccsM4Q76oad
X-Received: by 2002:a05:6000:26c7:b0:4ef:920c:a6e3 with SMTP id ffacd0b85a97d-4ef920ca786mr5015212f8f.10.1797795180618;
        Sun, 20 Dec 2026 11:33:00 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:59 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 07/12] RISC-V: fix misplaced noinline and two spacing issues
Date: Sun, 20 Dec 2026 22:32:37 +0300
Message-ID: <20261220193242.4121126-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113302_379428_1F76F376 
X-CRM114-Status: GOOD (  11.40  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Three small style defects are left in the RISC-V boot and
   cpu code: - board-dt-2nd.c: "inline keyword should sit between storage class
    and type". Put noinline after the storage class, as done elsewhere, e.g.
   arch/arm/cpu/board-dt-2nd.c. - uncompress.c: "(void*)barebo [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:433 listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 7518E205BC5
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::433:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 9b5azbbdxgcxcmiejqd6hmupmnwoi83k

Three small style defects are left in the RISC-V boot and cpu code:

  - board-dt-2nd.c: "inline keyword should sit between storage class and
    type". Put noinline after the storage class, as done elsewhere, e.g.
    arch/arm/cpu/board-dt-2nd.c.
  - uncompress.c: "(void*)barebox_base" is missing the space before the
    asterisk.
  - interrupts.c: "switch(" is missing the space before the parenthesis.

No functional change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/boot/board-dt-2nd.c | 2 +-
 arch/riscv/boot/uncompress.c   | 2 +-
 arch/riscv/cpu/interrupts.c    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/boot/board-dt-2nd.c b/arch/riscv/boot/board-dt-2nd.c
index a5e82257e2..93f92533fd 100644
--- a/arch/riscv/boot/board-dt-2nd.c
+++ b/arch/riscv/boot/board-dt-2nd.c
@@ -40,7 +40,7 @@ static const struct fdt_device_id console_ids[] = {
 	{ /* sentinel */ }
 };
 
-static void noinline __noreturn start_dt_2nd_nonnaked(unsigned long hartid,
+static noinline void __noreturn start_dt_2nd_nonnaked(unsigned long hartid,
 						      unsigned long _fdt)
 {
 	unsigned long membase, memsize, endmem, endfdt, barebox_size;
diff --git a/arch/riscv/boot/uncompress.c b/arch/riscv/boot/uncompress.c
index addef4c201..2d9d7ea101 100644
--- a/arch/riscv/boot/uncompress.c
+++ b/arch/riscv/boot/uncompress.c
@@ -94,7 +94,7 @@ void __noreturn barebox_pbl_start(unsigned long membase, unsigned long memsize,
 	pr_debug("uncompressing barebox binary at 0x%p (size 0x%08x) to 0x%08lx (uncompressed size: 0x%08x, in memory: 0x%08x)\n",
 			pg_start, pg_len, barebox_base, uncompressed_len, barebox_size);
 
-	pbl_barebox_uncompress((void*)barebox_base, pg_start, pg_len);
+	pbl_barebox_uncompress((void *)barebox_base, pg_start, pg_len);
 
 	sync_caches_for_execution();
 
diff --git a/arch/riscv/cpu/interrupts.c b/arch/riscv/cpu/interrupts.c
index 0bb56d441d..9bb88a572d 100644
--- a/arch/riscv/cpu/interrupts.c
+++ b/arch/riscv/cpu/interrupts.c
@@ -125,7 +125,7 @@ unsigned long handle_trap(struct pt_regs *regs)
 		goto skip;
 
 	if (regs->cause == 2) { /* illegal instruction */
-		switch(*(u32 *)regs->epc) {
+		switch (*(u32 *)regs->epc) {
 		case 0x0000100f: /* fence.i */
 			goto skip;
 		default:
-- 
2.56.1



