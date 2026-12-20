Delivery-date: Sun, 20 Dec 2026 20:34:02 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfS-00409T-21
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:34:02 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1EF55205CFE
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:34:02 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UKUoFlC0;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GI7lEzx4;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795242; a=rsa-sha256;
	cv=none;
	b=HxD6HLkhMZnjB/4fRcLVr3TAC+q4Bg/uefhf4GPw9qsEI7o9ujPCuPtTlcrX5+B+4gbUH/
	WAx8VrZMyUpre4x5L5y8Ivgt36yHjV1q2DcJKvZXtT1wfk+QAhIWNy1yYx1/zUJBV7b42T
	pyhpIsqWWqcP8oZv3ukfoiCtGeEFnQUwUii6T+ca88OXYDOKDGLDEGBJuMJ5oZWRSWHOEL
	G6Eu1Zqp0FCfYSmVc9cAmjzngxOCPiFIMoT3JLv0V/MIVy1oPlDNINT4h9GI+JV3aXgyoa
	iARihCsv8oV5q0rJOZ59vCnHYwlVydDZhyUAUiBsMZbswPMtZ35xDCn4wYtp8g==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UKUoFlC0;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GI7lEzx4;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795242;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=bCrReRDaq8PFTe+Dbm/n6z/IwCs3Vj5408oI3Pmrg0k=;
	b=elX7+tp3g7J8WKBOVQmbnoBNiMfVmmfuGAaFSdofR3QvNLjPNi1rFooRVqsgSoG4DJjg7E
	vZiCAz4xOELJn8xsFfjQ0cPCYyUMdETFwO9X4QrgWxgySRa18LPEf70G2tW/D0O2EJoAtx
	BJrC6vZktvDHqbVnPOhWNF5jLjkOuz8x2mgwxeI45pGUR6xoeywSQV+OaFihYqjphQZ0Qq
	xzY1ljUyjXctXaEMN0OhRpZ369TkBWhi2QtjfDq1bHya69pN/pCdSAsdvJ7sprqNef/ENZ
	P3drr0ThCvXGEK90f46FzhvpqjOhn4E4pnSW6LePlWvC3JLtk0NXk7paV98kAQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bCrReRDaq8PFTe+Dbm/n6z/IwCs3Vj5408oI3Pmrg0k=; b=UKUoFlC03ZWR/Z
	pb2cYMuJJbU7Yyc03thFRm7TCk1m5xoKZfDkW8Nue36ohVZm5rhQfwjTzFLxs367KFDpaYgj2eJqS
	EsjHiM7H/EGiGDvcQWfn7mLRS+NM3MDEfa+9G0uM/Wry5i8O1yVgvL91JFohVqY0IrDGub9AJ8IZS
	xv7P6JW0KQZqXcraaI7Lq3a437bEpVy3Td3XrOw2qrGPtj86fK7Cu4O4G44SRMp6A4adTEBARQ29S
	nPTZ7/PcBZpc2PYZsK6X09VUHBOXR1Z7BKVbns0uy2NQ5DXIKD+HKwN4eX/avKFL3gNDpGq7m3fJI
	fkyO975KKy7VT5uqKuUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeZ-00000006jQx-1ABA;
	Sun, 20 Dec 2026 19:33:07 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeW-00000006jLy-2oDL
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:06 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso261131f8f.0
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795183; x=1798399983; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCrReRDaq8PFTe+Dbm/n6z/IwCs3Vj5408oI3Pmrg0k=;
        b=GI7lEzx4sAjIYUTgIktqI+2f91GDGP9+K2mtAcGIVOzYfCmbyKZLCp2HVKAe6c4SvN
         Wa+Ck+TH/b9OO7fBAHVIRa8klM2gYXffdUojnTHMDOzf+ScO/CwCrkuejagFFB/W2989
         uBHWLZNtm2bQhR85DJeYoKTIp9mIpBgayOsbkg/sF2DN2p/cKkI3jEzvgWdNO7FMVec+
         iJfCqDCeCYMXe2vtAK6SaUZaKUzGPllpiU6W5slRMLDUWJocF9Ok1P8zrU5bI3zc5FBT
         wc+a3U0sDsdoLUEwUujJT6m6N6PBXUcupx8Ai2dhPExOYjq0+H8zo4IsUVUHrUxw9Q4s
         Vohw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795183; x=1798399983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bCrReRDaq8PFTe+Dbm/n6z/IwCs3Vj5408oI3Pmrg0k=;
        b=lPVr5unaSpXASsbTsrOenF2Nbedd+J6uXvB5ytP6LpUGlcf8f1Gw7+H8Yq3UYEDnfW
         kXkVnRnm2ttAYhO2HbUfeMx2xLxT8zSl0CWZlU6raDkrf0yJVEC5jug93b97qUFWyaEV
         q8aFEgRLChkYjA6SDFlApnbPUlIB5647LcHfxnw9vL05uaZgO4gPl1USJVtqVRB6e/8J
         UH5vvqHrLNdmxjUQtC0WXfbyc5XXIffVDffQND40MO1nj0U6vmFzPGRoC1odUT0XI5xJ
         Kh0xK8UPq1eE1VnMQWvPAzmxdTu5qjbUQgSfNB9wEmCV5eOlmffb5k8uKG24DHnMdcGs
         svag==
X-Gm-Message-State: AB4q+uEZ6Iic62Ue8l4yRAYFleMStAI64Qy4hisXnObxbONfcsDBDpOI
	VjEu9jWZupK0fLGKJBFj9R7EOVeWcb5phQfkRUxefAFebYY8sUviLmnecz81qhIn
X-Gm-Gg: AZFdTZdasKKY5844h8q0dbmfPxHHRhsOY0Y8cemErcJcGpR796h+PLajyrGXko6t4Yv
	l9XQw4mIaAmEkXfPUm7+S4cNMUJQWZvYCEojkOCWTszWVQttKeF9oFE9oiHgeHJ6/fZcd7UfzwY
	VeKRdCmpihmlylxGoK5y4vjTylL7strYTsDXv7EnNOROrus2QWmVJVrxxjwEZ2kl4JgIkai7geV
	+74d9dEI+9cwIEAjrPpI1K5CE54kWPMDvLMv2nWrVUqSQHsE4LsBxMYkrYR8Pv45B6LZ/zIWUb1
	wv/NreRK0M3qQCa83bZOlzLEIiLz2MfzjrWHu+VRioIyR2Du1c3E6NeNNYr30ac2X10D/hbzdi/
	Xc0FXd5aPqpucWeaTdZDcaG3uMYeVd7JVuzDxf7I08Td0w6RrCpLk3B4utpAeU+fmPH58dLvop5
	IdJGfmbUZ6wNbI/AfjONY0HPVyjwnbxN/urFymprnSYpH2INxRaTxV0L8Xqfm5hlUc4u+zUJ3Wg
	SbT1RZWyP/cMnVctmoLQnVLScs8uC+Wo26lhiGsKLMHj4WTtEEG2npmC+rY5jey9R7994aPE30B
	SC9MT3nvLi3EM7WYb5kVXovTQfnBdg11Z4y2O9C82+9ErxzrbIiCiuzUL3BGlR/eCuxJ8BuoB1O
	FYWDmaS2UTeUuX9JIOxmVt6owSr7joNyDeg==
X-Received: by 2002:a5d:588c:0:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4ee5221607dmr12862069f8f.10.1797795182753;
        Sun, 20 Dec 2026 11:33:02 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:33:02 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 09/12] RISC-V: cpu: mmu: drop unused page size macros
Date: Sun, 20 Dec 2026 22:32:39 +0300
Message-ID: <20261220193242.4121126-10-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113304_756608_77378290 
X-CRM114-Status: GOOD (  11.53  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  mmu.h defines a full set of shift and size macros for every
    page table level, but mmu.c only ever uses RISCV_L1_SIZE. RISCV_L2_SHIFT,
    RISCV_L0_SHIFT, RISCV_L2_SIZE and RISCV_L0_SIZE have no user anywh [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:429 listed in]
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
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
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
X-Rspamd-Queue-Id: 1EF55205CFE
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::429:received];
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
X-Stat-Signature: 9eqp33gdyyfgx4fpu7uhf7irqkkp4rbt

mmu.h defines a full set of shift and size macros for every page table
level, but mmu.c only ever uses RISCV_L1_SIZE. RISCV_L2_SHIFT,
RISCV_L0_SHIFT, RISCV_L2_SIZE and RISCV_L0_SIZE have no user anywhere in
the tree, and RISCV_PGLEVEL_BITS plus VPN_MASK only exist to build VPN().

Reduce the level 1 size to the two constants actually needed and inline
the mask into VPN(), then drop the macros that no longer have a user.
PTE_RSW_MASK and VA_BITS are likewise unreferenced and go away too.

No functional change: the text section of barebox is byte-identical
before and after.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/cpu/mmu.h | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/cpu/mmu.h b/arch/riscv/cpu/mmu.h
index 0222c97fc1..7047c80e68 100644
--- a/arch/riscv/cpu/mmu.h
+++ b/arch/riscv/cpu/mmu.h
@@ -33,7 +33,6 @@
 #define PTE_G		(1UL << 5)  /* Global mapping */
 #define PTE_A		(1UL << 6)  /* Accessed */
 #define PTE_D		(1UL << 7)  /* Dirty */
-#define PTE_RSW_MASK	(3UL << 8)  /* Reserved for software */
 
 /* PTE physical page number (PPN) field position */
 #define PTE_PPN_SHIFT	10
@@ -44,14 +43,12 @@
  * Virtual address format: [38:30] VPN[2], [29:21] VPN[1], [20:12] VPN[0], [11:0] offset
  */
 #define RISCV_PGTABLE_LEVELS	3
-#define VA_BITS			39
 #else
 /*
  * Sv32: 32-bit virtual addressing, 2-level page tables
  * Virtual address format: [31:22] VPN[1], [21:12] VPN[0], [11:0] offset
  */
 #define RISCV_PGTABLE_LEVELS	2
-#define VA_BITS			32
 #endif
 
 /* SATP register fields */
@@ -62,28 +59,17 @@
 #endif
 
 /* Extract VPN (Virtual Page Number) from virtual address */
-#define VPN_MASK		((1UL << RISCV_PGLEVEL_BITS) - 1)
-#define VPN(addr, level)	(((addr) >> (RISCV_PGSHIFT + (level) * RISCV_PGLEVEL_BITS)) & VPN_MASK)
+#define VPN(addr, level)	(((addr) >> (RISCV_PGSHIFT + (level) * RISCV_PGLEVEL_BITS)) & \
+				 ((1UL << RISCV_PGLEVEL_BITS) - 1))
 
-/* RISC-V page sizes by level */
+/* Size of a level 1 page table entry: a megapage on Sv39, a superpage on Sv32 */
 #ifdef CONFIG_64BIT
-/* Sv39: 3-level page tables */
-#define RISCV_L2_SHIFT		30	/* 1GB gigapages (Level 0 in Sv39) */
-#define RISCV_L1_SHIFT		21	/* 2MB megapages (Level 1 in Sv39) */
-#define RISCV_L0_SHIFT		12	/* 4KB pages (Level 2 in Sv39) */
+#define RISCV_L1_SIZE		(1UL << 21)	/* 2MB megapages */
 #else
-/* Sv32: 2-level page tables */
-#define RISCV_L1_SHIFT		22	/* 4MB superpages (Level 0 in Sv32) */
-#define RISCV_L0_SHIFT		12	/* 4KB pages (Level 1 in Sv32) */
+#define RISCV_L1_SIZE		(1UL << 22)	/* 4MB superpages */
 #endif
 
-#ifdef CONFIG_64BIT
-#define RISCV_L2_SIZE		(1UL << RISCV_L2_SHIFT)	/* 1GB (RV64 only) */
-#endif
-#define RISCV_L1_SIZE		(1UL << RISCV_L1_SHIFT)	/* 2MB (RV64) or 4MB (RV32) */
-#define RISCV_L0_SIZE		(1UL << RISCV_L0_SHIFT)	/* 4KB */
-
-/* Number of entries per page table (use RISCV_PGTABLE_ENTRIES instead) */
+/* Number of entries per page table */
 #define RISCV_PTE_ENTRIES	RISCV_PGTABLE_ENTRIES
 
 /* PTE type - 64-bit on RV64, 32-bit on RV32 */
-- 
2.56.1



